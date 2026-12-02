<?php

namespace App\Http\Controllers;

use App\Models\KawsayArchivo;
use App\Models\KawsayFormato;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

/**
 * CRUD de los iconos y formatos de materiales de Kawsay (Fichas, Teoría, Videos,
 * Galería, etc.) que aparecen en la vista pública de cada tema.
 */
class KawsayFormatoController extends Controller
{
    public function index()
    {
        abort_unless(KawsayFormato::disponible(), 503, 'Falta ejecutar el SQL de formatos de Kawsay en la base de datos.');

        $formatos = KawsayFormato::orderBy('orden')->orderBy('id')->get();
        $conteos = KawsayArchivo::selectRaw('tipo_contenido, COUNT(*) as total')
            ->groupBy('tipo_contenido')
            ->pluck('total', 'tipo_contenido');

        return view('kawsay.formatos.index', compact('formatos', 'conteos'));
    }

    public function create()
    {
        abort_unless(KawsayFormato::disponible(), 503, 'Falta ejecutar el SQL de formatos de Kawsay en la base de datos.');

        return view('kawsay.formatos.create');
    }

    public function store(Request $request)
    {
        $datos = $this->validar($request);
        $datos['orden'] = $datos['orden'] ?? ((int) KawsayFormato::max('orden') + 1);

        if ($request->hasFile('imagen')) {
            $datos['imagen'] = $this->guardarImagen($request, $datos['slug']);
        }

        KawsayFormato::create($datos);
        KawsayFormato::limpiarCache();

        return redirect()->route('kawsayformatos.index')->with('success', 'Formato creado.');
    }

    public function edit(KawsayFormato $formato)
    {
        return view('kawsay.formatos.edit', compact('formato'));
    }

    public function update(Request $request, KawsayFormato $formato)
    {
        $datos = $this->validar($request, $formato);

        if ($request->boolean('quitar_imagen')) {
            $this->eliminarImagenSiPersonalizada($formato->imagen, $formato->slug);
            $datos['imagen'] = null;
        }

        if ($request->hasFile('imagen')) {
            $this->eliminarImagenSiPersonalizada($formato->imagen, $formato->slug);
            $datos['imagen'] = $this->guardarImagen($request, $formato->slug);
        }

        $formato->update($datos);
        KawsayFormato::limpiarCache();

        return redirect()->route('kawsayformatos.index')->with('success', 'Icono y formato actualizados.');
    }

    public function destroy(KawsayFormato $formato)
    {
        if ($formato->esBase()) {
            return redirect()->route('kawsayformatos.index')
                ->with('error', 'Los formatos principales del sistema no se pueden eliminar, solo editar.');
        }

        $this->eliminarImagenSiPersonalizada($formato->imagen, $formato->slug);
        $formato->delete();
        KawsayFormato::limpiarCache();

        return redirect()->route('kawsayformatos.index')->with('success', 'Formato eliminado.');
    }

    private function validar(Request $request, ?KawsayFormato $formato = null): array
    {
        $rules = [
            'nombre' => 'required|string|max:80',
            'nombre_corto' => 'nullable|string|max:40',
            'icono_fa' => 'required|string|max:60|regex:/^fa-[a-z0-9-]+$/i',
            'color' => ['required', 'regex:/^#[0-9a-fA-F]{6}$/'],
            'orden' => 'nullable|integer|min:0|max:999',
            'imagen' => 'nullable|file|mimes:png,webp,jpg,jpeg,svg|max:2048',
        ];

        if (! $formato) {
            $request->merge(['slug' => Str::slug((string) ($request->input('slug') ?: $request->input('nombre')))]);
            $rules['slug'] = ['required', 'string', 'max:40', Rule::unique('kawsay_formatos', 'slug')];
        }

        $datos = $request->validate($rules, [
            'nombre.required' => 'Escribe el nombre del formato.',
            'icono_fa.regex' => 'El ícono Font Awesome debe empezar con "fa-" (ej. fa-file).',
            'color.regex' => 'Elige un color válido.',
            'slug.unique' => 'Ya existe un formato con ese identificador.',
            'imagen.mimes' => 'La imagen debe ser PNG, WebP, JPG o SVG.',
            'imagen.max' => 'La imagen no debe superar los 2 MB.',
        ]);

        unset($datos['imagen']);
        $datos['nombre_corto'] = trim((string) ($datos['nombre_corto'] ?? '')) ?: Str::limit($datos['nombre'], 40, '');
        $datos['color'] = strtolower($datos['color']);
        $datos['orden'] = isset($datos['orden']) ? (int) $datos['orden'] : ($formato?->orden ?? 0);

        return $datos;
    }

    private function guardarImagen(Request $request, string $slug): string
    {
        $dir = public_path('img/kawsay/formatos');
        File::ensureDirectoryExists($dir);

        $ext = strtolower($request->file('imagen')->getClientOriginalExtension() ?: 'png');
        $nombre = $slug . '-' . substr((string) now()->timestamp, -6) . '.' . $ext;
        $request->file('imagen')->move($dir, $nombre);

        return 'img/kawsay/formatos/' . $nombre;
    }

    private function eliminarImagenSiPersonalizada(?string $ruta, string $slug): void
    {
        if (! $ruta) {
            return;
        }
        // No borrar los archivos base versionados en git ({slug}.png)
        if ($ruta === "img/kawsay/formatos/{$slug}.png") {
            return;
        }
        $absoluta = public_path($ruta);
        if (is_file($absoluta)) {
            @unlink($absoluta);
        }
    }
}
