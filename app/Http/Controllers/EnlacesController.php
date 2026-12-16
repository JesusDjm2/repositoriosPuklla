<?php

namespace App\Http\Controllers;

use App\Models\Canciones;
use App\Models\Categoria;
use App\Models\CategoriaFisica;
use App\Models\KawsayArea;
use App\Models\KawsayLibro;
use App\Models\KawsayVideo;
use App\Models\Libro;
use App\Models\LibroFisico;
use App\Models\Proyecto;
use App\Models\sisipedia\Aportacion;
use App\Models\sisipedia\AportacionArchivo;
use App\Models\sisipedia\Category;
use App\Models\sisipedia\CategoryFile;
use App\Models\User;
use App\Models\Video;
use App\Models\VideoCategoria;
use Illuminate\Http\Request;
use Illuminate\Support\Collection;

class EnlacesController extends Controller
{
    /**
     * Umbral mínimo de similitud (similar_text de PHP, 0–100).
     * Ej.: "linderaj" vs "lindejare" ≈ 70,6 % — con 70 % sí aparece el registro.
     * Si subes a 90 %, parejas con pequeñas diferencias dejarían de coincidir.
     */
    private const FUZZY_SIMILARITY_THRESHOLD = 70.0;

    /** Patrón LIKE seguro e insensible a mayúsculas (SQL). */
    private static function sqlLikePattern(string $query): string
    {
        $t = mb_strtolower(trim($query));

        return '%'.addcslashes($t, '%_\\').'%';
    }

    public static function needleNorm(string $query): string
    {
        return mb_strtolower(trim($query));
    }

    /**
     * Mejor similitud entre la consulta y un texto largo:
     * coincidencia parcial (substring) = 100 %; si no, similar_text global y por palabras.
     */
    public static function fuzzyBestPercent(string $needleNorm, ?string $haystack): float
    {
        if ($haystack === null || $haystack === '') {
            return 0.0;
        }
        $hay = mb_strtolower(trim($haystack));
        $n = mb_strlen($needleNorm);
        if ($n < 1) {
            return 0.0;
        }
        if ($hay === '') {
            return 0.0;
        }
        if (str_contains($hay, $needleNorm)) {
            return 100.0;
        }

        similar_text($needleNorm, $hay, $pct);
        $best = (float) $pct;

        foreach (preg_split('/\s+/u', $hay) as $word) {
            if (mb_strlen($word) < 2) {
                continue;
            }
            similar_text($needleNorm, $word, $wp);
            if ((float) $wp > $best) {
                $best = (float) $wp;
            }
        }

        return $best;
    }

    /** ¿La consulta coincide por texto contenido o por similitud ≥ umbral? */
    public static function fieldMatches(string $needleNorm, ?string $field): bool
    {
        return self::fuzzyBestPercent($needleNorm, $field) >= self::FUZZY_SIMILARITY_THRESHOLD;
    }

    /** Portada del repositorio central: raíz con los proyectos de la Asociación. */
    public function hub()
    {
        $activos = Proyecto::activos()->ordenados()->get()->map(fn (Proyecto $p) => [
            'nombre' => $p->nombre,
            'logo' => $p->logo,
            'url' => $p->urlPublica(),
            'descripcion' => $p->descripcion,
            'color' => $p->color,
        ]);

        // Los proyectos "próximamente" (sin ruta pública todavía) van siempre al
        // final, sin importar su campo `orden` — por ser los últimos en crearse.
        $conUrl = $activos->filter(fn (array $p) => $p['url'])->values();
        $sinUrl = $activos->filter(fn (array $p) => ! $p['url'])->values();
        $activos = $conUrl->concat($sinUrl)->values();

        $vacios = collect(range(1, max(0, 6 - $activos->count())))
            ->map(fn () => ['nombre' => null, 'logo' => null, 'url' => null]);

        $proyectos = $activos->concat($vacios)->values();

        return view('inicio', compact('proyectos'));
    }

