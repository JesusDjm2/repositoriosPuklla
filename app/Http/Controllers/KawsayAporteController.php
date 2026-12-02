<?php

namespace App\Http\Controllers;

use App\Jobs\SubirArchivoKawsayAporteJob;
use App\Models\KawsayAporte;
use App\Models\KawsayAporteArchivo;
use App\Models\KawsayArea;
use App\Models\KawsayTema;
use App\Services\Contador;
use App\Services\GoogleDriveService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

/**
 * Aportes de la comunidad en Kawsay, con las mismas funciones que las aportaciones
 * de Radio/Sisipedia (sisipedia\AportacionController):
 * - Público: en cada tema, el visitante elige su rol, cuenta su aporte y sube varios
 *   archivos (imagen, PDF, Word, audio, video). Se publica al enviarlo.
 * - Los archivos se guardan en el servidor y un job los sube a las carpetas de Kawsay
 *   en Drive (SubirArchivoKawsayAporteJob).
 * - Panel (Kawsay-Aportes): filtrar, editar, ocultar/publicar, mover de tema,
 *   agregar o quitar archivos y eliminar.
 */
class KawsayAporteController extends Controller
{
    private const MAX_ARCHIVOS = 10;

    public function __construct(private GoogleDriveService $drive)
    {
    }

    // ───────────────────────── Público ─────────────────────────

    public function store(Request $request, string $area, string $temaSlug, string $tipo)
    {
        abort_unless(in_array($tipo, KawsayAporte::TIPOS, true), 404);
        $areaModel = KawsayArea::where('slug', $area)->firstOrFail();
        $tema = $areaModel->temas()->where('slug', $temaSlug)->firstOrFail();
        $volver = route('kawsay.contenido', [$area, $temaSlug, $tipo]) . '#aportes';

        // Archivo más grande que lo que acepta PHP: el POST llega vacío.
        if ((int) $request->server('CONTENT_LENGTH') > 0 && empty($request->all()) && $request->files->count() === 0) {
            $maxMb = (int) ini_get('upload_max_filesize');

            return redirect($volver)->withErrors(['archivos' => "Un archivo supera el límite permitido ({$maxMb} MB). Usa archivos más pequeños o comprímelos."], 'aporte');
        }

        // Campo trampa: las personas no lo ven; los robots lo llenan.
        if ($request->filled('sitio_web')) {
            return redirect($volver)->with('aporte_ok', '¡Gracias por tu aporte!');
        }

        $validador = Validator::make($request->all(), $this->reglas(), $this->mensajes());
        if ($validador->fails()) {
            return redirect($volver)->withErrors($validador, 'aporte')->withInput();
        }

        if (app(\App\Services\FiltroMalasPalabras::class)->algunoContiene([
            $request->input('nombre'),
            $request->input('titulo'),
            $request->input('institucion'),
            $request->input('ubicacion'),
            $request->input('detalle'),
        ])) {
            return redirect($volver)
                ->withErrors(['detalle' => 'Tu aporte contiene palabras no permitidas. Por favor, usa un lenguaje respetuoso.'], 'aporte')
                ->withInput();
        }

        $aporte = KawsayAporte::create($request->only(['rol_nombre', 'nombre', 'titulo', 'institucion', 'ubicacion', 'detalle']) + [
            'kawsay_tema_id' => $tema->id,
            'tipo_contenido' => $tipo,
            'is_approved' => true,
        ]);

        $this->procesarArchivos($request, $aporte, $tema->slug . '-' . $tipo);

        return redirect($volver)->with('aporte_ok', 'Tu aporte ya está publicado. ¡Gracias por compartir!'
            . ($request->hasFile('archivos') ? ' Tus archivos se están procesando y aparecerán en unos minutos.' : ''));
    }

    /** Descarga contada: suma y lleva a la descarga directa de Drive. */
    public function descargar(Request $request, KawsayAporteArchivo $archivo)
    {
        abort_unless($archivo->drive_id && $archivo->aporte?->is_approved, 404);

        Contador::sumar($archivo, 'descargas', 'kawsay_aportes_descargados', $request);

        return redirect()->away(GoogleDriveService::getEmbedUrl($archivo->drive_id));
    }

    // ───────────────────────── Panel ─────────────────────────

    public function index(Request $request)
    {
        abort_unless(KawsayAporte::disponible(), 503, 'Falta ejecutar el SQL de aportes de Kawsay (20261117) en la base de datos.');

        $query = KawsayAporte::with(['tema.area', 'archivos'])->latest();

        if ($request->filled('estado')) {
            $query->where('is_approved', $request->estado === 'publicado');
        }
        if ($request->filled('tipo')) {
            $query->where('tipo_contenido', $request->tipo);
        }
        if ($request->filled('rol')) {
            $query->where('rol_nombre', $request->rol);
        }
        if ($request->filled('area')) {
            $query->whereHas('tema', fn ($q) => $q->where('kawsay_area_id', $request->area));
        }
        if ($request->filled('q')) {
            $q = $request->q;
            $query->where(fn ($s) => $s->where('nombre', 'like', "%{$q}%")
                ->orWhere('titulo', 'like', "%{$q}%")
                ->orWhere('institucion', 'like', "%{$q}%")
                ->orWhere('ubicacion', 'like', "%{$q}%")
                ->orWhereHas('tema', fn ($t) => $t->where('titulo', 'like', "%{$q}%")));
        }

        $aportes = $query->paginate(20)->withQueryString();

        $resumen = KawsayAporte::selectRaw('COUNT(*) AS total, SUM(is_approved = 1) AS publicados')->first();
        $conteo = [
            'total' => (int) $resumen->total,
            'publicados' => (int) $resumen->publicados,
            'ocultos' => (int) $resumen->total - (int) $resumen->publicados,
            'archivos' => KawsayAporteArchivo::count(),
            'fallidos' => KawsayAporteArchivo::whereNotNull('fallo_en')->count(),
        ];
        $areas = KawsayArea::orderBy('orden')->get(['id', 'nombre', 'color']);

        return view('kawsay.aportes_admin.index', compact('aportes', 'conteo', 'areas'));
    }

