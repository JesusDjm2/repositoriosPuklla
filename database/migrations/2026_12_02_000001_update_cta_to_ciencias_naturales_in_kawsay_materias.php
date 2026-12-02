<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        DB::table('kawsay_materias')
            ->where('slug', 'cta')
            ->update([
                'nombre' => 'Ciencias Naturales',
                'etiqueta' => 'Ciencias Naturales',
                'updated_at' => now(),
            ]);
    }

    public function down(): void
    {
        DB::table('kawsay_materias')
            ->where('slug', 'cta')
            ->update([
                'nombre' => 'Ciencia, Tecnología y Ambiente',
                'etiqueta' => 'CTA',
                'updated_at' => now(),
            ]);
    }
};