    /** Portada pública de la Biblioteca EESP Pukllasunchis. */
    public function eesp()
    {
        $libros = Libro::latest()->take(8)->get();
        $videos = Video::latest()->take(8)->get();
        $librosFisicos = LibroFisico::latest()->with('categoriasFisicas')->take(16)->get();

        $categoriasVirtuales = Categoria::withCount('libros')
            ->has('libros')
            ->orderBy('nombre')
            ->get();
        $categoriasFisicas = CategoriaFisica::withCount('librosFisicos')
            ->has('librosFisicos')
            ->orderBy('nombre')
            ->get();
        $categoriasVideos = VideoCategoria::withCount('videos')
            ->has('videos')
            ->orderBy('nombre')
            ->get();

        return view('eesppukllasunchis', compact(
            'libros',
            'videos',
            'librosFisicos',
            'categoriasVirtuales',
            'categoriasFisicas',
            'categoriasVideos'
        ));
    }

    /** Portada pública del repositorio Kawsay. */
    public function kawsay(\App\Services\KawsayPortada $portada)
    {
        // Últimas publicaciones: un carrusel por formato (videos, fotos, documentos, libros).
        $carruseles = $portada->carruseles();
        $fotosVisor = $portada->fotosParaVisor($carruseles);
        $temaDelMes = $portada->temaDelMes();

        // Áreas con sus temas: mosaico del hero y menú lateral "Áreas y temas".
        $areas = KawsayArea::orderBy('orden')
            ->with(['temas' => fn ($q) => $q->orderBy('orden')->select('id', 'kawsay_area_id', 'titulo', 'slug')])
            ->get();

        // Hero: temas con más material, como atajos "Empieza por…" (enlaces reales a
        // temas, mejor que sugerir búsquedas que podrían no dar resultados).
        $temasSugeridos = \App\Models\KawsayTema::with('area:id,slug')
            ->withCount('archivos')
            ->having('archivos_count', '>', 0)
            ->orderByDesc('archivos_count')
            ->take(3)
            ->get(['id', 'kawsay_area_id', 'titulo', 'slug']);

        return view('kawsay', compact('carruseles', 'fotosVisor', 'temaDelMes', 'temasSugeridos', 'areas'));
    }

    public function index()
    {
        // Audios: los que eligió el equipo; si todavía no hay, los más recientes.
        $audiosRecomendados = $this->audiosRecomendados();
        $ultimosAudios = $audiosRecomendados->isNotEmpty() ? $audiosRecomendados : $this->latestArchivosPorTipo('audio', 6);
        $tituloAudios = $audiosRecomendados->isNotEmpty() ? 'Recomendados por el Proyecto' : null;
        $ultimosPdf = $this->latestArchivosPorTipo('pdf', 6);
        $ultimosImagenes = $this->latestArchivosPorTipo('imagen');
        $ultimosVideos = $this->latestArchivosPorTipo('video');

        // Todas las aportaciones publicadas, vengan de la portada o de la vista de un registro.
        // Las de la portada que no se pudieron ligar a un registro quedan sin category_id:
        // también cuentan (su tarjeta enlaza a "Aportaciones recientes" de Registros).
        $ultimosAportes = Aportacion::query()
            ->where('is_approved', true)
            // Archivos: para la miniatura y el resumen "2 fotos · 1 audio" de cada tarjeta.
            ->with(['category.parent.parent', 'archivos:id,aportacion_id,tipo,drive_id'])
            ->latest()
            ->take(15) // carrusel de la portada (las 15 últimas + "Ver todas")
            ->get();

        // Cuántos materiales hay por formato (los audios son la mayoría y van destacados).
        $totalesPorTipo = \Illuminate\Support\Facades\Cache::remember('sisipedia.totales_por_tipo', now()->addMinutes(10),
            fn () => CategoryFile::query()->selectRaw('tipo, count(*) as total')->groupBy('tipo')->pluck('total', 'tipo')->all());

        return view('welcome', compact(
            'totalesPorTipo',
            'tituloAudios',
            'ultimosAudios',
            'ultimosPdf',
            'ultimosImagenes',
            'ultimosVideos',
            'ultimosAportes'
        ));
    }

