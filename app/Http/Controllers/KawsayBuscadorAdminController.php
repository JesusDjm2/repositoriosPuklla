<?php

namespace App\Http\Controllers;

use App\Services\KawsayBuscadorAdmin;
use Illuminate\Http\Request;

/**
 * Buscador del panel de Kawsay (barra superior de todas sus vistas).
 * index(): página con todos los resultados agrupados. sugerencias(): JSON para la lista en vivo.
 */
class KawsayBuscadorAdminController extends Controller
{
    public function index(Request $request, KawsayBuscadorAdmin $buscador)
    {
        $q = trim((string) $request->query('q', ''));
        $grupos = mb_strlen($q) >= 2 ? $buscador->buscar($q, 50) : [];
        $total = array_sum(array_column($grupos, 'total'));

        return view('kawsay.buscar_admin', compact('q', 'grupos', 'total'));
    }

    public function sugerencias(Request $request, KawsayBuscadorAdmin $buscador)
    {
        $q = trim((string) $request->query('q', ''));
        $grupos = mb_strlen($q) >= 2 ? $buscador->buscar($q, 4) : [];

        return response()->json([
            'q' => $q,
            'grupos' => array_values($grupos),
            'url' => route('kawsaybuscar.index', ['q' => $q]),
        ]);
    }
}
