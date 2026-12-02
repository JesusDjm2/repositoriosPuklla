<?php

namespace App\Http\Controllers\sisipedia;

use App\Http\Controllers\Controller;
use App\Jobs\SubirArchivoAportacionJob;
use App\Models\sisipedia\Aportacion;
use App\Models\sisipedia\AportacionArchivo;
use App\Models\sisipedia\Category;
use App\Services\GoogleDriveService;
use Illuminate\Http\Request;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

class AportacionController extends Controller
{
    public function __construct(private GoogleDriveService $drive)
    {
    }

    public function adminIndex(Request $request)
    {
        $roles = Aportacion::ROLES;

        $query = Aportacion::with(['category.parent.parent', 'archivos'])
            ->latest();

        if ($request->filled('rol')) {
            $query->where('rol_nombre', $request->rol);
        }

        if ($request->filled('category_id')) {
            $query->where('category_id', $request->category_id);
        }

        if ($request->filled('estado')) {
            if ($request->estado === 'pendiente') {
                $query->where(function ($sub) {
                    $sub->where('is_approved', 0)->orWhereNull('is_approved');
                });
            } elseif ($request->estado === 'aprobada') {
                $query->where('is_approved', 1);
            } elseif ($request->estado === 'reportado' && Aportacion::admiteReportes()) {
                $query->where('reportes', '>', 0)->reorder()->orderByDesc('reportado_en');
            }
        }

        if ($request->filled('q')) {
            $q = $request->q;
            $query->where(function ($sub) use ($q) {
                $sub->where('nombre_ol',  'like', "%{$q}%")
                    ->orWhere('titulo',      'like', "%{$q}%")
                    ->orWhere('institucion', 'like', "%{$q}%")
                    ->orWhere('ubicacion',   'like', "%{$q}%");
            });
        }

        /** @var LengthAwarePaginator $aportaciones */
        $aportaciones = $query->paginate(20);
        $aportaciones->withQueryString();

        // Contadores globales (no dependen de los filtros): sirven de resumen y de atajos.
        $totals = Aportacion::selectRaw('rol_nombre, count(*) as total')
            ->groupBy('rol_nombre')
            ->pluck('total', 'rol_nombre');

        $resumen = Aportacion::selectRaw('COUNT(*) AS total, SUM(is_approved = 1) AS aprobadas')->first();
        $conteo = [
            'total' => (int) $resumen->total,
            'aprobadas' => (int) $resumen->aprobadas,
            'pendientes' => (int) $resumen->total - (int) $resumen->aprobadas,
        ];

        $pendientesGeneral = Aportacion::whereNull('category_id')
            ->where('is_approved', false)
            ->count();

        // Aportes que algún visitante marcó como no adecuados y siguen publicados.
        $reportados = Aportacion::admiteReportes()
            ? Aportacion::publicadas()->where('reportes', '>', 0)->count()
            : 0;

        $categoryPickerRows = $this->categoriesForPicker();

        // "Nuevo" = llegó después de la última visita de esta persona al panel.
        // Se lee antes de marcar la visita actual, para poder resaltar los nuevos.
        $vistoHasta = Aportacion::vistoHasta(auth()->user());
        Aportacion::marcarVisto(auth()->user());

        return view('sisichakuna.aportaciones.index', compact(
            'aportaciones', 'roles', 'totals', 'conteo', 'pendientesGeneral', 'categoryPickerRows', 'vistoHasta', 'reportados'
        ));
    }

    /**
     * Lista plana ordenada en profundidad primero, con ruta completa para el selector del modal.
     *
     * @return array<int, array{id:int, name:string, depth:int, path_label:string, search_blob:string, is_root:bool}>
     */
    private function categoriesForPicker(): array
    {
        $all = Category::query()
            ->orderBy('order')
            ->orderBy('name')
            ->get(['id', 'name', 'parent_id']);

        $byId = $all->keyBy('id');

        $pathFor = function ($cat) use ($byId): string {
            $parts = [];
            $current = $cat;
            $guard = 0;
            while ($current && $guard++ < 64) {
                array_unshift($parts, $current->display_name);
                $pid = $current->parent_id;
                $current = $pid ? $byId->get($pid) : null;
            }

            return implode(' › ', $parts);
        };

        $byParent = $all->groupBy(fn ($c) => $c->parent_id ?? 0);

        $rows = [];
        $walk = function (int $parentKey, int $depth) use (&$walk, &$rows, $byParent, $pathFor): void {
            foreach ($byParent->get($parentKey, collect()) as $cat) {
                $pathLabel = $pathFor($cat);
                $rows[] = [
                    'id' => $cat->id,
                    'name' => $cat->display_name,
                    'depth' => $depth,
                    'path_label' => $pathLabel,
                    'search_blob' => mb_strtolower($pathLabel.' '.$cat->display_name),
                    'is_root' => $depth === 0,
                ];
                $walk((int) $cat->id, $depth + 1);
            }
        };

        $walk(0, 0);

        return $rows;
    }