    /**
     * Audios que el equipo eligió como "Recomendados por el Proyecto" (en su orden).
     * Vacío si no hay ninguno o si falta la columna en esta base (la portada muestra
     * entonces los recientes).
     */
    private function audiosRecomendados(int $limit = 10): Collection
    {
        if (! \App\Services\Contador::columnaExiste('category_files', 'recomendado_orden')) {
            return collect();
        }

        $items = CategoryFile::query()
            ->where('tipo', 'audio')
            ->whereNotNull('recomendado_orden')
            ->whereHas('category', fn ($q) => $q->where('is_active', true))
            ->with(['category.parent.parent'])
            ->orderBy('recomendado_orden')
            ->take($limit)
            ->get()
            ->map(fn (CategoryFile $f) => $this->itemDeMaterial($f));

        $totales = \App\Services\EstadisticasUso::totales('category_files', $items->pluck('id')->all(), 'reproduccion');
        $items->each(fn ($i) => $i->escuchas = $totales[$i->id] ?? 0);

        return $items;
    }

    /** Un material del árbol con lo que necesita la portada (tarjeta, reproductor, contador). */
    private function itemDeMaterial(CategoryFile $f): object
    {
        return (object) [
            'tabla' => 'category_files',
            'id' => $f->id,
            'descargas' => (int) ($f->descargas ?? 0),
            'tipo' => $f->tipo,
            'drive_id' => $f->drive_id,
            'nombre' => $f->nombre_legible, // sin código de archivo de la Radio
            'fecha' => $f->updated_at,
            'category' => $f->category,
            'aportante' => null,
            'download_url' => route('sisipedia.descargar.material', $f),
            'stream_url' => match ($f->tipo) {
                'audio' => route('sisipedia.audio.stream', $f),
                'video' => route('sisipedia.video.stream', $f),
                default => null,
            },
        ];
    }

    /**
     * Últimos N archivos de un tipo (audio/pdf/imagen/video) en todo el árbol Sisipedia,
     * combinando archivos curados por categoría y archivos de aportaciones aprobadas.
     */
    private function latestArchivosPorTipo(string $tipo, int $limit = 4): Collection
    {
        $deCategoria = CategoryFile::query()
            ->where('tipo', $tipo)
            ->whereHas('category', fn ($q) => $q->where('is_active', true))
            ->with(['category.parent.parent'])
            ->latest('updated_at')
            ->take($limit)
            ->get()
            ->map(fn (CategoryFile $f) => $this->itemDeMaterial($f));

        $deAportaciones = AportacionArchivo::query()
            ->where('tipo', $tipo)
            // Recién subidos siguen en cola (SubirArchivoAportacionJob) o fallaron:
            // aún no tienen drive_id y no hay nada que previsualizar.
            ->whereNotNull('drive_id')
            ->whereHas('aportacion', fn ($q) => $q->where('is_approved', true))
            ->with(['aportacion.category.parent.parent'])
            ->latest()
            ->take($limit)
            ->get()
            ->map(fn (AportacionArchivo $f) => (object) [
                'tabla' => 'aportacion_archivos',
                'id' => $f->id,
                'descargas' => (int) ($f->descargas ?? 0),
                'tipo' => $f->tipo,
                'drive_id' => $f->drive_id,
                'nombre' => $f->nombre_original,
                'fecha' => $f->created_at,
                'category' => $f->aportacion?->category,
                'aportante' => $f->aportacion?->nombre_publico,
                'download_url' => route('sisipedia.descargar.aporte', $f),
                'stream_url' => match ($f->tipo) {
                    'audio' => route('sisipedia.audio.aportacion.stream', $f),
                    'video' => route('sisipedia.video.aportacion.stream', $f),
                    default => null,
                },
            ]);

        $items = $deCategoria->concat($deAportaciones)
            ->sortByDesc(fn ($item) => $item->fecha)
            ->take($limit)
            ->values();

        // Escuchas de cada archivo (contador discreto de la tarjeta), una consulta por tabla.
        foreach ($items->groupBy('tabla') as $tabla => $grupo) {
            $totales = \App\Services\EstadisticasUso::totales($tabla, $grupo->pluck('id')->all(), 'reproduccion');
            $grupo->each(fn ($i) => $i->escuchas = $totales[$i->id] ?? 0);
        }

        return $items;
    }

