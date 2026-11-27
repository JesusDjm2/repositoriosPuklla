<?php

namespace App\Http\Controllers;

use App\Models\KawsayMateria;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

/**
 * Materias (áreas curriculares) de las fichas de Kawsay: Matemática, CTA,
 * Sociales, Comunicación… Cada una con nombre, etiqueta corta y color; el color
 * identifica la materia en la página pública de Fichas.
 */
class KawsayMateriaController extends Controller
{
    public function index()
    {
        abort_unless(KawsayMateria::disponible(), 503, 'Falta ejecutar el SQL de Kawsay (20261117) en la base de datos.');

        $materias = KawsayMateria::withCount('archivos')->orderBy('orden')->orderBy('nombre')->get();

        return view('kawsay.materias.index', compact('materias'));
    }

    public function create()
    {
        return view('kawsay.materias.create');
    }

    public function store(Request $request)
    {
        $datos = $this->validar($request);
        $datos['orden'] = (int) KawsayMateria::max('orden') + 1;
        KawsayMateria::create($datos);

        return redirect()->route('kawsaymaterias.index')->with('success', 'Materia creada.');
    }

    public function edit(KawsayMateria $materia)
    {
        return view('kawsay.materias.edit', compact('materia'));
    }

    public function update(Request $request, KawsayMateria $materia)
    {
        $materia->update($this->validar($request, $materia));

        return redirect()->route('kawsaymaterias.index')->with('success', 'Materia actualizada.');
    }

    public function destroy(KawsayMateria $materia)
    {
        $materia->delete(); // las fichas se quedan; solo pierden esta materia (cascade en la tabla intermedia)

        return redirect()->route('kawsaymaterias.index')->with('success', 'Materia eliminada.');
    }

    private function validar(Request $request, ?KawsayMateria $materia = null): array
    {
        $request->merge(['slug' => Str::slug((string) $request->input('nombre'))]);

        $datos = $request->validate([
            'nombre' => 'required|string|max:80',
            'etiqueta' => 'nullable|string|max:30',
            'color' => ['required', 'regex:/^#[0-9a-fA-F]{6}$/'],
            'slug' => ['required', 'max:40', Rule::unique('kawsay_materias', 'slug')->ignore($materia?->id)],
        ], [
            'nombre.required' => 'Escribe el nombre de la materia.',
            'color.regex' => 'Elige un color.',
            'slug.unique' => 'Ya existe una materia con ese nombre.',
        ]);

        $datos['etiqueta'] = trim((string) ($datos['etiqueta'] ?? '')) ?: Str::limit($datos['nombre'], 30, '');
        $datos['color'] = strtolower($datos['color']);

        return $datos;
    }
}
