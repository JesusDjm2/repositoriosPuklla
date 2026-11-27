<?php

namespace App\Http\Controllers;

use App\Models\KawsayArchivo;
use App\Models\KawsayArea;
use App\Services\KawsayTaxonomia;
use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;

class KawsayAreaAdminController extends Controller
{
    /**
     * Las áreas ahora son el Panel Kawsay (AdminController::kawsay → panel()).
     * Esta ruta queda para los enlaces y redirecciones que ya existen (crear, editar,
     * borrar vuelven aquí): reflash() conserva el aviso de "guardado" en el salto.
     */
    public function index()
    {
        session()->reflash();

        return redirect()->route('adminKawsay');
    }

    /** Panel Kawsay: una pestaña por área con sus temas y el estado de contenido. */
    public function panel()
    {
        $areas = KawsayArea::with(['temas' => fn ($q) => $q->withCount('comentarios')])
            ->withCount('temas')
            ->orderBy('orden')
            ->get();

        // Archivos por tema y por tipo de contenido: [tema_id => [tipo => total]]
        $conteos = KawsayArchivo::selectRaw('kawsay_tema_id, tipo_contenido, count(*) as total')
            ->groupBy('kawsay_tema_id', 'tipo_contenido')
            ->get()
            ->groupBy('kawsay_tema_id')
            ->map(fn ($filas) => $filas->pluck('total', 'tipo_contenido')->all())
            ->all();

        $tiposContenido = KawsayTaxonomia::tiposContenido();

        return view('kawsay.areas_admin.index', compact('areas', 'conteos', 'tiposContenido'));
    }

    public function create()
    {
        return view('kawsay.areas_admin.create');
    }

    public function store(Request $request)
    {
        $validated = $this->validarDatos($request);

        $validated['slug'] = $this->slugUnico($validated['nombre']);

        if (empty($validated['orden'])) {
            $validated['orden'] = (int) KawsayArea::max('orden') + 1;
        }

        if ($request->hasFile('imagen')) {
            $validated['imagen'] = $this->storeImage($request->file('imagen'), $validated['slug']);
        }

        $area = KawsayArea::create($validated);

        // Al panel, con la pestaña de la nueva área abierta
        return redirect()->to(route('adminKawsay').'#area-'.$area->id)->with('success', 'Área creada correctamente.');
    }

    public function edit(KawsayArea $area)
    {
        return view('kawsay.areas_admin.edit', compact('area'));
    }

    public function update(Request $request, KawsayArea $area)
    {
        $validated = $this->validarDatos($request);

        if (Str::slug($validated['nombre']) !== $area->slug) {
            $validated['slug'] = $this->slugUnico($validated['nombre'], $area->id);
        }

        if ($request->boolean('remove_imagen')) {
            if ($area->imagen && file_exists(public_path($area->imagen))) {
                unlink(public_path($area->imagen));
            }
            $validated['imagen'] = null;
        }
        if ($request->hasFile('imagen')) {
            if ($area->imagen && file_exists(public_path($area->imagen))) {
                unlink(public_path($area->imagen));
            }
            $validated['imagen'] = $this->storeImage($request->file('imagen'), $validated['slug'] ?? $area->slug);
        }

        $area->update($validated);

        return redirect()->to(route('adminKawsay').'#area-'.$area->id)->with('success', 'Área actualizada correctamente.');
    }

    public function destroy(KawsayArea $area)
    {
        if ($area->temas()->exists()) {
            return back()->withErrors(['area' => 'No se puede eliminar: todavía tiene temas asociados. Muévelos o elimínalos primero.']);
        }

        if ($area->imagen && file_exists(public_path($area->imagen))) {
            unlink(public_path($area->imagen));
        }

        $area->delete();

        return redirect()->route('adminKawsay')->with('success', 'Área eliminada.');
    }

    private function validarDatos(Request $request): array
    {
        return $request->validate([
            'nombre' => 'required|string|max:255',
            'color' => 'nullable|string|max:20|regex:/^#[0-9a-fA-F]{6}$/',
            'descripcion' => 'nullable|string|max:2000',
            'imagen' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
            'orden' => 'nullable|integer',
        ], [
            // La app está en inglés: mensajes propios para que se entiendan.
            'nombre.required' => 'Escribe el nombre del área.',
            'color.regex' => 'El color no es válido. Elígelo con el selector.',
            'descripcion.max' => 'La descripción es muy larga (máximo 2000 letras).',
            'imagen.image' => 'El archivo debe ser una imagen (JPG, PNG o WEBP).',
            'imagen.mimes' => 'La imagen debe ser JPG, PNG o WEBP.',
            'imagen.max' => 'La imagen pesa más de 2 MB. Usa una más liviana (puedes comprimirla en tinypng.com).',
            'imagen.uploaded' => 'La imagen no se pudo subir: pesa demasiado para el servidor.',
        ]);
    }

    private function slugUnico(string $nombre, ?int $ignorarId = null): string
    {
        $base = Str::slug($nombre);
        $slug = $base;
        $i = 1;

        while (
            KawsayArea::where('slug', $slug)
                ->when($ignorarId, fn ($q) => $q->where('id', '!=', $ignorarId))
                ->exists()
        ) {
            $slug = "{$base}-{$i}";
            $i++;
        }

        return $slug;
    }

    /**
     * Guarda la imagen con un nombre NUEVO cada vez (slug + fecha). Antes usaba siempre
     * "slug.png": al reemplazarla la dirección no cambiaba y el navegador y la caché del
     * hosting seguían mostrando la imagen vieja ("no se actualiza la imagen del área").
     */
    private function storeImage(UploadedFile $file, string $slug): string
    {
        $carpeta = 'img/kawsay/areas';
        $extension = strtolower($file->getClientOriginalExtension() ?: $file->extension());
        $nombreArchivo = $slug.'-'.now()->format('YmdHis').".{$extension}";
        $directorio = public_path($carpeta);
        $rutaCompleta = "{$directorio}/{$nombreArchivo}";

        $counter = 1;
        while (file_exists($rutaCompleta)) {
            $nombreArchivo = "{$slug}-{$counter}.{$extension}";
            $rutaCompleta = "{$directorio}/{$nombreArchivo}";
            $counter++;
        }

        if (! file_exists($directorio)) {
            mkdir($directorio, 0755, true);
        }

        $file->move($directorio, $nombreArchivo);

        return "{$carpeta}/{$nombreArchivo}";
    }
}