    public function busqueda(Request $request)
    {
        $query = trim((string) $request->input('query', ''));

        if (mb_strlen($query) < 3) {
            return redirect()->route('index')->with(
                'busqueda_error',
                'Escribe al menos 3 caracteres para buscar.'
            );
        }

        $like = self::sqlLikePattern($query);
        $needle = self::needleNorm($query);

        $canciones = Canciones::cursor()->filter(function ($c) use ($needle) {
            return self::fieldMatches($needle, $c->nombre)
                || self::fieldMatches($needle, $c->autor);
        })->collect();

        $cancionesCount = $canciones->count();

        $videos = Video::cursor()->filter(function ($v) use ($needle) {
            return self::fieldMatches($needle, $v->nombre)
                || self::fieldMatches($needle, $v->descripcion ?? '');
        })->collect();

        $videosScored = self::scoreVideosFromCollection($videos, $needle);
        $videosCount = $videos->count();

        $libros = Libro::cursor()->filter(function ($l) use ($needle) {
            return self::fieldMatches($needle, $l->nombre)
                || self::fieldMatches($needle, $l->autor);
        })->collect();

        $librosCount = $libros->count();

        $kawsayLibros = KawsayLibro::cursor()->filter(function ($l) use ($needle) {
            return self::fieldMatches($needle, $l->nombre)
                || self::fieldMatches($needle, $l->autor);
        })->collect();

        $kawsayLibrosCount = $kawsayLibros->count();

        $kawsayVideos = KawsayVideo::cursor()->filter(function ($v) use ($needle) {
            return self::fieldMatches($needle, $v->nombre)
                || self::fieldMatches($needle, $v->descripcion ?? '');
        })->collect();

        $kawsayVideosScored = self::scoreVideosFromCollection($kawsayVideos, $needle);
        $kawsayVideosCount = $kawsayVideos->count();

        // Kawsay: áreas, temas y materiales (lo principal del proyecto), con la misma
        // búsqueda que el buscador propio de Kawsay. Primero áreas, luego temas y materiales.
        $kawsayEncontrado = KawsayBusquedaController::contenido($needle);
        $kawsayContenido = $kawsayEncontrado['areas']->map(fn ($i) => $i + ['icono' => 'fa-seedling', 'tipo' => 'Área'])
            ->concat($kawsayEncontrado['temas']->map(fn ($i) => $i + ['icono' => 'fa-map-signs', 'tipo' => 'Tema']))
            ->concat($kawsayEncontrado['archivos']->map(fn ($i) => $i + ['tipo' => 'Material']))
            ->values();
        $kawsayContenidoCount = $kawsayContenido->count();

        $sisipediaHits = $this->buildSisipediaHits($needle);
        $sisipediaCount = $sisipediaHits->count();

        $aportaciones = Aportacion::with('category.parent.parent')
            ->where('is_approved', true)
            ->cursor()
            ->filter(function ($a) use ($needle) {
                return self::fieldMatches($needle, $a->titulo)
                    || self::fieldMatches($needle, $a->nombre_ol)
                    || self::fieldMatches($needle, $a->institucion)
                    || self::fieldMatches($needle, $a->ubicacion)
                    || self::fieldMatches($needle, $a->detalle);
            })
            ->take(80)
            ->collect();

        $aportacionesCount = $aportaciones->count();

        $hasResults = ! $canciones->isEmpty()
            || ! $videos->isEmpty()
            || ! $libros->isEmpty()
            || ! $kawsayLibros->isEmpty()
            || ! $kawsayVideos->isEmpty()
            || $kawsayContenidoCount > 0
            || $sisipediaCount > 0
            || ! $aportaciones->isEmpty();

        // Nombre del proyecto a mostrar junto a cada grupo de resultados (una sola
        // fuente de verdad: la tabla `proyectos`, no strings repetidos en la vista).
        $proyectosPorSlug = Proyecto::pluck('nombre', 'slug');

        // A dónde lleva "explorar" cada grupo de resultados dentro de su propio
        // proyecto (badge clicable en cada encabezado de sección).
        $enlacesGrupos = [
            'sisipedia' => route('public.sisi'),
            'videos' => route('videos'),
            'libros' => route('libros'),
            'kawsayLibros' => route('kawsaylibros.lista'),
            'kawsayVideos' => route('kawsayvideos.lista'),
            'kawsayContenido' => route('kawsay.buscar', ['query' => $query]),
            'aportaciones' => route('public.sisi'),
            'canciones' => route('cancionesPuklla'),
        ];

        $resultadosPorProyecto = $this->resultadosPorProyecto(
            $query, $proyectosPorSlug, $sisipediaHits, $aportaciones, $canciones,
            $libros, $videosScored, $kawsayContenido, $kawsayLibros, $kawsayVideosScored
        );

        return view('buscador', [
            'resultadosPorProyecto' => $resultadosPorProyecto,
            'canciones' => $canciones,
            'videos' => $videos,
            'videosScored' => $videosScored,
            'libros' => $libros,
            'kawsayLibros' => $kawsayLibros,
            'kawsayVideos' => $kawsayVideos,
            'kawsayVideosScored' => $kawsayVideosScored,
            'kawsayContenido' => $kawsayContenido,
            'kawsayContenidoCount' => $kawsayContenidoCount,
            'sisipediaHits' => $sisipediaHits,
            'aportaciones' => $aportaciones,
            'query' => $query,
            'hasResults' => $hasResults,
            'cancionesCount' => $cancionesCount,
            'videosCount' => $videosCount,
            'librosCount' => $librosCount,
            'kawsayLibrosCount' => $kawsayLibrosCount,
            'kawsayVideosCount' => $kawsayVideosCount,
            'sisipediaCount' => $sisipediaCount,
            'aportacionesCount' => $aportacionesCount,
            'proyectosPorSlug' => $proyectosPorSlug,
            'enlacesGrupos' => $enlacesGrupos,
            'fuzzyThreshold' => self::FUZZY_SIMILARITY_THRESHOLD,
        ]);
    }

