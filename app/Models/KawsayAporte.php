<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Facades\Schema;

/**
 * Aporte de la comunidad en un tema de Kawsay (como las aportaciones de Radio):
 * rol, nombre, institución, ubicación, título, detalle y varios archivos.
 * Se publica al enviarlo; desde el panel se puede ocultar, editar, mover de tema o borrar.
 */
class KawsayAporte extends Model
{
    protected $table = 'kawsay_aportes';

    /** Formatos de un tema donde se pueden compartir aportes. */
    public const TIPOS = ['ficha', 'teoria', 'presentacion', 'bibliografia', 'experiencia'];

    /** Quién comparte el aporte. */
    public const ROLES = ['Autoridades', 'Comunidades', 'Docente', 'Niñ@s y adolescentes'];

    /**
     * Color tierra de cada rol (fondo de avatar, borde y casilla marcada), tono oscuro
     * para textos sobre blanco y color del texto encima del color ('sobre'), todos con
     * contraste ≥ 4.5:1; ícono y etiqueta.
     */
    public const ROLES_META = [
        'Autoridades' => ['color' => '#a8432c', 'texto' => '#8c3522', 'sobre' => '#ffffff', 'icon' => 'fa-landmark', 'label' => 'Autoridades'],
        'Comunidades' => ['color' => '#7b5232', 'texto' => '#6b4529', 'sobre' => '#ffffff', 'icon' => 'fa-users', 'label' => 'Comunidades'],
        'Docente' => ['color' => '#3e6681', 'texto' => '#335670', 'sobre' => '#ffffff', 'icon' => 'fa-chalkboard-user', 'label' => 'Docente'],
        'Niñ@s y adolescentes' => ['color' => '#c4931f', 'texto' => '#7d5c0f', 'sobre' => '#3b2a06', 'icon' => 'fa-child', 'label' => 'Niñ@s y adolescentes'],
    ];

    /** Para aportes guardados con un rol anterior: gris neutro. */
    public const ROL_OTRO = ['color' => '#6b7264', 'texto' => '#555b4f', 'sobre' => '#ffffff', 'icon' => 'fa-user', 'label' => 'Comunidad'];

    public static function metaRol(?string $rol): array
    {
        return self::ROLES_META[$rol] ?? array_merge(self::ROL_OTRO, ['label' => $rol ?: self::ROL_OTRO['label']]);
    }

    protected $fillable = ['kawsay_tema_id', 'tipo_contenido', 'rol_nombre', 'nombre', 'titulo', 'institucion', 'ubicacion', 'detalle', 'is_approved'];

    protected $casts = ['is_approved' => 'boolean'];

    private static ?bool $disponible = null;

    /** ¿Ya existen las tablas? En producción llegan con el .sql; hasta entonces la sección no aparece. */
    public static function disponible(): bool
    {
        return self::$disponible ??= Schema::hasTable('kawsay_aporte_archivos');
    }

    /** El detalle es texto simple: se guarda sin etiquetas HTML. */
    public function setDetalleAttribute($value): void
    {
        $limpio = trim(strip_tags((string) $value));
        $this->attributes['detalle'] = $limpio === '' ? null : $limpio;
    }

    public static function etiquetaRol(?string $rol): string
    {
        return self::ROLES_META[$rol]['label'] ?? (string) $rol;
    }

    public function tema(): BelongsTo
    {
        return $this->belongsTo(KawsayTema::class, 'kawsay_tema_id');
    }

    public function archivos(): HasMany
    {
        return $this->hasMany(KawsayAporteArchivo::class, 'kawsay_aporte_id');
    }
}