    /**
     * Página pública de UN aporte: enlace propio para abrirlo desde la portada,
     * compartirlo (WhatsApp) o citarlo, sin perderse en el árbol de temas.
     * Los no aprobados solo los ve el equipo (admin/sisicha).
     */
    public function show(Aportacion $aportacion)
    {
        $puedeModerar = auth()->check() && auth()->user()->hasAnyRole(['admin', 'sisicha']);

        if (! $aportacion->is_approved && ! $puedeModerar) {
            abort(404);
        }

        $aportacion->load(['archivos', 'category.parent.parent.parent']);

        // Estadísticas: visita a la página del aporte (solo por día; el equipo no cuenta).
        if (! $puedeModerar) {
            \App\Services\Contador::evento($aportacion, 'visita', 'sisi_aportes_vistos', request());
        }

        // Un tema inactivo no se enlaza en público (su página daría 404).
        $tema = $aportacion->category && ($aportacion->category->is_active || $puedeModerar)
            ? $aportacion->category
            : null;

        $migas = collect();
        for ($c = $tema; $c; $c = $c->parent) {
            $migas->prepend($c);
        }

        // "Sigue explorando": otros aportes del mismo tema; si no hay tema, los más recientes.
        $relacionados = Aportacion::query()
            ->where('is_approved', true)
            ->whereKeyNot($aportacion->id)
            ->when($tema, fn ($q) => $q->where('category_id', $tema->id))
            ->with(['archivos:id,aportacion_id,tipo,drive_id', 'category:id,name,parent_id,is_active'])
            ->latest()
            ->take(4)
            ->get();

        return view('sisichakuna.aportaciones.show', compact('aportacion', 'tema', 'migas', 'relacionados', 'puedeModerar'));
    }

    /**
     * Todos los aportes publicados, paginados, con filtros por formato y por quién aporta.
     * Antes solo se veían los 8 de la portada y 20 sueltos al pie del árbol.
     */
    public function publicIndex(Request $request)
    {
        $tipos = ['imagen', 'video', 'audio', 'pdf', 'doc'];
        $tipo = in_array($request->query('tipo'), $tipos, true) ? $request->query('tipo') : null;
        $rol = in_array($request->query('rol'), Aportacion::ROLES, true) ? $request->query('rol') : null;
        $q = mb_substr(trim((string) $request->query('q', '')), 0, 120);

        $aportes = Aportacion::query()
            ->publicadas()
            ->with(['category:id,name,parent_id,is_active', 'archivos:id,aportacion_id,tipo,drive_id'])
            ->when($tipo, fn ($query) => $query->whereHas('archivos', fn ($a) => $a->where('tipo', $tipo)->whereNotNull('drive_id')))
            ->when($rol, fn ($query) => $query->where('rol_nombre', $rol))
            ->when($q !== '', function ($query) use ($q) {
                // Cada palabra debe aparecer en algún campo (la collation ya ignora tildes).
                foreach (preg_split('/\s+/', $q) as $palabra) {
                    $query->where(fn ($sub) => $sub->where('titulo', 'like', "%{$palabra}%")
                        ->orWhere('detalle', 'like', "%{$palabra}%")
                        ->orWhere('institucion', 'like', "%{$palabra}%")
                        ->orWhere('ubicacion', 'like', "%{$palabra}%"));
                }
            })
            ->latest()
            ->paginate(12)
            ->withQueryString();

        $total = Aportacion::publicadas()->count();

        return view('sisichakuna.aportaciones.publico', compact('aportes', 'tipo', 'rol', 'q', 'total'));
    }

