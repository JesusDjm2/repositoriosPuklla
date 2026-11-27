<?php

namespace Tests\Unit;

use App\Http\Controllers\sisipedia\BusquedaController;
use PHPUnit\Framework\TestCase;

/** El buscador de Sisipedia busca sin el plural (las docentes suelen escribir "fiestas"). */
class BusquedaPluralTest extends TestCase
{
    public function test_quita_plurales_comunes(): void
    {
        foreach (['fiestas' => 'fiesta', 'plantas' => 'planta', 'medicinales' => 'medicinal',
            'canciones' => 'cancion', 'flores' => 'flor', 'lluvias' => 'lluvia'] as $plural => $raiz) {
            $this->assertSame($raiz, BusquedaController::sinPlural($plural));
        }
    }

    public function test_deja_igual_palabras_cortas_o_sin_plural(): void
    {
        foreach (['mes', 'agua', 'virgen', 'maíz'] as $p) {
            $this->assertSame($p, BusquedaController::sinPlural($p));
        }
    }
}
