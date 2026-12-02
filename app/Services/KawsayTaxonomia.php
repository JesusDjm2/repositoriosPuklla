<?php

namespace App\Services;

/**
 * Los 8 tipos de contenido que puede tener cada tema del repositorio educativo
 * Kawsay. Quedan fijos en código (no vienen de base de datos) porque son la
 * jerarquía de pantallas del proyecto (con sus mimes/límite de subida
 * asociados), no datos que el admin edite. Las Áreas (App\Models\KawsayArea) y
 * los Temas (App\Models\KawsayTema) de cada una SÍ viven en base de datos,
 * administrables desde Kawsay-Áreas y Kawsay-Temas.
 */
class KawsayTaxonomia
{
    /** @return array<string, array{label:string, nombre_corto:string, icono:string, imagen:?string, color:string, mimes:array<int,string>, maxKb:int}> */
    public static function tiposContenido(): array
    {
        $base = [
            'ficha' => ['label' => 'Fichas', 'nombre_corto' => 'Fichas', 'icono' => 'fa-clipboard-list', 'color' => '#c2410c', 'mimes' => ['pdf'], 'maxKb' => 102400],
            'teoria' => ['label' => 'Teoría', 'nombre_corto' => 'Teoría', 'icono' => 'fa-book-open', 'color' => '#6d28d9', 'mimes' => ['pdf'], 'maxKb' => 102400],
            'video' => ['label' => 'Videos', 'nombre_corto' => 'Videos', 'icono' => 'fa-play-circle', 'color' => '#dc2626', 'mimes' => ['mp4', 'webm', 'mov', 'm4v'], 'maxKb' => 307200],
            'presentacion' => ['label' => 'Presentaciones (PPT)', 'nombre_corto' => 'Presentaciones', 'icono' => 'fa-desktop', 'color' => '#b45309', 'mimes' => ['ppt', 'pptx'], 'maxKb' => 102400],
            'bibliografia' => ['label' => 'Bibliografía', 'nombre_corto' => 'Bibliografía', 'icono' => 'fa-book', 'color' => '#0f766e', 'mimes' => ['pdf', 'doc', 'docx'], 'maxKb' => 102400],
            'galeria' => ['label' => 'Galería fotográfica', 'nombre_corto' => 'Galería', 'icono' => 'fa-camera', 'color' => '#db2777', 'mimes' => ['jpg', 'jpeg', 'png', 'webp'], 'maxKb' => 10240],
            // Cuentos, testimonios, cantos: pesa ~10 veces menos que un video y se escucha
            // mientras se hace otra cosa. Se reproduce con el mismo reproductor de Radio.
            'audio' => ['label' => 'Audios y testimonios', 'nombre_corto' => 'Audios', 'icono' => 'fa-headphones', 'color' => '#2563eb', 'mimes' => ['mp3', 'm4a', 'ogg', 'wav'], 'maxKb' => 51200],
            'experiencia' => ['label' => 'Experiencias', 'nombre_corto' => 'Experiencias', 'icono' => 'fa-comments', 'color' => '#15803d', 'mimes' => ['pdf', 'jpg', 'jpeg', 'png', 'webp'], 'maxKb' => 51200],
            'mapa' => ['label' => 'Mapas', 'nombre_corto' => 'Mapas', 'icono' => 'fa-map-marker-alt', 'color' => '#0e7490', 'mimes' => ['jpg', 'jpeg', 'png', 'webp', 'pdf'], 'maxKb' => 20480],
        ];

        $formatosDb = \App\Models\KawsayFormato::lista();
        if ($formatosDb->isEmpty()) {
            foreach ($base as $slug => &$info) {
                $ruta = "img/kawsay/formatos/{$slug}.png";
                $info['imagen'] = is_file(public_path($ruta)) ? asset($ruta) : null;
            }
            unset($info);

            return $base;
        }

        $resultado = [];
        foreach ($formatosDb as $f) {
            $def = $base[$f->slug] ?? [
                'mimes' => ['pdf', 'jpg', 'jpeg', 'png', 'webp', 'doc', 'docx'],
                'maxKb' => 102400,
            ];
            $resultado[$f->slug] = [
                'label' => $f->nombre,
                'nombre_corto' => $f->nombre_corto ?: $f->nombre,
                'icono' => $f->icono_fa ?: ($def['icono'] ?? 'fa-file'),
                'imagen' => $f->imagenUrl(),
                'color' => $f->color ?: ($def['color'] ?? '#6e7d1e'),
                'mimes' => $def['mimes'],
                'maxKb' => $def['maxKb'],
            ];
        }

        return $resultado;
    }

    public static function tipoContenido(string $tipoSlug): ?array
    {
        return self::tiposContenido()[$tipoSlug] ?? null;
    }

    /**
     * El panel de administración carga Font Awesome 4, donde algunos íconos de
     * tiposContenido() (nombres de FA 5/6, que sí usa el sitio público) no
     * existen y se ven como un cuadro vacío. Equivalente visible en FA 4.
     */
    public static function iconoAdmin(string $icono): string
    {
        return [
            'fa-clipboard-list' => 'fa-list-alt',
            'fa-book-open' => 'fa-book',
            'fa-map-marker-alt' => 'fa-map-marker',
            // Íconos de las áreas (elegidos para el sitio público, FA 6)
            'fa-mountain' => 'fa-tree',
            'fa-drum' => 'fa-music',
            'fa-seedling' => 'fa-leaf',
            'fa-hands-helping' => 'fa-handshake-o',
        ][$icono] ?? $icono;
    }

    /** Texto para el panel: "Acepta: PDF, DOC · hasta 100 MB" (lo que permite cada tipo). */
    public static function aceptaTexto(string $tipoSlug): string
    {
        $tipo = self::tipoContenido($tipoSlug);
        if (! $tipo) {
            return '';
        }
        $extensiones = collect($tipo['mimes'])
            ->map(fn ($e) => $e === 'jpeg' ? null : strtoupper($e))
            ->filter()->implode(', ');

        return 'Acepta: ' . $extensiones . ' · hasta ' . round($tipo['maxKb'] / 1024) . ' MB por archivo';
    }

    /** Formato de archivo (pdf/imagen/audio/video/doc, el que usa GoogleDriveService) según la extensión. */
    public static function formatoPorExtension(string $extension): ?string
    {
        $extension = strtolower($extension);

        $mapa = [
            'pdf' => 'pdf',
            'doc' => 'doc', 'docx' => 'doc', 'ppt' => 'doc', 'pptx' => 'doc',
            'jpg' => 'imagen', 'jpeg' => 'imagen', 'png' => 'imagen', 'webp' => 'imagen', 'gif' => 'imagen',
            'mp3' => 'audio', 'wav' => 'audio', 'ogg' => 'audio', 'm4a' => 'audio',
            'mp4' => 'video', 'webm' => 'video', 'mov' => 'video', 'm4v' => 'video',
        ];

        return $mapa[$extension] ?? null;
    }
}
