<?php

namespace App\Models\sisipedia;

use Illuminate\Database\Eloquent\Model;

class CategoryFile extends Model
{
    protected $fillable = ['category_id', 'tipo', 'drive_id', 'nombre_original', 'orden'];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    /** Etiqueta legible para mostrar en vista */
    public function getNombreDisplayAttribute(): string
    {
        return $this->nombre_original
            ?? ucfirst($this->tipo) . ' ' . $this->id;
    }

    /**
     * Nombre para personas: sin extensión ni el código de archivo de la Radio.
     *   "053 - 16NOV16 - MS - NI El Wanllanakuy en la hacienda.mp3" → "El Wanllanakuy en la hacienda"
     *   "085-28JUL06-D-NI BAÑOS TERMALES DE LARES.mp3"            → "Baños termales de lares"
     *   "TikaPata012009.pdf"                                       → "Tika Pata (01-2009)"
     */
    public function getNombreLegibleAttribute(): string
    {
        return self::legible($this->nombre_original) ?: $this->nombre_display;
    }

    public static function legible(?string $nombre): string
    {
        $base = trim(preg_replace('/\.[a-z0-9]{2,4}$/i', '', (string) $nombre));
        if ($base === '') {
            return '';
        }

        // Audios: número, fecha (16NOV16, 12-Abr, 20OCTO6), siglas del lugar y "NI"/"T".
        $sinCodigo = preg_replace(
            '/^\d{1,3}\s*[-–]?\s*'                       // 053 -
            // 16NOV, 12-Abr, 19 abril; también los tipeos frecuentes 016JUL, 170CT (cero por O), 20AG018
            .'\d{1,3}[-\s]?(?i:ene|feb|mar|abr|may|jun|jul|ago|ag0|set|sep|oct|0ct|nov|dic)\p{Ll}*'
            .'(?:[-\s]?[0-9O]{2})?[-–\s]*'                 // 16, 08, O6 (año)
            .'(?:[A-Z]{1,4}[-–\s]+)?(?:[A-Z]{2,4}\s*[-–]\s*)?' // MS, CUC - EESP -
            .'(?:\d{1,3}[-–\s]+)?'                         // número repetido (015 Pastoreo)
            .'(?:A?T\s+)?(?:(?:NI|ni)[\s-]+)?(?:T\s+)?/u', // T NI, AT NI, NI, NI T
            '',
            $base
        );
        if ($sinCodigo !== null && trim($sinCodigo) !== '' && $sinCodigo !== $base) {
            $texto = trim($sinCodigo);
            // TODO EN MAYÚSCULAS se lee como un grito: se deja en tipo oración.
            if (mb_strtoupper($texto) === $texto && preg_match('/\p{L}{3}/u', $texto)) {
                $texto = mb_strtolower($texto);
            }

            return mb_strtoupper(mb_substr($texto, 0, 1)).mb_substr($texto, 1);
        }

        // PDF de comunidades: "TikaPata012009" → "Tika Pata (01-2009)".
        if (preg_match('/^(\p{L}+?)(\d{2})((?:19|20)\d{2})$/u', $base, $m)) {
            return trim(preg_replace('/(?<=\p{Ll})(?=\p{Lu})/u', ' ', $m[1]))." ({$m[2]}-{$m[3]})";
        }

        return $base;
    }
}