    /**
     * Vuelve a poner en cola un archivo que no se pudo subir a Drive,
     * siempre que el archivo original siga guardado en el servidor.
     */
    public function reintentarArchivo(AportacionArchivo $archivo)
    {
        if ($archivo->drive_id) {
            return back()->with('success', 'Ese archivo ya está subido.');
        }

        if (! $archivo->ruta_local || ! Storage::disk('local')->exists($archivo->ruta_local)) {
            return back()->with('error', 'El archivo original ya no está en el servidor: pide a la persona que lo vuelva a subir.');
        }

        $archivo->update(['fallo_en' => null]);
        SubirArchivoAportacionJob::dispatch($archivo->id);

        return back()->with('success', 'Listo: el archivo se volverá a subir en unos minutos.');
    }

    /**
     * Un visitante avisa que un aporte no es adecuado. Como todo se publica al instante,
     * esto es lo que alerta al equipo (aparece resaltado en el panel de aportaciones).
     * Una vez por aporte y por sesión, para que nadie infle el contador recargando.
     */
    public function reportar(Request $request, Aportacion $aportacion)
    {
        abort_unless($aportacion->is_approved && Aportacion::admiteReportes(), 404);

        $clave = 'aportes_reportados';
        $yaReportados = (array) $request->session()->get($clave, []);

        if (! in_array($aportacion->id, $yaReportados, true)) {
            $aportacion->increment('reportes', 1, ['reportado_en' => now()]);
            $request->session()->put($clave, array_merge($yaReportados, [$aportacion->id]));
        }

        return redirect()->route('sisipedia.aportaciones.show', $aportacion)
            ->with('aporte_reportado', true);
    }

    /** El equipo oculta (o vuelve a publicar) un aporte desde su página pública. */
    public function alternarVisibilidad(Aportacion $aportacion)
    {
        $publicar = ! $aportacion->is_approved;
        $cambios = ['is_approved' => $publicar];

        // Al volver a publicar, el equipo ya lo revisó: se limpian los reportes.
        if ($publicar && Aportacion::admiteReportes()) {
            $cambios += ['reportes' => 0, 'reportado_en' => null];
        }

        $aportacion->update($cambios);

        return redirect()->route('sisipedia.aportaciones.show', $aportacion)
            ->with('success', $publicar ? 'El aporte vuelve a estar publicado.' : 'Listo: el aporte ya no se ve en el sitio. Solo el equipo puede verlo.');
    }

    /** MIME types válidos por tipo de archivo */
    private function mimesPorTipo(): array
    {
        return [
            'imagen' => ['jpg', 'jpeg', 'png', 'webp', 'gif'],
            'pdf'    => ['pdf'],
            'doc'    => ['doc', 'docx'],
            'audio'  => ['mp3', 'wav', 'ogg', 'mpeg'],
            'video'  => ['mp4', 'webm', 'mov', 'm4v'],
        ];
    }

    /** Límites por tipo de archivo (en KB) */
    private function maxKbPorTipo(): array
    {
        return [
            'imagen' => 10240,    // 10 MB
            'pdf'    => 102400,   // 100 MB
            'doc'    => 102400,   // 100 MB
            'audio'  => 153600,   // 150 MB
            'video'  => 307200,   // 300 MB
        ];
    }

    /** Aporte desde la página de un tema: queda ligado a ese tema. */
    public function store(Request $request, Category $category)
    {
        return $this->guardarAportePublico($request, $category, route('sisipedia.categories.show', $category).'#sisipedia-aportaciones-section');
    }

    /** Aporte desde la portada: se intenta ligar a un tema por su título. */
    public function storeStandalone(Request $request)
    {
        return $this->guardarAportePublico($request, null, route('index').'#home-aporte-standalone');
    }

