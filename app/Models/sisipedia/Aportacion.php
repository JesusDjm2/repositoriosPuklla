<?php

namespace App\Models\sisipedia;

use Illuminate\Database\Eloquent\Model;

class Aportacion extends Model
{
    protected $table = 'aportaciones';

    /** Roles en formulario general (portada) y en vista pública de cada registro */
    public const ROLES = ['Equipo Puklla', 'Docente', 'Líder', 'Niño/Estudiante'];

    /** Roles permitidos cuando el aporte está ligado a una categoría concreta (misma lista que en portada) */
    public const ROLES_CON_REGISTRO = ['Equipo Puklla', 'Docente', 'Líder', 'Niño/Estudiante'];

    /** Etiqueta visible para el rol almacenado como «Líder» */
    public const ROL_LIDER_ETIQUETA = 'Lidereza/Líder';

    /** Rol cuyo nombre completo NO se muestra en público (menores de edad). */
    public const ROL_MENOR = 'Niño/Estudiante';

    /**
     * Color, ícono (Font Awesome 6, vistas públicas) y ayuda de cada rol.
     * Única fuente: antes cada vista tenía su propio mapa y los colores no coincidían.
     */
    public const ROL_META = [
        'Equipo Puklla' => ['color' => '#6f42c1', 'icon' => 'fa-users', 'hint' => 'Institucional'],
        'Docente' => ['color' => '#0d6efd', 'icon' => 'fa-chalkboard-teacher', 'hint' => 'Educador'],
        'Líder' => ['color' => '#198754', 'icon' => 'fa-star', 'hint' => 'Comunidad'],
        'Niño/Estudiante' => ['color' => '#c2410c', 'icon' => 'fa-child', 'hint' => 'Estudiante'],
    ];

    /** @return array{color:string, icon:string, hint:string} */
    public static function rolMeta(?string $rolNombre): array
    {
        return self::ROL_META[$rolNombre] ?? ['color' => '#6c757d', 'icon' => 'fa-user', 'hint' => ''];
    }

    /**
     * Nombre para mostrar en páginas públicas. De niñas, niños y estudiantes
     * solo se muestra el primer nombre y la inicial del apellido ("Rosa M."):
     * su nombre completo junto a su escuela y comunidad los hace identificables.
     * El nombre completo queda guardado y lo ve el equipo en el panel.
     */
    public function getNombrePublicoAttribute(): string
    {
        $nombre = trim(preg_replace('/\s+/u', ' ', (string) $this->nombre_ol));

        if ($this->rol_nombre !== self::ROL_MENOR || $nombre === '') {
            return $nombre;
        }

        $partes = explode(' ', $nombre);
        $primero = mb_strtoupper(mb_substr($partes[0], 0, 1)).mb_substr($partes[0], 1);

        return count($partes) > 1
            ? $primero.' '.mb_strtoupper(mb_substr($partes[1], 0, 1)).'.'
            : $primero;
    }

    /** Iniciales (máx. 2) para el avatar, a partir del nombre público. */
    public function getInicialesAttribute(): string
    {
        return collect(explode(' ', $this->nombre_publico))
            ->filter()
            ->take(2)
            ->map(fn ($p) => mb_strtoupper(mb_substr($p, 0, 1)))
            ->implode('') ?: '?';
    }

    /** Título para mostrar: el que escribió la persona o "Aporte de …". */
    public function getTituloMostrarAttribute(): string
    {
        return $this->titulo ?: 'Aporte de '.$this->nombre_publico;
    }

    protected $fillable = [
        'category_id',
        'rol_nombre',
        'nombre_ol',
        'titulo',
        'institucion',
        'ubicacion',
        'detalle',
        'imagen',
        'pdf',
        'doc',
        'audio',
        'video',
        'is_approved',
        'reportes',
        'reportado_en',
    ];

    protected $casts = [
        'is_approved' => 'boolean',
        'reportes' => 'integer',
        'reportado_en' => 'datetime',
    ];