    /** Máximo de resultados por proyecto en el carrusel del buscador general. */
    private const RESULTADOS_POR_PROYECTO = 15;

    /**
     * Resultados del buscador general agrupados por proyecto, con un formato común por
     * resultado (tipo, ícono, título, detalle, enlace) para pintarlos en un carrusel.
     * Cada proyecto lleva su total y a dónde ir para ver todos: la búsqueda propia del
     * proyecto con el mismo texto (como si se hubiera buscado desde allí).
     *
     * @return array<int, array{clave: string, nombre: string, icono: string, total: int, items: Collection, verMas: string}>
     */
    private function resultadosPorProyecto(
        string $query, Collection $nombres, Collection $sisipediaHits, Collection $aportaciones, Collection $canciones,
        Collection $libros, Collection $videosScored, Collection $kawsayContenido, Collection $kawsayLibros, Collection $kawsayVideosScored
    ): array {
        $enlaceVideo = fn ($v) => $v->youtube
            ? 'https://www.youtube.com/watch?v='.$v->youtube
            : ($v->drive ? 'https://drive.google.com/file/d/'.$v->drive.'/view' : null);
        $item = fn (string $tipo, string $icono, ?string $titulo, ?string $meta, ?string $href, bool $externo = false) => [
            'tipo' => $tipo, 'icono' => $icono, 'titulo' => (string) $titulo,
            'meta' => $meta ? \Illuminate\Support\Str::limit(strip_tags($meta), 110) : null, 'href' => $href, 'externo' => $externo,
        ];

        // ── Radio Pukllasunchis: registros de Sisipedia, aportes y canciones ──
        $radio = collect()
            ->concat($sisipediaHits->map(function ($hit) use ($item) {
                $c = $hit['category'];
                $desc = $c->description ? \App\Models\sisipedia\Category::stripLegacyOntologyPrefix($c->description) : null;

                return $item('Registro', 'fa-sitemap', $c->display_name, $desc ?: $c->parent?->display_name, route('sisipedia.categories.show', $c));
            }))
            ->concat($aportaciones->map(fn ($a) => $item('Aporte', 'fa-comments', $a->titulo_mostrar,
                trim(($a->nombre_publico ?? '').($a->category ? ' · '.$a->category->display_name : ''), ' ·'),
                route('sisipedia.aportaciones.show', $a))))
            ->concat($canciones->map(fn ($c) => $item('Canción', 'fa-music', $c->nombre, $c->autor, route('cancionesPuklla'))));

        // ── EESP: biblioteca y videos ──
        $eesp = collect()
            ->concat($libros->map(fn ($l) => $item('Libro', 'fa-book', $l->nombre, $l->autor,
                'https://drive.google.com/file/d/'.$l->identificador.'/preview', true)))
            ->concat($videosScored->map(fn ($r) => $item('Video', 'fa-video', $r['model']->nombre, $r['model']->descripcion,
                $enlaceVideo($r['model']), true)));

        // ── Kawsay: áreas, temas, materiales, libros y videos ──
        $kawsay = collect()
            ->concat($kawsayContenido->map(fn ($i) => $item($i['tipo'], $i['icono'], $i['titulo'], $i['meta'], $i['href'])))
            ->concat($kawsayLibros->map(fn ($l) => $item('Libro', 'fa-book', $l->nombre, $l->autor,
                'https://drive.google.com/file/d/'.$l->identificador.'/preview', true)))
            ->concat($kawsayVideosScored->map(fn ($r) => $item('Video', 'fa-video', $r['model']->nombre, $r['model']->descripcion,
                $enlaceVideo($r['model']), true)));

        $proyectos = [
            ['clave' => 'radio', 'nombre' => $nombres['radio-pukllasunchis'] ?? 'Radio Pukllasunchis', 'icono' => 'fa-broadcast-tower',
                'items' => $radio, 'verMas' => route('sisipedia.buscar', ['q' => $query])],
            ['clave' => 'eesp', 'nombre' => $nombres['eesp-pukllasunchis'] ?? 'EESP Pukllasunchis', 'icono' => 'fa-graduation-cap',
                'items' => $eesp, 'verMas' => $libros->isNotEmpty() || $videosScored->isEmpty()
                    ? route('libros', ['q' => $query]) : route('videos', ['q' => $query])],
            ['clave' => 'kawsay', 'nombre' => $nombres['kawsay'] ?? 'Kawsay', 'icono' => 'fa-seedling',
                'items' => $kawsay, 'verMas' => route('kawsay.buscar', ['query' => $query])],
        ];

        return collect($proyectos)
            ->map(fn ($p) => $p + ['total' => $p['items']->count()])
            ->filter(fn ($p) => $p['total'] > 0)
            ->map(fn ($p) => array_merge($p, ['items' => $p['items']->take(self::RESULTADOS_POR_PROYECTO)->values()]))
            ->values()
            ->all();
    }

