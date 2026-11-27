<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Aportes de la comunidad en Kawsay (como las aportaciones de Radio/Sisipedia):
 * un visitante elige su rol, cuenta su experiencia y adjunta varios archivos, que
 * se suben en segundo plano a las carpetas de Kawsay en Google Drive
 * (ver SubirArchivoKawsayAporteJob). Se gestionan en el panel (Kawsay-Aportes).
 * En producción: database/migracion_produccion_kawsay_aportes_20261117.sql
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('kawsay_aportes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kawsay_tema_id')->nullable()->constrained('kawsay_temas')->nullOnDelete();
            // Formato donde se compartió: ficha, teoria, presentacion, bibliografia o experiencia.
            $table->string('tipo_contenido', 30)->nullable();
            $table->string('rol_nombre', 40);
            $table->string('nombre', 255);
            $table->string('titulo', 255)->nullable();
            $table->string('institucion', 255)->nullable();
            $table->string('ubicacion', 255)->nullable();
            $table->text('detalle')->nullable();
            $table->boolean('is_approved')->default(true);
            $table->timestamps();
            $table->index(['kawsay_tema_id', 'tipo_contenido', 'is_approved']);
        });

        Schema::create('kawsay_aporte_archivos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kawsay_aporte_id')->constrained('kawsay_aportes')->cascadeOnDelete();
            $table->string('tipo', 20); // imagen | pdf | doc | audio | video
            $table->string('drive_id')->nullable();
            $table->string('ruta_local')->nullable();
            $table->timestamp('fallo_en')->nullable();
            $table->string('nombre_original')->nullable();
            $table->decimal('peso_mb', 8, 2)->nullable();
            $table->unsignedInteger('descargas')->default(0);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('kawsay_aporte_archivos');
        Schema::dropIfExists('kawsay_aportes');
    }
};
