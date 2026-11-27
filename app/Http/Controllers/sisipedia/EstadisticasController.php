<?php

namespace App\Http\Controllers\sisipedia;

use App\Http\Controllers\Controller;
use App\Models\Canciones;
use App\Models\sisipedia\Aportacion;
use App\Models\sisipedia\AportacionArchivo;
use App\Models\sisipedia\Category;
use App\Models\sisipedia\CategoryFile;
use App\Services\Contador;
use App\Services\EstadisticasUso;
use Carbon\CarbonImmutable;
use Illuminate\Http\Request;
use Illuminate\Support\Collection;

/**
 * Panel "Estadísticas de Radio": uso público por día (visitas, descargas,
 * reproducciones), evolución y ranking de lo más usado, con exportación CSV.
 * Los datos los escribe App\Services\Contador; los lee App\Services\EstadisticasUso.
 */
class EstadisticasController extends Controller
{
    private const PROYECTO = 'radio';

    /** Tipo de ranking → [etiqueta, ícono FA4]. */
    public const TIPOS = [
        'audios' => ['Audios', 'fa-headphones'], // lo principal de Radio: primero y por defecto
        'temas' => ['Temas', 'fa-sitemap'],
        'pdf' => ['PDF', 'fa-file-pdf-o'],
        'aportes' => ['Aportes', 'fa-comments'],
        'canciones' => ['Canciones', 'fa-music'],
    ];

    public const ORDENES = [
        'uso' => 'Uso total',
        'visita' => 'Visitas',
        'descarga' => 'Descargas',
        'reproduccion' => 'Reproducciones',
    ];

    public function __construct(private EstadisticasUso $stats)
    {
    }

    public function index(Request $request)
    {
        $filtros = $this->filtros($request);
        $disponible = $this->stats->disponible();

        $vista = [
            'disponible' => $disponible,
            'filtros' => $filtros,
            'tipos' => self::TIPOS,
            'ordenes' => self::ORDENES,
            'periodos' => ['7' => '7 días', '30' => '30 días', '90' => '3 meses', '365' => '12 meses', 'todo' => 'Todo'],
        ];

        if (! $disponible) {
            return view('sisichakuna.estadisticas.index', $vista);
        }

        $diasResumen = 30;
        $ranking = $this->ranking($filtros);

        return view('sisichakuna.estadisticas.index', $vista + [
            'desde' => $this->stats->desde(self::PROYECTO),
            'resumen' => $this->stats->resumen(self::PROYECTO, $diasResumen),
            'aportesNuevos' => $this->aportesNuevos($diasResumen),
            'serie' => $this->stats->serie(self::PROYECTO, $filtros['rango']),
            'ranking' => $ranking->take(50),
            'rankingTotal' => $ranking->count(),
        ]);
    }

    /** El ranking completo (con los filtros elegidos) para abrir en Excel. */
    public function exportar(Request $request)
    {
        abort_unless($this->stats->disponible(), 404);

        $filtros = $this->filtros($request);
        $filas = $this->ranking($filtros);
        $nombre = 'radio-mas-usado-'.$filtros['tipo'].'-'.$filtros['periodo'].'-'.Contador::hoy().'.csv';

        return response()->streamDownload(function () use ($filas) {
            $out = fopen('php://output', 'w');
            fwrite($out, "\xEF\xBB\xBF"); // BOM: Excel abre bien las tildes
            fputcsv($out, ['Puesto', 'Nombre', 'Detalle', 'Visitas', 'Descargas', 'Reproducciones', 'Uso total', 'Enlace']);
            foreach ($filas as $i => $f) {
                fputcsv($out, [$i + 1, $f['titulo'], $f['detalle'], $f['visita'], $f['descarga'], $f['reproduccion'], $f['uso'], $f['url']]);
            }
            fclose($out);
        }, $nombre, ['Content-Type' => 'text/csv; charset=UTF-8']);
    }

    /** @return array{tipo: string, periodo: string, orden: string, rango: string} */
    private function filtros(Request $request): array
    {
        $tipo = (string) $request->query('tipo', 'audios');
        $periodo = (string) $request->query('periodo', '30');
        $orden = (string) $request->query('orden', 'uso');
        $rango = (string) $request->query('rango', '30d');

        return [
            'tipo' => array_key_exists($tipo, self::TIPOS) ? $tipo : 'audios',
            'periodo' => array_key_exists($periodo, EstadisticasUso::PERIODOS) ? $periodo : '30',
            'orden' => array_key_exists($orden, self::ORDENES) ? $orden : 'uso',
            'rango' => $rango === '12m' ? '12m' : '30d',
        ];
    }

    private function aportesNuevos(int $dias): array
    {
        $hoy = CarbonImmutable::now('America/Lima')->startOfDay();
        $ini = $hoy->subDays($dias - 1);
        $actual = Aportacion::where('created_at', '>=', $ini->utc())->count();
        $anterior = Aportacion::whereBetween('created_at', [$ini->subDays($dias)->utc(), $ini->utc()])->count();

        return ['actual' => $actual, 'anterior' => $anterior, 'variacion' => $anterior > 0 ? (int) round(($actual - $anterior) * 100 / $anterior) : null];
    }

