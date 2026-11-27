<?php

namespace App\Services;

use Carbon\CarbonImmutable;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Lee `estadisticas_diarias` (lo escribe App\Services\Contador) para el panel:
 * resumen del período contra el anterior, evolución por día o por mes y ranking
 * de lo más usado. Genérico por proyecto ('radio', 'kawsay'…): hoy lo usa Radio.
 *
 * Todo se calcula sobre filas ya agrupadas por día (una por elemento y evento),
 * así las consultas siguen siendo rápidas aunque pasen los años. El resumen y la
 * evolución se guardan 10 minutos en caché.
 */
class EstadisticasUso
{
    public const EVENTOS = ['visita', 'descarga', 'reproduccion'];

    /** Períodos del filtro → días hacia atrás (null = desde que se cuenta). */
    public const PERIODOS = ['7' => 7, '30' => 30, '90' => 90, '365' => 365, 'todo' => null];

    private const CACHE_MIN = 10;

    public function disponible(): bool
    {
        return Schema::hasTable('estadisticas_diarias');
    }

    /** Primer día con datos (para decir "contando desde…"). */
    public function desde(string $proyecto): ?string
    {
        return $this->disponible()
            ? DB::table('estadisticas_diarias')->where('proyecto', $proyecto)->min('fecha')
            : null;
    }

    /**
     * Totales del período contra el período anterior del mismo largo.
     *
     * @return array<string, array{actual: int, anterior: int, variacion: ?int}>
     */
    public function resumen(string $proyecto, int $dias): array
    {
        return Cache::remember("estadisticas.resumen.{$proyecto}.{$dias}", now()->addMinutes(self::CACHE_MIN), function () use ($proyecto, $dias) {
            $hoy = CarbonImmutable::parse(Contador::hoy());
            $iniActual = $hoy->subDays($dias - 1);
            $iniAnterior = $iniActual->subDays($dias);

            $sumas = fn (CarbonImmutable $ini, CarbonImmutable $fin) => DB::table('estadisticas_diarias')
                ->where('proyecto', $proyecto)
                ->whereBetween('fecha', [$ini->toDateString(), $fin->toDateString()])
                ->groupBy('evento')
                ->pluck(DB::raw('sum(total)'), 'evento');

            $actual = $sumas($iniActual, $hoy);
            $anterior = $sumas($iniAnterior, $iniActual->subDay());

            $resumen = [];
            foreach (self::EVENTOS as $evento) {
                $a = (int) ($actual[$evento] ?? 0);
                $b = (int) ($anterior[$evento] ?? 0);
                // Sin datos del período anterior no hay con qué comparar (no "+100 %").
                $resumen[$evento] = ['actual' => $a, 'anterior' => $b, 'variacion' => $b > 0 ? (int) round(($a - $b) * 100 / $b) : null];
            }

            return $resumen;
        });
    }

    /**
     * Evolución: por día (últimos 30) o por mes (últimos 12). Rellena con ceros los
     * días/meses sin uso para que el gráfico no salte.
     *
     * @return array{rango: string, etiquetas: string[], fechas: string[], series: array<string, int[]>}
     */
    public function serie(string $proyecto, string $rango = '30d'): array
    {
        return Cache::remember("estadisticas.serie.{$proyecto}.{$rango}", now()->addMinutes(self::CACHE_MIN), function () use ($proyecto, $rango) {
            $hoy = CarbonImmutable::parse(Contador::hoy());
            $porMes = $rango === '12m';

            if ($porMes) {
                $puntos = collect(range(11, 0))->map(fn ($i) => $hoy->startOfMonth()->subMonths($i));
                $clave = fn (CarbonImmutable $f) => $f->format('Y-m');
                $etiqueta = fn (CarbonImmutable $f) => ucfirst($f->locale('es')->isoFormat('MMM YY'));
                $desde = $puntos->first();
            } else {
                $puntos = collect(range(29, 0))->map(fn ($i) => $hoy->subDays($i));
                $clave = fn (CarbonImmutable $f) => $f->toDateString();
                $etiqueta = fn (CarbonImmutable $f) => $f->locale('es')->isoFormat('D MMM');
                $desde = $puntos->first();
            }

            $filas = DB::table('estadisticas_diarias')
                ->where('proyecto', $proyecto)
                ->where('fecha', '>=', $desde->toDateString())
                ->groupBy('fecha', 'evento')
                ->get(['fecha', 'evento', DB::raw('sum(total) as total')]);

            $acumulado = [];
            foreach ($filas as $f) {
                $k = $porMes ? substr($f->fecha, 0, 7) : $f->fecha;
                $acumulado[$f->evento][$k] = ($acumulado[$f->evento][$k] ?? 0) + (int) $f->total;
            }

            $series = [];
            foreach (self::EVENTOS as $evento) {
                $series[$evento] = $puntos->map(fn ($p) => $acumulado[$evento][$clave($p)] ?? 0)->all();
            }

            return [
                'rango' => $porMes ? '12m' : '30d',
                'etiquetas' => $puntos->map($etiqueta)->all(),
                'fechas' => $puntos->map($clave)->all(),
                'series' => $series,
            ];
        });
    }

    /**
     * Suma por elemento en el período: [tabla => [elemento_id => [evento => total]]].
     * $tablas limita a esas tablas; $periodo es una clave de PERIODOS.
     */
    public function sumasPorElemento(string $proyecto, array $tablas, string $periodo): array
    {
        $dias = self::PERIODOS[$periodo] ?? 30;

        $filas = DB::table('estadisticas_diarias')
            ->where('proyecto', $proyecto)
            ->whereIn('tabla', $tablas)
            ->when($dias, fn ($q) => $q->where('fecha', '>=', CarbonImmutable::parse(Contador::hoy())->subDays($dias - 1)->toDateString()))
            ->groupBy('tabla', 'elemento_id', 'evento')
            ->get(['tabla', 'elemento_id', 'evento', DB::raw('sum(total) as total')]);

        $sumas = [];
        foreach ($filas as $f) {
            $sumas[$f->tabla][$f->elemento_id][$f->evento] = (int) $f->total;
        }

        return $sumas;
    }

    /**
     * Total histórico de un evento para varios elementos de una tabla: [id => total].
     * Para mostrar "12 escuchas" junto a cada audio (una consulta por página).
     * Si la tabla aún no existe devuelve [] y la vista simplemente no muestra el número.
     *
     * @param  array<int, int>  $ids
     * @return array<int, int>
     */
    public static function totales(string $tabla, array $ids, string $evento): array
    {
        if ($ids === []) {
            return [];
        }

        try {
            return DB::table('estadisticas_diarias')
                ->where('tabla', $tabla)
                ->where('evento', $evento)
                ->whereIn('elemento_id', $ids)
                ->groupBy('elemento_id')
                ->pluck(DB::raw('sum(total)'), 'elemento_id')
                ->map(fn ($n) => (int) $n)
                ->all();
        } catch (\Throwable $e) {
            return [];
        }
    }

    /** Ordena filas del ranking por un evento (desempate: total de uso) y corta. */
    public static function ordenar(Collection $filas, string $orden, int $limite = 0): Collection
    {
        $ordenadas = $filas
            ->map(fn ($f) => $f + ['uso' => array_sum(array_intersect_key($f, array_flip(self::EVENTOS)))])
            ->filter(fn ($f) => $f['uso'] > 0)
            ->sortBy([[$orden === 'uso' ? 'uso' : $orden, 'desc'], ['uso', 'desc']])
            ->values();

        return $limite > 0 ? $ordenadas->take($limite) : $ordenadas;
    }
}
