<?php

namespace App\Models;

use App\Services\GoogleDriveService;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Archivo de un aporte de Kawsay. Se guarda primero en el servidor (ruta_local) y
 * un job lo sube a la carpeta de Kawsay en Drive (drive_id). Mientras tanto se
 * muestra "Procesando…"; si falla, queda fallo_en.
 */
class KawsayAporteArchivo extends Model
{
    protected $table = 'kawsay_aporte_archivos';

    protected $fillable = ['kawsay_aporte_id', 'tipo', 'drive_id', 'ruta_local', 'fallo_en', 'nombre_original', 'peso_mb'];

    protected $casts = ['fallo_en' => 'datetime', 'descargas' => 'integer'];

    /** Extensiones aceptadas por tipo (iguales a Radio). */
    public const MIMES = [
        'imagen' => ['jpg', 'jpeg', 'png', 'webp', 'gif'],
        'pdf' => ['pdf'],
        'doc' => ['doc', 'docx'],
        'audio' => ['mp3', 'wav', 'ogg', 'mpeg', 'm4a'],
        'video' => ['mp4', 'webm', 'mov', 'm4v'],
    ];

    /** Límite por tipo en KB (iguales a Radio). */
    public const MAX_KB = [
        'imagen' => 10240,
        'pdf' => 102400,
        'doc' => 102400,
        'audio' => 153600,
        'video' => 307200,
    ];

    public static function tipoPorExtension(string $extension): ?string
    {
        $extension = strtolower($extension);
        foreach (self::MIMES as $tipo => $exts) {
            if (in_array($extension, $exts, true)) {
                return $tipo;
            }
        }

        return null;
    }

    /** Sigue en cola para subirse a Drive. */
    public function getPendienteAttribute(): bool
    {
        return $this->drive_id === null && $this->fallo_en === null;
    }

    public function aporte(): BelongsTo
    {
        return $this->belongsTo(KawsayAporte::class, 'kawsay_aporte_id');
    }

    public function getUrl(): string
    {
        return GoogleDriveService::getUrl($this->drive_id);
    }
}
