<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Audios recomendados por el Proyecto (portada de Radio). NULL = no recomendado;
 * un número = su posición en la lista (1, 2, 3…). Lo elige el equipo en
 * Sisipedia › Audios recomendados (sisipedia\RecomendadosController).
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('category_files', function (Blueprint $table) {
            $table->unsignedSmallInteger('recomendado_orden')->nullable()->after('orden');
            $table->index('recomendado_orden');
        });
    }

    public function down(): void
    {
        Schema::table('category_files', function (Blueprint $table) {
            $table->dropIndex(['recomendado_orden']);
            $table->dropColumn('recomendado_orden');
        });
    }
};
