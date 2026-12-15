<?php

namespace App\Http\Controllers\sisipedia;

use App\Http\Controllers\Controller;
use App\Models\sisipedia\CategoryFile;
use App\Services\Contador;
use App\Services\EstadisticasUso;
use Illuminate\Http\Request;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * "Audios recomendados por el Proyecto": el equipo elige qué audios del árbol se
 * muestran en la portada de Radio y en qué orden (columna category_files.recomendado_orden:
 * NULL = no recomendado). Si no hay ninguno, la portada muestra los más recientes.
 */
class RecomendadosController extends Controller
{
    public const MAXIMO = 10;

    public function index(Request $request)
    {
        $disponible = Contador::columnaExiste('category_files', 'recomendado_orden');
        $q = trim((string) $request->query('q', ''));

        $vista = ['disponible' => $disponible, 'q' => $q, 'maximo' => self::MAXIMO,
            'recomendados' => collect(), 'resultados' => collect(), 'masEscuchados' => collect()];

        if (! $disponible) {
            return view('sisichakuna.recomendados.index', $vista);
        }

        $vista['recomendados'] = $this->audios()->whereNotNull('recomendado_orden')->orderBy('recomendado_orden')->get();

        if (mb_strlen($q) >= 2) {
            $like = '%'.addcslashes($q, '%_\\').'%';
            $vista['resultados'] = $this->audios()
                ->whereNull('recomendado_orden')
                ->where(fn ($w) => $w->where('nombre_original', 'like', $like)
                    ->orWhereHas('category', fn ($c) => $c->where('name', 'like', $like)))
                ->orderBy('nombre_original')
                ->take(25)
                ->get();
        } else {
            $vista['masEscuchados'] = $this->masEscuchados();
        }

        return view('sisichakuna.recomendados.index', $vista);
    }

    public function store(Request $request)
    {
        $request->validate(['archivo' => 'required|integer']);
        $archivo = CategoryFile::where('tipo', 'audio')->findOrFail($request->integer('archivo'));

        if ($archivo->recomendado_orden !== null) {
            return back()->with('success', 'Ese audio ya está en los recomendados.');
        }
        if (CategoryFile::whereNotNull('recomendado_orden')->count() >= self::MAXIMO) {
            return back()->withErrors(['archivo' => 'Ya hay '.self::MAXIMO.' audios recomendados. Quita uno para agregar otro.']);
        }

        $siguiente = (int) CategoryFile::max('recomendado_orden') + 1;
        DB::table('category_files')->where('id', $archivo->id)->update(['recomendado_orden' => $siguiente]);

        return back()->with('success', '«'.$archivo->nombre_legible.'» se agregó a los recomendados.');
    }

    public function destroy(CategoryFile $categoryFile)
    {
        DB::table('category_files')->where('id', $categoryFile->id)->update(['recomendado_orden' => null]);
        $this->renumerar();

        return back()->with('success', '«'.$categoryFile->nombre_legible.'» ya no está en los recomendados.');
    }

    /** Sube o baja un audio un lugar (intercambia con el vecino). */
    public function mover(Request $request, CategoryFile $categoryFile)
    {
        $lista = CategoryFile::whereNotNull('recomendado_orden')->orderBy('recomendado_orden')->pluck('id')->all();
        $i = array_search($categoryFile->id, $lista, true);
        $j = $request->input('direccion') === 'arriba' ? $i - 1 : $i + 1;

        if ($i !== false && isset($lista[$j])) {
            [$lista[$i], $lista[$j]] = [$lista[$j], $lista[$i]];
            $this->guardarOrden($lista);
        }

        return back();
    }

    /** Audios del árbol en temas visibles, con lo necesario para listarlos. */
    private function audios()
    {
        return CategoryFile::query()
            ->where('tipo', 'audio')
            ->whereHas('category', fn ($c) => $c->where('is_active', true))
            ->with('category:id,name,parent_id', 'category.parent:id,name');
    }

    /** Atajo para elegir: los más escuchados de los últimos 90 días que aún no están recomendados. */
    private function masEscuchados(): Collection
    {
        if (! app(EstadisticasUso::class)->disponible()) {
            return collect();
        }

        $sumas = app(EstadisticasUso::class)->sumasPorElemento('radio', ['category_files'], '90')['category_files'] ?? [];
        $escuchas = collect($sumas)->map(fn ($ev) => $ev['reproduccion'] ?? 0)->filter()->sortDesc()->take(30);
        if ($escuchas->isEmpty()) {
            return collect();
        }

        return $this->audios()->whereNull('recomendado_orden')->whereIn('id', $escuchas->keys())->get()
            ->each(fn ($f) => $f->escuchas_90 = $escuchas[$f->id])
            ->sortByDesc('escuchas_90')->take(8)->values();
    }

    private function renumerar(): void
    {
        $this->guardarOrden(CategoryFile::whereNotNull('recomendado_orden')->orderBy('recomendado_orden')->pluck('id')->all());
    }

    private function guardarOrden(array $ids): void
    {
        DB::transaction(function () use ($ids) {
            foreach (array_values($ids) as $pos => $id) {
                DB::table('category_files')->where('id', $id)->update(['recomendado_orden' => $pos + 1]);
            }
        });
    }
}
