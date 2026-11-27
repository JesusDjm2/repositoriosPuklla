<?php

namespace App\Jobs;

use App\Models\KawsayAporteArchivo;
use App\Services\GoogleDriveService;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Http\UploadedFile;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Storage;

/**
 * Sube a Google Drive, en segundo plano, un archivo de un aporte de Kawsay, a las
 * carpetas de Kawsay (grupo 'kawsay' de config/google-drive.php), igual que
 * SubirArchivoAportacionJob hace con Radio. El formulario solo guarda el archivo
 * en el servidor y responde al instante: subir un video grande a Drive dentro de
 * la misma petición cortaba la conexión (504) con internet lento.
 */
class SubirArchivoKawsayAporteJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public int $tries = 3;

    public int $timeout = 290;

    public function __construct(public int $archivoId)
    {
    }

    /** @return array<int,int> */
    public function backoff(): array
    {
        return [10, 60, 180];
    }

    public function handle(GoogleDriveService $drive): void
    {
        $archivo = KawsayAporteArchivo::find($this->archivoId);
        if (! $archivo || ! $archivo->ruta_local) {
            return;
        }

        $disco = Storage::disk('local');
        if (! $disco->exists($archivo->ruta_local)) {
            $archivo->update(['fallo_en' => now()]);

            return;
        }

        $subido = new UploadedFile(
            $disco->path($archivo->ruta_local),
            $archivo->nombre_original ?? basename($archivo->ruta_local),
            null,
            null,
            true
        );

        $driveId = $drive->upload($subido, $archivo->tipo, basename($archivo->ruta_local), 'kawsay');

        $ruta = $archivo->ruta_local;
        $archivo->update(['drive_id' => $driveId, 'ruta_local' => null]);
        $disco->delete($ruta);
    }

    public function failed(\Throwable $e): void
    {
        KawsayAporteArchivo::find($this->archivoId)?->update(['fallo_en' => now()]);

        report($e);
    }
}