    /**
     * Flujo común de los dos formularios públicos (partials.aporte-form).
     * Responde HTML (envío normal, sin JavaScript) o JSON (public/js/aportes.js lo envía
     * con XMLHttpRequest para mostrar una barra de progreso real mientras sube los archivos).
     */
    private function guardarAportePublico(Request $request, ?Category $category, string $volver)
    {
        $json = $request->expectsJson();

        // PHP descarta TODO el cuerpo si supera post_max_size: llega vacío, sin campos ni archivos.
        if ((int) $request->server('CONTENT_LENGTH') > 0 && empty($request->all()) && $request->files->count() === 0) {
            $maxMb = (int) ini_get('post_max_size');

            return $this->responderErrores(
                ['archivos' => ["Los archivos juntos pesan demasiado (máximo {$maxMb} MB por envío). Envía menos archivos o compártelos en dos aportes."]],
                $volver,
                $json
            );
        }

        if ($this->esBot($request)) {
            return $json
                ? response()->json(['redirect' => $volver])
                : redirect()->to($volver);
        }

        $validator = Validator::make(
            $request->all(),
            $this->reglasAportePublico($category ? Aportacion::ROLES_CON_REGISTRO : Aportacion::ROLES),
            $this->mensajesValidacion()
        );

        if ($validator->fails()) {
            return $this->responderErrores($validator->errors()->toArray(), $volver, $json);
        }

        if (app(\App\Services\FiltroMalasPalabras::class)->algunoContiene([
            $request->input('nombre_ol'),
            $request->input('titulo'),
            $request->input('institucion'),
            $request->input('ubicacion'),
            $request->input('detalle'),
        ])) {
            return $this->responderErrores(
                ['detalle' => ['Tu aporte contiene palabras no permitidas. Por favor, usa un lenguaje respetuoso.']],
                $volver,
                $json
            );
        }

        if ($erroresPeso = $this->erroresPesoPorTipo($request)) {
            return $this->responderErrores(['archivos' => $erroresPeso], $volver, $json);
        }

        $data = $request->only(['rol_nombre', 'nombre_ol', 'titulo', 'institucion', 'ubicacion']);
        // El formulario público es texto simple: se escapa todo y se conservan los párrafos.
        $data['detalle'] = Aportacion::textoAHtml($request->input('detalle'));
        $data['is_approved'] = true;
        // Desde la portada: antes se comparaba el NOMBRE DE LA PERSONA con los temas
        // ("Rosa Quispe" podía terminar en cualquier tema). Se usa el título.
        $data['category_id'] = $category?->id ?? $this->autoRelateCategory((string) $request->input('titulo', ''));

        $prefix = ($category ? $category->slug : 'general').'-'.Str::slug($request->nombre_ol).'-'.Str::random(4);

        $aportacion = Aportacion::create($data);

        $this->procesarArchivos($request, $aportacion, $prefix);

        // A su propia página: ve su aporte publicado y puede compartir el enlace.
        session()->flash('aporte_publicado', true);
        $destino = route('sisipedia.aportaciones.show', $aportacion);

        return $json
            ? response()->json(['redirect' => $destino])
            : redirect()->to($destino);
    }

    /**
     * Límite de peso según el tipo (foto 10 MB, video 300 MB…). Antes procesarArchivos()
     * descartaba en silencio el archivo que lo superaba: la persona creía haberlo subido.
     *
     * @return array<int,string> mensajes, vacío si todo está bien
     */
    private function erroresPesoPorTipo(Request $request): array
    {
        $nombres = ['imagen' => 'fotos', 'pdf' => 'PDF', 'doc' => 'Word', 'audio' => 'audios', 'video' => 'videos'];
        $errores = [];

        foreach ((array) $request->file('archivos', []) as $archivo) {
            $ext = strtolower($archivo->getClientOriginalExtension());
            $tipo = collect($this->mimesPorTipo())->search(fn ($exts) => in_array($ext, $exts, true));
            $maxKb = $tipo ? $this->maxKbPorTipo()[$tipo] : null;

            if ($maxKb && $archivo->getSize() > $maxKb * 1024) {
                $errores[] = sprintf(
                    '«%s» pesa %s MB; el máximo para %s es %d MB.',
                    $archivo->getClientOriginalName(),
                    number_format($archivo->getSize() / 1048576, 1),
                    $nombres[$tipo],
                    $maxKb / 1024
                );
            }
        }

        return $errores;
    }

    /** Errores de validación: JSON 422 para aportes.js, o volver al formulario con los datos. */
    private function responderErrores(array $errores, string $volver, bool $json)
    {
        if ($json) {
            return response()->json(['errors' => $errores], 422);
        }

        return redirect()->to($volver)->withErrors($errores)->withInput();
    }

    /**
     * Campo trampa (honeypot): está oculto para las personas; solo un robot lo llena.
     * Al robot se le responde como si todo hubiera ido bien, sin guardar nada.
     */
    private function esBot(Request $request): bool
    {
        return filled($request->input('sitio_web'));
    }

    /** Reglas comunes de los formularios públicos (portada y página de un tema). */
    private function reglasAportePublico(array $roles): array
    {
        return [
            'rol_nombre' => 'required|in:'.implode(',', $roles),
            'nombre_ol' => 'required|string|max:255',
            'titulo' => 'nullable|string|max:255',
            'institucion' => 'nullable|string|max:255',
            'ubicacion' => 'nullable|string|max:255',
            'detalle' => 'nullable|string|max:20000',
            'archivos' => 'nullable|array|max:20',
            'archivos.*' => $this->reglasArchivoMulti(),
            'acepto' => 'accepted',
        ];
    }