    /**
     * Reutilizable para cualquier modelo de video con campos nombre/descripcion
     * (Video de Radio Pukllasunchis o KawsayVideo).
     *
     * @return Collection<int, array{model: object, similarity: float, match_direct: bool}>
     */
    private static function scoreVideosFromCollection(Collection $videos, string $needle): Collection
    {
        return $videos->map(function ($v) use ($needle) {
            $simNombre = self::fuzzyBestPercent($needle, $v->nombre ?? '');
            $simDesc = self::fuzzyBestPercent($needle, $v->descripcion ?? '');
            $best = max($simNombre, $simDesc);
            $direct = str_contains(mb_strtolower((string) ($v->nombre ?? '')), $needle)
                || str_contains(mb_strtolower((string) ($v->descripcion ?? '')), $needle);

            return [
                'model' => $v,
                'similarity' => round($best, 1),
                'match_direct' => $direct,
            ];
        })->sortByDesc(fn (array $r) => $r['similarity'])->values();
    }

    /**
     * Registros Sisipedia: substring + similitud difusa en título, descripción y nombres de archivo.
     *
     * @return Collection<int, array{category: Category, similarity: float, match_direct: bool, sources: array<int, array<string, mixed>>}>
     */
    private function buildSisipediaHits(string $needle): Collection
    {
        $hits = [];

        $tipoColors = ['pdf' => 'danger', 'doc' => 'primary', 'audio' => 'success', 'video' => 'warning'];

        $categories = Category::where('is_active', true)
            ->with(['parent.parent.parent', 'files'])
            ->get();

        foreach ($categories as $cat) {
            $sources = [];
            $scores = [];
            $matchedBySubstring = false;

            $nameLower = mb_strtolower($cat->name);
            $nameDirect = str_contains($nameLower, $needle);
            $simName = self::fuzzyBestPercent($needle, $cat->name);

            if ($nameDirect) {
                $matchedBySubstring = true;
                $scores[] = 100.0;
                $sources[] = [
                    'kind' => 'direct',
                    'label' => 'Texto encontrado en el título',
                ];
            } elseif ($simName >= self::FUZZY_SIMILARITY_THRESHOLD) {
                $scores[] = $simName;
                $sources[] = [
                    'kind' => 'fuzzy',
                    'label' => 'Título · similitud '.round($simName, 1).' %',
                    'similarity' => round($simName, 1),
                ];
            }

            if ($cat->description) {
                $descLower = mb_strtolower($cat->description);
                $descDirect = str_contains($descLower, $needle);
                $simDesc = self::fuzzyBestPercent($needle, $cat->description);

                if ($descDirect) {
                    $matchedBySubstring = true;
                    $scores[] = 100.0;
                    $sources[] = [
                        'kind' => 'direct',
                        'label' => 'Texto encontrado en la descripción',
                    ];
                } elseif ($simDesc >= self::FUZZY_SIMILARITY_THRESHOLD) {
                    $scores[] = $simDesc;
                    $sources[] = [
                        'kind' => 'fuzzy',
                        'label' => 'Descripción · similitud '.round($simDesc, 1).' %',
                        'similarity' => round($simDesc, 1),
                    ];
                }
            }

            foreach ($cat->files as $file) {
                $labelText = $file->nombre_original ?: $file->nombre_display;
                $hay = $file->nombre_original ?? $file->nombre_display;
                $simFile = self::fuzzyBestPercent($needle, $hay);

                $tipoMatch = str_contains(mb_strtolower($file->tipo), $needle)
                    || self::fuzzyBestPercent($needle, $file->tipo) >= self::FUZZY_SIMILARITY_THRESHOLD;

                $fileDirect = ($file->nombre_original && str_contains(mb_strtolower($file->nombre_original), $needle));

                if ($fileDirect) {
                    $matchedBySubstring = true;
                    $scores[] = 100.0;
                    $sources[] = [
                        'kind' => 'archivo_direct',
                        'filename' => $file->nombre_display,
                        'tipo' => $file->tipo,
                        'badge' => $tipoColors[$file->tipo] ?? 'secondary',
                        'label' => 'Nombre de archivo',
                    ];
                } elseif ($simFile >= self::FUZZY_SIMILARITY_THRESHOLD) {
                    $scores[] = $simFile;
                    $sources[] = [
                        'kind' => 'archivo_fuzzy',
                        'filename' => $file->nombre_display,
                        'tipo' => $file->tipo,
                        'badge' => $tipoColors[$file->tipo] ?? 'secondary',
                        'label' => 'Archivo · ~'.round($simFile, 1).' % · '.$labelText,
                        'similarity' => round($simFile, 1),
                    ];
                } elseif ($tipoMatch && ! $file->nombre_original) {
                    $scores[] = max(60.0, self::fuzzyBestPercent($needle, $file->tipo));
                    $sources[] = [
                        'kind' => 'archivo_tipo',
                        'filename' => $file->nombre_display,
                        'tipo' => $file->tipo,
                        'badge' => $tipoColors[$file->tipo] ?? 'secondary',
                        'label' => 'Tipo de archivo',
                    ];
                }
            }

            if ($scores === []) {
                continue;
            }

            $best = max($scores);

            $hits[$cat->id] = [
                'category' => $cat,
                'similarity' => round($best, 1),
                'match_direct' => $matchedBySubstring,
                'sources' => $sources,
            ];
        }

        return collect($hits)
            ->sortByDesc(fn (array $h) => $h['similarity'])
            ->values();
    }

    public function admin()
    {
        $admins = User::all();

        return view('auth.admins.index', compact('admins'));
    }
}
