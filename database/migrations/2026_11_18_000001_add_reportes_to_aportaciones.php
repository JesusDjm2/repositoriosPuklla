<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Reportes de visitantes sobre aportes de Sisipedia (botón "Reportar" en la página
 * de cada aporte). Los aportes se publican al instante; esto avisa al equipo.
 * En producción: database/migracion_produccion_sisipedia_reportes_20261118.sql
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('aportaciones', function (Blueprint $table) {
            if (! Schema::hasColumn('aportaciones', 'reportes')) {
                $table->unsignedInteger('reportes')->default(0)->after('is_approved');
            }
            if (! Schema::hasColumn('aportaciones', 'reportado_en')) {
                $table->timestamp('reportado_en')->nullable()->after('reportes');
            }
        });
    }

    public function down(): void
    {
        Schema::table('aportaciones', function (Blueprint $table) {
            $table->dropColumn(['reportes', 'reportado_en']);
        });
    }
};
