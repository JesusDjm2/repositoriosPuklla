<?php

namespace App\Services;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Contador genérico de visitas / vistas / descargas / reproducciones (todos los proyectos).
 *
 * - Cuenta una vez por persona (sesión) y elemento: recargar no infla el número.
 * - No cuenta robots (Google, Facebook al previsualizar un enlace, etc.).
 * - Suma con un UPDATE atómico sin tocar updated_at (las portadas ordenan por fecha).
 * - Además anota el día en `estadisticas_diarias` (una fila por elemento, evento y
 *   día, en hora de Lima) para ver la evolución del uso en el panel.
 * - Nunca rompe la página: si la columna o la tabla aún no existen (falta el .sql
 *   en producción), simplemente no cuenta.
 */
class Contador
{
    private const ROBOTS = '/bot|crawl|spider|slurp|facebookexternalhit|whatsapp|telegram|preview|curl|wget|python|headless|lighthouse/i';

    /** Columna del elemento → nombre del evento en las estadísticas por día. */
    private const EVENTO_POR_COLUMNA = [
        'visitas' => 'visita',
        'vistas' => 'vista',
        'descargas' => 'descarga',
    ];

    /** Tabla del elemento → proyecto al que pertenece (para filtrar el panel). */
    private const PROYECTO_POR_TABLA = [
        'categories' => 'radio',
        'category_files' => 'radio',
        'aportaciones' => 'radio',
        'aportacion_archivos' => 'radio',
        'canciones' => 'radio',
        'videos' => 'eesp',
        'kawsay_temas' => 'kawsay',
        'kawsay_archivos' => 'kawsay',
        'kawsay_aporte_archivos' => 'kawsay',
        'kawsay_videos' => 'kawsay',
    ];

    /** @var array<string, bool> columnas ya consultadas en esta petición */
    private static array $columnas = [];

    /** Suma 1 a la columna del elemento (visitas, descargas…) y lo anota en el día. */
    public static function sumar(Model $modelo, string $columna, string $claveSesion, Request $request): bool
    {
        if (! self::esPersonaNueva($modelo, $claveSesion, $request)) {
            return false;
        }

        try {
            DB::table($modelo->getTable())->where($modelo->getKeyName(), $modelo->getKey())->increment($columna);
            // Que la misma página ya muestre el número actualizado.
            $modelo->setAttribute($columna, (int) $modelo->getAttribute($columna) + 1);
        } catch (\Throwable $e) {
            return false; // columna aún no creada en esta base
        }

        self::anotarDia($modelo, self::EVENTO_POR_COLUMNA[$columna] ?? $columna);
        self::recordar($modelo, $claveSesion, $request);

        return true;
    }

    /**
     * Evento que solo se guarda por día, sin columna en el elemento
     * (reproducciones de audio y video, visitas a la página de un aporte).
     */
    public static function evento(Model $modelo, string $evento, string $claveSesion, Request $request): bool
    {
        if (! self::esPersonaNueva($modelo, $claveSesion, $request)) {
            return false;
        }

        if (! self::anotarDia($modelo, $evento)) {
            return false;
        }

        self::recordar($modelo, $claveSesion, $request);

        return true;
    }

    /**
     * ¿Existe la columna? Para usar columnas nuevas sin romper producción mientras
     * no se ejecute el .sql. Se consulta una sola vez por petición.
     */
    public static function columnaExiste(string $tabla, string $columna): bool
    {
        $clave = "{$tabla}.{$columna}";

        return self::$columnas[$clave] ??= Schema::hasColumn($tabla, $columna);
    }

    /** "1,234": miles con coma, como se escriben en Perú (S/ 1,234.50). */
    public static function formato(int $n): string
    {
        return number_format($n);
    }

    /** Día de hoy en Perú: la app guarda en UTC y las visitas de la noche caerían al día siguiente. */
    public static function hoy(): string
    {
        return now('America/Lima')->toDateString();
    }

    private static function esPersonaNueva(Model $modelo, string $claveSesion, Request $request): bool
    {
        if (preg_match(self::ROBOTS, (string) $request->userAgent())) {
            return false;
        }

        return ! in_array($modelo->getKey(), (array) $request->session()->get($claveSesion, []), true);
    }

    private static function recordar(Model $modelo, string $claveSesion, Request $request): void
    {
        $vistos = (array) $request->session()->get($claveSesion, []);
        // Tope para que la sesión no crezca sin fin si alguien recorre todo el sitio.
        $request->session()->put($claveSesion, array_slice([...$vistos, $modelo->getKey()], -300));
    }

    /** Suma 1 al elemento en el día de hoy (crea la fila si es la primera vez). */
    private static function anotarDia(Model $modelo, string $evento): bool
    {
        $tabla = $modelo->getTable();

        try {
            DB::table('estadisticas_diarias')->upsert(
                [[
                    'fecha' => self::hoy(),
                    'proyecto' => self::PROYECTO_POR_TABLA[$tabla] ?? 'otros',
                    'evento' => $evento,
                    'tabla' => $tabla,
                    'elemento_id' => $modelo->getKey(),
                    'total' => 1,
                ]],
                ['fecha', 'tabla', 'elemento_id', 'evento'],
                ['total' => DB::raw('total + 1')]
            );
        } catch (\Throwable $e) {
            return false; // tabla aún no creada en esta base
        }

        return true;
    }
}
