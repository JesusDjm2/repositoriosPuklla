<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Support\Facades\Schema;

/**
 * Materia (área curricular) donde se aplica una ficha: Matemática, CTA, Sociales,
 * Comunicación… Se administra en Kawsay-Materias; su color identifica la materia
 * en la página de Fichas (punto junto a cada ficha y botones de filtro).
 */
class KawsayMateria extends Model
{
    protected $table = 'kawsay_materias';

    protected $fillable = ['nombre', 'etiqueta', 'slug', 'color', 'orden'];

    private static ?bool $disponible = null;

    public function archivos(): BelongsToMany
    {
        return $this->belongsToMany(KawsayArchivo::class, 'kawsay_archivo_materia', 'kawsay_materia_id', 'kawsay_archivo_id');
    }

    /** ¿Ya existen las tablas? En producción llegan con el .sql 20261117; hasta entonces no se usan. */
    public static function disponible(): bool
    {
        return self::$disponible ??= Schema::hasTable('kawsay_archivo_materia');
    }

    /** Todas, en el orden del panel (vacío si las tablas aún no existen). */
    public static function lista()
    {
        return self::disponible() ? self::orderBy('orden')->orderBy('nombre')->get() : collect();
    }
}
