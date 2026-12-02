<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Schema;

/**
 * Formato de material en la vista pública de temas de Kawsay (Fichas, Teoría,
 * Videos, Galería, etc.). Permite editar nombre, etiqueta corta, color, orden
 * e ícono (imagen subida o clase Font Awesome) desde Kawsay-Formatos.
 */
class KawsayFormato extends Model
{
    protected $table = 'kawsay_formatos';

    protected $fillable = [
        'slug',
        'nombre',
        'nombre_corto',
        'icono_fa',
        'imagen',
        'color',
        'orden',
    ];

    /** Slugs base del sistema (tienen pantalla/visor propio; no se eliminan). */
    public const BASE_SLUGS = [
        'ficha',
        'teoria',
        'video',
        'presentacion',
        'bibliografia',
        'galeria',
        'audio',
        'experiencia',
        'mapa',
    ];

    private static ?bool $disponible = null;

    private static $cacheLista = null;

    public static function disponible(): bool
    {
        return self::$disponible ??= Schema::hasTable('kawsay_formatos');
    }

    public static function limpiarCache(): void
    {
        self::$cacheLista = null;
    }

    public static function lista()
    {
        if (! self::disponible()) {
            return collect();
        }

        return self::$cacheLista ??= self::orderBy('orden')->orderBy('id')->get();
    }

    public function esBase(): bool
    {
        return in_array($this->slug, self::BASE_SLUGS, true);
    }

    public function imagenUrl(): ?string
    {
        if (! $this->imagen) {
            return null;
        }

        $ruta = public_path($this->imagen);

        return is_file($ruta) ? asset($this->imagen) . '?v=' . @filemtime($ruta) : null;
    }
}