    /** La app está en inglés (config/app.php): los formularios públicos necesitan sus mensajes en español. */
    private function mensajesValidacion(): array
    {
        return [
            'rol_nombre.required' => 'Elige quién eres (Equipo Puklla, Docente, Líder o Estudiante).',
            'rol_nombre.in' => 'Elige una de las opciones de "¿Quién eres?".',
            'nombre_ol.required' => 'Escribe tu nombre.',
            'nombre_ol.max' => 'Tu nombre es demasiado largo (máximo 255 letras).',
            'titulo.max' => 'El título es demasiado largo (máximo 255 letras).',
            'institucion.max' => 'El nombre de la institución es demasiado largo.',
            'ubicacion.max' => 'La ubicación es demasiado larga.',
            'detalle.max' => 'El texto es demasiado largo. Resúmelo un poco.',
            'archivos.max' => 'Puedes subir hasta 20 archivos por aporte.',
            'archivos.*.mimes' => 'Uno de los archivos no es de un tipo permitido. Sube fotos, PDF, Word, audio o video.',
            'archivos.*.max' => 'Uno de los archivos pesa demasiado (máximo 300 MB).',
            'archivos.*.file' => 'Uno de los archivos no se pudo recibir. Vuelve a intentarlo.',
            'acepto.accepted' => 'Marca la casilla para confirmar que tienes permiso para compartir este material.',
        ];
    }

    public function update(Request $request, Aportacion $aportacion)
    {
        $roles = implode(',', Aportacion::ROLES);

        $validated = $request->validate([
            'nombre_ol'   => 'required|string|max:255',
            'rol_nombre'  => "required|in:{$roles}",
            'titulo'      => 'nullable|string|max:255',
            'institucion' => 'nullable|string|max:255',
            'ubicacion'   => 'nullable|string|max:255',
            'detalle'     => 'nullable|string',
            'category_id' => 'nullable|exists:categories,id',
            'is_approved' => 'boolean',
            'archivos' => 'nullable|array',
            'archivos.*' => $this->reglasArchivoMulti(),
        ]);

        // Solo aceptar category_id si está presente
        if (!$request->filled('category_id')) {
            unset($validated['category_id']);
        }

        $aportacion->update($validated);

        if ($request->hasFile('archivos')) {
            $prefix = 'aportacion-'.Str::slug($validated['nombre_ol']).'-'.Str::random(4);
            $this->procesarArchivos($request, $aportacion, $prefix);
        }

        return back()->with('success', 'Aportación actualizada correctamente.');
    }

    public function approve(Request $request, Aportacion $aportacion)
    {
        $categoryId = $aportacion->category_id;

        if ($aportacion->category_id === null) {
            $validated = $request->validate([
                'category_id' => 'required|exists:categories,id',
            ]);
            $categoryId = (int) $validated['category_id'];
        }

        $aportacion->update([
            'is_approved' => true,
            'category_id' => $categoryId,
        ]);

        return back()->with('success', 'Aportación aprobada y vinculada al registro elegido.');
    }

    /**
     * Reglas de validación para un archivo individual dentro del array archivos[].
     */
    private function reglasArchivoMulti(): array
    {
        $allMimes = collect($this->mimesPorTipo())->flatten()->implode(',');

        return [
            'file',
            'mimes:' . $allMimes,
            'max:307200',
        ];
    }