    /**
     * Filas del ranking: titulo, detalle, url, icono, visita, descarga, reproduccion, uso.
     * Un tema suma sus visitas y además lo que se descarga y escucha de sus materiales;
     * un aporte, lo mismo con sus archivos.
     */
    private function ranking(array $filtros): Collection
    {
        $tipo = $filtros['tipo'];
        $tablas = match ($tipo) {
            'temas' => ['categories', 'category_files'],
            'audios', 'pdf' => ['category_files'],
            'aportes' => ['aportaciones', 'aportacion_archivos'],
            'canciones' => ['canciones'],
        };
        $sumas = $this->stats->sumasPorElemento(self::PROYECTO, $tablas, $filtros['periodo']);
        $vacio = array_fill_keys(EstadisticasUso::EVENTOS, 0);
        $sumar = function (array $a, array $b) {
            foreach ($b as $evento => $n) {
                $a[$evento] = ($a[$evento] ?? 0) + $n;
            }

            return $a;
        };

        $filas = collect();

        if ($tipo === 'temas') {
            $porTema = [];
            foreach ($sumas['categories'] ?? [] as $id => $ev) {
                $porTema[$id] = $sumar($porTema[$id] ?? $vacio, $ev);
            }
            $archivos = CategoryFile::whereIn('id', array_keys($sumas['category_files'] ?? []))->pluck('category_id', 'id');
            foreach ($sumas['category_files'] ?? [] as $id => $ev) {
                if ($tema = $archivos[$id] ?? null) {
                    $porTema[$tema] = $sumar($porTema[$tema] ?? $vacio, $ev);
                }
            }
            $temas = Category::with('parent:id,name,parent_id')->whereIn('id', array_keys($porTema))->get(['id', 'name', 'parent_id', 'slug'])->keyBy('id');
            foreach ($porTema as $id => $ev) {
                if ($t = $temas->get($id)) {
                    $filas->push($ev + [
                        'titulo' => $t->display_name,
                        'detalle' => $t->parent?->display_name ?? 'Tema principal',
                        'url' => route('sisipedia.categories.show', $t),
                        'icono' => 'fa-folder-open-o',
                    ]);
                }
            }
        }

        if ($tipo === 'audios' || $tipo === 'pdf') {
            $archivos = CategoryFile::with('category:id,name,slug')
                ->whereIn('id', array_keys($sumas['category_files'] ?? []))
                ->where('tipo', $tipo === 'audios' ? 'audio' : 'pdf')
                ->get(['id', 'category_id', 'tipo', 'nombre_original']);
            foreach ($archivos as $f) {
                $filas->push($sumar($vacio, $sumas['category_files'][$f->id]) + [
                    'titulo' => $f->nombre_legible,
                    'detalle' => $f->category?->display_name ?? '—',
                    'url' => $f->category ? route('sisipedia.categories.show', $f->category) : null,
                    'icono' => $tipo === 'audios' ? 'fa-headphones' : 'fa-file-pdf-o',
                ]);
            }
        }

        if ($tipo === 'aportes') {
            $porAporte = [];
            foreach ($sumas['aportaciones'] ?? [] as $id => $ev) {
                $porAporte[$id] = $sumar($porAporte[$id] ?? $vacio, $ev);
            }
            $archivos = AportacionArchivo::whereIn('id', array_keys($sumas['aportacion_archivos'] ?? []))->pluck('aportacion_id', 'id');
            foreach ($sumas['aportacion_archivos'] ?? [] as $id => $ev) {
                if ($ap = $archivos[$id] ?? null) {
                    $porAporte[$ap] = $sumar($porAporte[$ap] ?? $vacio, $ev);
                }
            }
            $aportes = Aportacion::whereIn('id', array_keys($porAporte))->get()->keyBy('id');
            foreach ($porAporte as $id => $ev) {
                if ($a = $aportes->get($id)) {
                    $filas->push($ev + [
                        'titulo' => $a->titulo_mostrar,
                        'detalle' => $a->nombre_publico.($a->is_approved ? '' : ' · oculto'),
                        'url' => route('sisipedia.aportaciones.show', $a),
                        'icono' => 'fa-comments',
                    ]);
                }
            }
        }

        if ($tipo === 'canciones') {
            foreach (Canciones::whereIn('id', array_keys($sumas['canciones'] ?? []))->get(['id', 'nombre', 'autor']) as $c) {
                $filas->push($sumar($vacio, $sumas['canciones'][$c->id]) + [
                    'titulo' => $c->nombre,
                    'detalle' => $c->autor ?: '—',
                    'url' => route('cancionesPuklla'),
                    'icono' => 'fa-music',
                ]);
            }
        }

        return EstadisticasUso::ordenar($filas, $filtros['orden']);
    }
}