    /** Aportes visibles en público (se publican al instante; el equipo puede ocultarlos). */
    public function scopePublicadas($query)
    {
        return $query->where('is_approved', true);
    }

    /**
     * El detalle llega del editor (Summernote) de un formulario PÚBLICO y se
     * muestra con {!! !!}: se limpia al guardar, venga de donde venga
     * (store, storeStandalone, update o cualquier código futuro).
     */
    public function setDetalleAttribute($value): void
    {
        $value = (string) $value;

        // El formulario público es un área de texto simple (antes Summernote, muy pesado
        // para celulares). Sin etiquetas: se escapa y se respetan los párrafos y saltos
        // de línea que escribió la persona. Con etiquetas (editor del panel): se limpia.
        if ($value !== '' && ! preg_match('/<(p|br|div|ul|ol|li|strong|b|em|i|a)\b[^>]*>/i', $value)) {
            $value = self::textoAHtml($value);
        }

        $limpio = \App\Services\HtmlSeguro::limpiar($value);
        $this->attributes['detalle'] = $limpio === '' ? null : $limpio;
    }

    /**
     * Texto simple (área de texto del formulario público) → HTML seguro: todo se escapa
     * ("<algo>" queda como texto) y se conservan párrafos (línea en blanco) y saltos de línea.
     */
    public static function textoAHtml(?string $texto): string
    {
        $texto = trim(str_replace("\r", '', (string) $texto));
        if ($texto === '') {
            return '';
        }

        return collect(preg_split("/\n{2,}/u", $texto))
            ->map(fn ($p) => trim($p))
            ->filter()
            ->map(fn ($p) => '<p>'.nl2br(e($p), false).'</p>')
            ->implode('');
    }

    /**
     * ¿Ya existe la columna `reportes` en esta base? En producción aparece al ejecutar
     * database/migracion_produccion_sisipedia_reportes_20261118.sql; hasta entonces el
     * botón "Reportar" no se muestra y nada falla. Se consulta una vez por petición.
     */
    public static function admiteReportes(): bool
    {
        static $existe = null;

        return $existe ??= \Illuminate\Support\Facades\Schema::hasColumn('aportaciones', 'reportes');
    }

    /*
     * Aviso al equipo de aportes nuevos, sin correo ni columnas nuevas: se guarda
     * en caché cuándo vio cada persona el panel de aportaciones por última vez.
     * Si la caché se limpia, cuenta los aportes de los últimos 7 días.
     */
    private static function claveVisto($user): string
    {
        return 'sisipedia:aportes-visto:'.($user?->id ?? 0);
    }

    public static function vistoHasta($user): \Illuminate\Support\Carbon
    {
        $guardado = \Illuminate\Support\Facades\Cache::get(self::claveVisto($user));

        return $guardado ? \Illuminate\Support\Carbon::parse($guardado) : now()->subDays(7);
    }

    public static function marcarVisto($user): void
    {
        \Illuminate\Support\Facades\Cache::forever(self::claveVisto($user), now()->toIso8601String());
        \Illuminate\Support\Facades\Cache::forget(self::claveVisto($user).':conteo');
    }

    /** Cuántos aportes llegaron desde la última visita de $user al panel. */
    public static function nuevasPara($user): int
    {
        if (! $user) {
            return 0;
        }

        return \Illuminate\Support\Facades\Cache::remember(
            self::claveVisto($user).':conteo',
            60,
            fn () => static::where('created_at', '>', self::vistoHasta($user))->count()
        );
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function archivos()
    {
        return $this->hasMany(AportacionArchivo::class);
    }

    public function archivosPorTipo(string $tipo)
    {
        return $this->archivos()->where('tipo', $tipo);
    }

    /** Texto para mostrar el rol (p. ej. Líder → Lidereza/Líder). */
    public static function etiquetaRol(?string $rolNombre): string
    {
        if ($rolNombre === 'Líder') {
            return self::ROL_LIDER_ETIQUETA;
        }

        return $rolNombre ?? '';
    }
}
