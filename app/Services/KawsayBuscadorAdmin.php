<?php

namespace App\Services;

use App\Models\KawsayAporte;
use App\Models\KawsayArchivo;
use App\Models\KawsayArea;
use App\Models\KawsayLibro;
use App\Models\KawsayTema;
use App\Models\KawsayVideo;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Str;

/**
 * Buscador del panel de Kawsay: encuentra cualquier registro (área, tema, archivo,
 * libro, video o aporte) desde la barra superior de todas las vistas de Kawsay.
 * Devuelve filas ya listas para mostrar (título, detalle, enlace), así la página
 * de resultados y las sugerencias en vivo usan exactamente lo mismo.
 */
class KawsayBuscadorAdmin
{
    /**
     * @return array<string, array{label:string, icono:string, total:int, items:array<int, array{titulo:string, detalle:string, url:string}>}>
     */
    public function buscar(string $q, int $porGrupo): array
    {
        $palabras = $this->palabras($q);
        if ($palabras === []) {
            return [];
        }

        $tipos = KawsayTaxonomia::tiposContenido();
        $grupos = [];

        $grupos['temas'] = $this->grupo('Temas', 'fa-book',
            KawsayTema::query()->with('area:id,nombre')->withCount('archivos'),
            $palabras, ['titulo', 'descripcion'], $porGrupo,
            fn (KawsayTema $t) => [
                'titulo' => $t->titulo,
                'detalle' => ($t->area->nombre ?? 'Sin área').' · '.$t->archivos_count.' '.($t->archivos_count === 1 ? 'archivo' : 'archivos'),
                'url' => route('kawsaytemas.edit', $t),
            ]);

        $grupos['archivos'] = $this->grupo('Archivos', 'fa-file-text',
            KawsayArchivo::query()->with('tema:id,titulo,kawsay_area_id'),
            $palabras, ['titulo', 'nombre_original', 'descripcion'], $porGrupo,
            fn (KawsayArchivo $a) => [
                'titulo' => $a->titulo ?: ($a->nombre_original ?: 'Archivo sin nombre'),
                'detalle' => ($tipos[$a->tipo_contenido]['label'] ?? ucfirst((string) $a->tipo_contenido)).' · '.($a->tema->titulo ?? 'Sin tema'),
                // Se gestiona dentro de su tema (allí se edita, se cambia la portada o se borra)
                'url' => $a->tema ? route('kawsaytemas.edit', $a->tema).'#contenido' : route('adminKawsay'),
            ]);

        $grupos['areas'] = $this->grupo('Áreas', 'fa-th-large',
            KawsayArea::query()->withCount('temas'),
            $palabras, ['nombre', 'descripcion'], $porGrupo,
            fn (KawsayArea $a) => [
                'titulo' => $a->nombre,
                'detalle' => $a->temas_count.' '.($a->temas_count === 1 ? 'tema' : 'temas'),
                'url' => route('adminKawsay').'#area-'.$a->id,
            ]);

        $grupos['libros'] = $this->grupo('Libros', 'fa-book',
            KawsayLibro::query(),
            $palabras, ['nombre', 'autor', 'identificador'], $porGrupo,
            fn (KawsayLibro $l) => [
                'titulo' => $l->nombre,
                'detalle' => $l->autor ?: 'Libro del catálogo',
                'url' => route('kawsaylibros.edit', $l),
            ]);

        $grupos['videos'] = $this->grupo('Videos del catálogo', 'fa-video-camera',
            KawsayVideo::query(),
            $palabras, ['nombre', 'descripcion'], $porGrupo,
            fn (KawsayVideo $v) => [
                'titulo' => $v->nombre,
                'detalle' => Str::limit(strip_tags((string) $v->descripcion), 70) ?: 'Video del catálogo',
                'url' => route('kawsayvideos.edit', $v),
            ]);

        if (KawsayAporte::disponible()) {
            $grupos['aportes'] = $this->grupo('Aportes', 'fa-users',
                KawsayAporte::query()->with('tema:id,titulo'),
                $palabras, ['titulo', 'nombre', 'institucion', 'ubicacion', 'detalle'], $porGrupo,
                fn (KawsayAporte $a) => [
                    'titulo' => $a->titulo ?: 'Aporte de '.$a->nombre,
                    'detalle' => $a->nombre.' · '.($a->tema->titulo ?? 'Sin tema'),
                    'url' => route('kawsayaportes.edit', $a),
                ]);
        }

        // Solo los grupos con resultados, en el orden de arriba.
        return array_filter($grupos, fn ($g) => $g['total'] > 0);
    }

    /** Palabras de 2+ letras (máx. 6): cada una debe aparecer en algún campo (AND). */
    private function palabras(string $q): array
    {
        $q = trim(preg_replace('/\s+/u', ' ', mb_substr($q, 0, 120)));

        return array_slice(array_values(array_filter(
            explode(' ', $q),
            fn ($p) => mb_strlen($p) >= 2
        )), 0, 6);
    }

    private function grupo(string $label, string $icono, Builder $query, array $palabras, array $campos, int $limite, callable $fila): array
    {
        foreach ($palabras as $p) {
            $like = '%'.addcslashes($p, '%_\\').'%';
            // La collation utf8mb4_unicode_ci ya ignora tildes y mayúsculas.
            $query->where(function (Builder $sub) use ($campos, $like) {
                foreach ($campos as $c) {
                    $sub->orWhere($c, 'like', $like);
                }
            });
        }

        $total = (clone $query)->count();
        $items = $total ? $query->latest('id')->limit($limite)->get()->map($fila)->all() : [];

        return ['label' => $label, 'icono' => $icono, 'total' => $total, 'items' => $items];
    }
}
