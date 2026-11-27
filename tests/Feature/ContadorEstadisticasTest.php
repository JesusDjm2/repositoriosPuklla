<?php

namespace Tests\Feature;

use App\Models\sisipedia\Category;
use App\Models\sisipedia\CategoryFile;
use App\Services\Contador;
use App\Services\EstadisticasUso;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

/**
 * Contador + estadísticas por día. Usa DatabaseTransactions: todo lo que escribe
 * se deshace al terminar (los tests corren sobre la base local).
 */
class ContadorEstadisticasTest extends TestCase
{
    use DatabaseTransactions;

    private function peticion(string $agente = 'Mozilla/5.0 (Linux; Android 12) Chrome/120'): Request
    {
        $r = Request::create('/', 'GET', [], [], [], ['HTTP_USER_AGENT' => $agente]);
        // Sesión nueva por petición = una persona distinta.
        $r->setLaravelSession(new \Illuminate\Session\Store('prueba', new \Illuminate\Session\ArraySessionHandler(10)));

        return $r;
    }

    private function filaDelDia(string $tabla, int $id, string $evento): int
    {
        return (int) DB::table('estadisticas_diarias')
            ->where(['fecha' => Contador::hoy(), 'tabla' => $tabla, 'elemento_id' => $id, 'evento' => $evento])
            ->value('total');
    }

    private function tema(): Category
    {
        $tema = Category::query()->first();
        $this->assertNotNull($tema, 'Se necesita al menos un registro de Sisipedia en la base local.');

        return $tema;
    }

    public function test_una_visita_suma_al_total_y_al_dia(): void
    {
        $tema = $this->tema();
        $antes = (int) $tema->visitas;

        $this->assertTrue(Contador::sumar($tema, 'visitas', 'prueba_vistos', $this->peticion()));

        $this->assertSame($antes + 1, (int) $tema->fresh()->visitas);
        $this->assertSame(1, $this->filaDelDia('categories', $tema->id, 'visita'));
    }

    public function test_la_misma_persona_no_cuenta_dos_veces(): void
    {
        $tema = $this->tema();
        $peticion = $this->peticion();

        Contador::sumar($tema, 'visitas', 'prueba_vistos', $peticion);
        $this->assertFalse(Contador::sumar($tema, 'visitas', 'prueba_vistos', $peticion));

        $this->assertSame(1, $this->filaDelDia('categories', $tema->id, 'visita'));
    }

    public function test_dos_personas_suman_en_la_misma_fila_del_dia(): void
    {
        $tema = $this->tema();

        Contador::sumar($tema, 'visitas', 'prueba_vistos', $this->peticion());
        Contador::sumar($tema, 'visitas', 'prueba_vistos', $this->peticion());

        $this->assertSame(2, $this->filaDelDia('categories', $tema->id, 'visita'));
        $this->assertSame(1, DB::table('estadisticas_diarias')
            ->where(['fecha' => Contador::hoy(), 'tabla' => 'categories', 'elemento_id' => $tema->id])->count());
    }

    public function test_los_robots_no_cuentan(): void
    {
        $tema = $this->tema();
        $antes = (int) $tema->visitas;

        $this->assertFalse(Contador::sumar($tema, 'visitas', 'prueba_vistos', $this->peticion('Googlebot/2.1')));
        $this->assertFalse(Contador::evento($tema, 'reproduccion', 'prueba_rep', $this->peticion('facebookexternalhit/1.1')));

        $this->assertSame($antes, (int) $tema->fresh()->visitas);
        $this->assertSame(0, $this->filaDelDia('categories', $tema->id, 'visita'));
    }

    public function test_reproduccion_desde_el_navegador_se_cuenta_una_vez(): void
    {
        $archivo = CategoryFile::where('tipo', 'audio')->first();
        $this->assertNotNull($archivo);
        $src = route('sisipedia.audio.stream', $archivo);

        $this->post(route('estadisticas.reproduccion'), ['src' => $src])->assertNoContent();
        $this->post(route('estadisticas.reproduccion'), ['src' => $src])->assertNoContent();

        $this->assertSame(1, $this->filaDelDia('category_files', $archivo->id, 'reproduccion'));
    }

    public function test_reproduccion_ignora_direcciones_ajenas(): void
    {
        $this->post(route('estadisticas.reproduccion'), ['src' => 'https://evil.example/sisipedia/audio/1/stream'])->assertNoContent();
        $this->post(route('estadisticas.reproduccion'), ['src' => '/kawsay'])->assertNoContent();
        $this->post(route('estadisticas.reproduccion'), ['src' => ''])->assertNoContent();

        $this->assertSame(0, DB::table('estadisticas_diarias')->where('evento', 'reproduccion')
            ->where('fecha', Contador::hoy())->where('proyecto', 'otros')->count());
    }

    public function test_el_resumen_y_la_serie_suman_por_evento(): void
    {
        $tema = $this->tema();
        Contador::sumar($tema, 'visitas', 'prueba_vistos', $this->peticion());

        $stats = app(EstadisticasUso::class);
        $this->assertGreaterThanOrEqual(1, $stats->resumen('radio', 30)['visita']['actual']);

        $serie = $stats->serie('radio', '30d');
        $this->assertCount(30, $serie['etiquetas']);
        $this->assertGreaterThanOrEqual(1, end($serie['series']['visita']));
    }

    public function test_nombre_legible_de_archivos(): void
    {
        $this->assertSame('El Wanllanakuy en la hacienda', CategoryFile::legible('053 - 16NOV16 - MS - NI El Wanllanakuy en la hacienda.mp3'));
        $this->assertSame('Baños termales de lares', CategoryFile::legible('085-28JUL06-D-NI BAÑOS TERMALES DE LARES.mp3'));
        $this->assertSame('Tika Pata (01-2009)', CategoryFile::legible('TikaPata012009.pdf'));
        $this->assertSame('Informe final', CategoryFile::legible('Informe final.pdf'));
        $this->assertSame('Cuento del olluco y el zorrino', CategoryFile::legible('083 - 24 SET 08 - CUQ-NI CUENTO DEL OLLUCO Y EL ZORRINO.mp3'));
        $this->assertSame('Camión taki', CategoryFile::legible('004 - 12-Abr-CU- Camión taki.mp3'));
    }
}
