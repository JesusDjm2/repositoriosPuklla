<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Formatos (iconos de materiales) de los temas de Kawsay: Fichas, Teoría,
 * Videos, Presentaciones, Bibliografía, Galería, Audios, Experiencias, Mapas.
 * Permite editar nombre, nombre corto, color, orden e ícono (imagen o FA).
 * En producción: database/migracion_produccion_kawsay_formatos_20261202.sql
 */
return new class extends Migration
{
    private const INICIALES = [
        ['slug' => 'ficha', 'nombre' => 'Fichas', 'nombre_corto' => 'Fichas', 'icono_fa' => 'fa-clipboard-list', 'imagen' => 'img/kawsay/formatos/ficha.png', 'color' => '#c2410c'],
        ['slug' => 'teoria', 'nombre' => 'Teoría', 'nombre_corto' => 'Teoría', 'icono_fa' => 'fa-book-open', 'imagen' => 'img/kawsay/formatos/teoria.png', 'color' => '#6d28d9'],
        ['slug' => 'video', 'nombre' => 'Videos', 'nombre_corto' => 'Videos', 'icono_fa' => 'fa-play-circle', 'imagen' => 'img/kawsay/formatos/video.png', 'color' => '#dc2626'],
        ['slug' => 'presentacion', 'nombre' => 'Presentaciones (PPT)', 'nombre_corto' => 'Presentaciones', 'icono_fa' => 'fa-desktop', 'imagen' => 'img/kawsay/formatos/presentacion.png', 'color' => '#b45309'],
        ['slug' => 'bibliografia', 'nombre' => 'Bibliografía', 'nombre_corto' => 'Bibliografía', 'icono_fa' => 'fa-book', 'imagen' => 'img/kawsay/formatos/bibliografia.png', 'color' => '#0f766e'],
        ['slug' => 'galeria', 'nombre' => 'Galería fotográfica', 'nombre_corto' => 'Galería', 'icono_fa' => 'fa-camera', 'imagen' => 'img/kawsay/formatos/galeria.png', 'color' => '#db2777'],
        ['slug' => 'audio', 'nombre' => 'Audios y testimonios', 'nombre_corto' => 'Audios', 'icono_fa' => 'fa-headphones', 'imagen' => 'img/kawsay/formatos/audio.png', 'color' => '#2563eb'],
        ['slug' => 'experiencia', 'nombre' => 'Experiencias', 'nombre_corto' => 'Experiencias', 'icono_fa' => 'fa-comments', 'imagen' => 'img/kawsay/formatos/experiencia.png', 'color' => '#15803d'],
        ['slug' => 'mapa', 'nombre' => 'Mapas', 'nombre_corto' => 'Mapas', 'icono_fa' => 'fa-map-marker-alt', 'imagen' => 'img/kawsay/formatos/mapa.png', 'color' => '#0e7490'],
    ];

    public function up(): void
    {
        Schema::create('kawsay_formatos', function (Blueprint $table) {
            $table->id();
            $table->string('slug', 40)->unique();
            $table->string('nombre', 80);
            $table->string('nombre_corto', 40);
            $table->string('icono_fa', 60)->default('fa-file');
            $table->string('imagen', 255)->nullable();
            $table->string('color', 7)->default('#6e7d1e');
            $table->unsignedInteger('orden')->default(0);
            $table->timestamps();
        });

        foreach (self::INICIALES as $orden => $f) {
            DB::table('kawsay_formatos')->insert($f + [
                'orden' => $orden,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('kawsay_formatos');
    }
};