    public function edit(KawsayAporte $aporte)
    {
        $aporte->load(['archivos', 'tema.area']);
        $temasPorArea = KawsayArea::orderBy('orden')
            ->with(['temas' => fn ($q) => $q->orderBy('orden')->select('id', 'kawsay_area_id', 'titulo')])
            ->get(['id', 'nombre']);

        return view('kawsay.aportes_admin.edit', compact('aporte', 'temasPorArea'));
    }

    public function update(Request $request, KawsayAporte $aporte)
    {
        $request->validate($this->reglas() + [
            'kawsay_tema_id' => 'nullable|exists:kawsay_temas,id',
            'tipo_contenido' => 'nullable|in:' . implode(',', KawsayAporte::TIPOS),
            'is_approved' => 'boolean',
        ], $this->mensajes());

        $aporte->update($request->only(['rol_nombre', 'nombre', 'titulo', 'institucion', 'ubicacion', 'detalle', 'kawsay_tema_id', 'tipo_contenido'])
            + ['is_approved' => $request->boolean('is_approved')]);

        $this->procesarArchivos($request, $aporte, $aporte->tema?->slug ?? 'sin-tema');

        return redirect()->route('kawsayaportes.edit', $aporte)->with('success', 'Aporte actualizado.');
    }

    /** Publicar u ocultar sin entrar a editar. */
    public function alternar(KawsayAporte $aporte)
    {
        $aporte->update(['is_approved' => ! $aporte->is_approved]);

        return back()->with('success', $aporte->is_approved ? 'Aporte publicado.' : 'Aporte oculto: ya no se ve en el sitio.');
    }

    public function destroy(KawsayAporte $aporte)
    {
        $aporte->archivos->each(fn ($a) => $this->borrarArchivo($a));
        $aporte->delete();

        return redirect()->route('kawsayaportes.index')->with('success', 'Aporte eliminado, junto con sus archivos en Drive.');
    }

    public function destroyArchivo(KawsayAporteArchivo $archivo)
    {
        $this->borrarArchivo($archivo);

        return back()->with('success', 'Archivo eliminado.');
    }

    // ───────────────────────── Apoyo ─────────────────────────

    private function reglas(): array
    {
        $extensiones = collect(KawsayAporteArchivo::MIMES)->flatten()->implode(',');

        return [
            'rol_nombre' => 'required|in:' . implode(',', KawsayAporte::ROLES),
            'nombre' => 'required|string|min:2|max:255',
            'titulo' => 'nullable|string|max:255',
            'institucion' => 'nullable|string|max:255',
            'ubicacion' => 'nullable|string|max:255',
            'detalle' => 'nullable|string|max:5000',
            'archivos' => 'nullable|array|max:' . self::MAX_ARCHIVOS,
            'archivos.*' => ['file', 'mimes:' . $extensiones, 'max:307200'],
        ];
    }

    private function mensajes(): array
    {
        return [
            'rol_nombre.required' => 'Elige quién eres (paso 1).',
            'nombre.required' => 'Escribe tu nombre.',
            'archivos.max' => 'Puedes subir hasta ' . self::MAX_ARCHIVOS . ' archivos por aporte.',
            'archivos.*.mimes' => 'Ese tipo de archivo no se acepta. Usa fotos, PDF, Word, audio o video.',
            'archivos.*.max' => 'Un archivo pesa más de 300 MB.',
        ];
    }

    /**
     * Guarda cada archivo en el servidor y encarga su subida a Drive a la cola
     * (las carpetas de Kawsay). Los que no tienen un tipo aceptado o superan el
     * límite de su tipo se omiten.
     */
    private function procesarArchivos(Request $request, KawsayAporte $aporte, string $prefijo): void
    {
        if (! $request->hasFile('archivos')) {
            return;
        }

        foreach ($request->file('archivos') as $archivo) {
            $tipo = KawsayAporteArchivo::tipoPorExtension($archivo->getClientOriginalExtension());
            if (! $tipo || $archivo->getSize() > KawsayAporteArchivo::MAX_KB[$tipo] * 1024) {
                continue;
            }

            $nombreOriginal = $archivo->getClientOriginalName();
            $nombreDrive = 'aporte-' . $prefijo . '-' . Str::slug($aporte->nombre) . '-' . Str::random(4) . '-' . $nombreOriginal;

            $registro = KawsayAporteArchivo::create([
                'kawsay_aporte_id' => $aporte->id,
                'tipo' => $tipo,
                'ruta_local' => $archivo->storeAs('kawsay-aportes-pendientes', $nombreDrive, 'local'),
                'nombre_original' => $nombreOriginal,
                'peso_mb' => round($archivo->getSize() / (1024 * 1024), 2),
            ]);

            SubirArchivoKawsayAporteJob::dispatch($registro->id);
        }
    }

    private function borrarArchivo(KawsayAporteArchivo $archivo): void
    {
        if ($archivo->drive_id) {
            $this->drive->delete($archivo->drive_id);
        }
        if ($archivo->ruta_local) {
            Storage::disk('local')->delete($archivo->ruta_local);
        }
        $archivo->delete();
    }
}
