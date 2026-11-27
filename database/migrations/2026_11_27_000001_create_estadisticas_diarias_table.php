<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Uso público por día (todos los proyectos): una fila por elemento, evento y día,
 * que se va sumando (no una fila por visita, así la tabla crece poco).
 * Sin IP ni datos personales: solo números. Lo alimenta App\Services\Contador.
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('estadisticas_diarias', function (Blueprint $table) {
            $table->id();
            $table->date('fecha');                       // día en hora de Lima
            $table->string('proyecto', 20);              // radio | kawsay | ...
            $table->string('evento', 15);                // visita | descarga | reproduccion | vista
            $table->string('tabla', 40);                 // tabla del elemento (categories, category_files...)
            $table->unsignedBigInteger('elemento_id');
            $table->unsignedInteger('total')->default(0);

            $table->unique(['fecha', 'tabla', 'elemento_id', 'evento'], 'estadisticas_diarias_unica');
            $table->index(['proyecto', 'fecha', 'evento'], 'estadisticas_diarias_proyecto_fecha');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('estadisticas_diarias');
    }
};
