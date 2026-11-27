<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Fichas de Kawsay:
 * - materia: área curricular donde se aplica (Matemática, CTA, Sociales, Comunicación…),
 *   ver KawsayTaxonomia::materias(). Sirve para filtrar las fichas de un tema.
 * - descargas: contador de descargas (una por persona y sesión), junto a "vistas".
 * En producción: database/migracion_produccion_kawsay_20261117.sql
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('kawsay_archivos', function (Blueprint $table) {
            if (! Schema::hasColumn('kawsay_archivos', 'materia')) {
                $table->string('materia', 30)->nullable()->after('nivel');
            }
            if (! Schema::hasColumn('kawsay_archivos', 'descargas')) {
                $table->unsignedInteger('descargas')->default(0)->after('vistas');
            }
        });
    }

    public function down(): void
    {
        Schema::table('kawsay_archivos', function (Blueprint $table) {
            $table->dropColumn(['materia', 'descargas']);
        });
    }
};
