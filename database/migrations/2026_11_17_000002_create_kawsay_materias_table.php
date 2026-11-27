<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Materias (áreas curriculares) de las fichas de Kawsay, administrables desde
 * Kawsay-Materias con nombre, etiqueta corta y color. Una ficha puede aplicarse
 * en varias materias (tabla kawsay_archivo_materia).
 * Reemplaza la columna kawsay_archivos.materia (una sola materia por ficha): lo
 * que tenía se pasa a la tabla nueva y la columna se elimina.
 * En producción: database/migracion_produccion_kawsay_20261117.sql
 */
return new class extends Migration
{
    private const INICIALES = [
        ['slug' => 'matematica', 'nombre' => 'Matemática', 'etiqueta' => 'Matemática', 'color' => '#2563eb'],
        ['slug' => 'cta', 'nombre' => 'Ciencia, Tecnología y Ambiente', 'etiqueta' => 'CTA', 'color' => '#16a34a'],
        ['slug' => 'sociales', 'nombre' => 'Ciencias Sociales', 'etiqueta' => 'Sociales', 'color' => '#ea580c'],
        ['slug' => 'comunicacion', 'nombre' => 'Comunicación', 'etiqueta' => 'Comunicación', 'color' => '#9333ea'],
    ];

    public function up(): void
    {
        Schema::create('kawsay_materias', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 80);
            $table->string('etiqueta', 30);
            $table->string('slug', 40)->unique();
            $table->string('color', 7)->default('#6e7d1e');
            $table->unsignedInteger('orden')->default(0);
            $table->timestamps();
        });

        Schema::create('kawsay_archivo_materia', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kawsay_archivo_id')->constrained('kawsay_archivos')->cascadeOnDelete();
            $table->foreignId('kawsay_materia_id')->constrained('kawsay_materias')->cascadeOnDelete();
            $table->unique(['kawsay_archivo_id', 'kawsay_materia_id'], 'kawsay_archivo_materia_unica');
        });

        foreach (self::INICIALES as $orden => $m) {
            DB::table('kawsay_materias')->insert($m + ['orden' => $orden, 'created_at' => now(), 'updated_at' => now()]);
        }

        if (Schema::hasColumn('kawsay_archivos', 'materia')) {
            DB::statement('INSERT INTO kawsay_archivo_materia (kawsay_archivo_id, kawsay_materia_id)
                SELECT a.id, m.id FROM kawsay_archivos a JOIN kawsay_materias m ON m.slug = a.materia');
            Schema::table('kawsay_archivos', fn (Blueprint $table) => $table->dropColumn('materia'));
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('kawsay_archivo_materia');
        Schema::dropIfExists('kawsay_materias');
    }
};