    /**
     * Guarda localmente los archivos del request y despacha un job por cada uno
     * que los sube a Google Drive en segundo plano (ver SubirArchivoAportacionJob).
     *
     * Antes se subían a Drive de forma síncrona aquí mismo: con internet lento,
     * el tiempo de re-subir un video grande a Drive se sumaba al de recibirlo del
     * visitante, superando el timeout del proxy del hosting (504 Gateway Timeout)
     * aunque PHP todavía tuviera margen. Guardar en disco local es rápido y no
     * depende de la red hacia Google, así que el formulario ya no se cuelga.
     */
    private function procesarArchivos(Request $request, Aportacion $aportacion, string $prefix): void
    {
        if (!$request->hasFile('archivos')) {
            return;
        }

        $mimesPorTipo = $this->mimesPorTipo();
        $maxKbPorTipo = $this->maxKbPorTipo();

        foreach ($request->file('archivos') as $archivo) {
            $extension = strtolower($archivo->getClientOriginalExtension());

            // Detectar tipo por extensión
            $tipo = null;
            foreach ($mimesPorTipo as $t => $exts) {
                if (in_array($extension, $exts, true)) {
                    $tipo = $t;
                    break;
                }
            }

            if (!$tipo) {
                continue;
            }

            // Validar límite por tipo
            $maxKb = $maxKbPorTipo[$tipo] ?? 307200;
            if ($archivo->getSize() > $maxKb * 1024) {
                continue;
            }

            $pesoMb = round($archivo->getSize() / (1024 * 1024), 2);
            $nombreOriginal = $archivo->getClientOriginalName();
            $nombreDrive = "{$prefix}-{$tipo}-{$nombreOriginal}";

            $rutaLocal = $archivo->storeAs('aportaciones-pendientes', $nombreDrive, 'local');

            $archivoCreado = AportacionArchivo::create([
                'aportacion_id' => $aportacion->id,
                'tipo' => $tipo,
                'drive_id' => null,
                'ruta_local' => $rutaLocal,
                'nombre_original' => $nombreOriginal,
                'peso_mb' => $pesoMb,
            ]);

            SubirArchivoAportacionJob::dispatch($archivoCreado->id);
        }
    }

    public function destroy(Category $category, Aportacion $aportacion)
    {
        if ((int) $aportacion->category_id !== (int) $category->id) {
            abort(404);
        }

        return $this->eliminarAportacion($aportacion);
    }

    /** Eliminar aportación sin categoría o desde panel general */
    public function destroyStandalone(Aportacion $aportacion)
    {
        return $this->eliminarAportacion($aportacion);
    }

    private function eliminarAportacion(Aportacion $aportacion)
    {
        foreach ($aportacion->archivos as $archivo) {
            if ($archivo->drive_id) {
                $this->drive->delete($archivo->drive_id);
            }
            if ($archivo->ruta_local) {
                \Illuminate\Support\Facades\Storage::disk('local')->delete($archivo->ruta_local);
            }
            $archivo->delete();
        }

        $aportacion->delete();

        // Desde la página propia del aporte, back() volvería a una URL que ya no existe.
        $volver = (string) request()->input('volver', '');
        if ($volver !== '' && ($volver === url('/') || str_starts_with($volver, url('/').'/'))) {
            return redirect()->to($volver)->with('success', 'Aportación eliminada correctamente.');
        }

        return back()->with('success', 'Aportación eliminada correctamente.');
    }

    /**
     * Busca el tema (categoría activa) que mejor coincide con el TÍTULO del aporte.
     * - Se compara sin tildes, en minúsculas y sin el prefijo de numeración ("1.3.1 Agua" → "agua").
     * - "Contiene" solo cuenta como palabra completa y con nombres de 5+ letras:
     *   antes "Sol" coincidía dentro de "solidaridad".
     * - Umbral: 70 % de similitud (similar_text) o 85 % si el nombre aparece completo.
     */
    private function autoRelateCategory(string $titulo): ?int
    {
        $normal = fn (string $t) => trim(preg_replace('/\s+/', ' ', mb_strtolower(Str::ascii($t))));

        $normalTitulo = $normal($titulo);
        if (mb_strlen($normalTitulo) < 4) {
            return null;
        }

        $bestId = null;
        $bestScore = 0.0;

        Category::where('is_active', true)->get(['id', 'name'])->each(function ($cat) use ($normal, $normalTitulo, &$bestId, &$bestScore) {
            $normalName = $normal(Category::stripLegacyOntologyPrefix((string) $cat->name));
            if ($normalName === '') {
                return;
            }

            similar_text($normalTitulo, $normalName, $percent);

            $patron = fn (string $aguja) => '/\b'.preg_quote($aguja, '/').'\b/u';
            $contiene = (mb_strlen($normalName) >= 5 && preg_match($patron($normalName), $normalTitulo))
                || (mb_strlen($normalTitulo) >= 5 && preg_match($patron($normalTitulo), $normalName));

            if ($contiene) {
                $percent = max($percent, 85.0);
            }

            if ($percent > $bestScore) {
                $bestScore = $percent;
                $bestId = $cat->id;
            }
        });

        return $bestScore >= 70.0 ? $bestId : null;
    }
}
