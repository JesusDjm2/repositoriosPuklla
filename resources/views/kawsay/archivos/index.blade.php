@extends('layouts.app')
@section('titulo', '- Archivos Kawsay')

@section('contenido')
    @php
        use App\Services\KawsayTaxonomia;
        $tipoActual = request('tipo_contenido');
        $totalSinTipo = $conteosPorTipo->sum();
        $hayFiltros = request('area') || request('q') || $tipoActual;
        // Conserva los otros filtros al cambiar de formato
        $urlTipo = fn ($tipo) => route('kawsayarchivos.index', array_filter([
            'area' => request('area'),
            'q' => request('q'),
            'tipo_contenido' => $tipo,
        ]));
    @endphp

    <x-hero-banner titulo="Archivos Kawsay" subtitulo="Todo el material subido a los temas: fichas, teoría, videos, audios, fotos y más."
        icono="fa-folder-open" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-file" :valor="$archivos->total()" :etiqueta="$hayFiltros ? 'Con estos filtros' : 'Archivos subidos'" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsaytemas.index') }}" class="btn btn-sm btn-light">
                <i class="fa fa-upload"></i> Subir desde un tema
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="adm-callout adm-tone--info">
        <span class="adm-callout__icon"><i class="fa fa-lightbulb-o"></i></span>
        <div class="adm-callout__body">
            <span class="adm-callout__title">¿Quieres subir material nuevo?</span>
            Entra a <strong>Temas</strong>, abre el tema y súbelo ahí: queda guardado en ese tema sin volver a elegirlo.
        </div>
    </div>

    <section class="adm-panel">
        {{-- Filtros: área + búsqueda (servidor) --}}
        <form method="GET" class="adm-panel__bar">
            @if ($tipoActual)
                <input type="hidden" name="tipo_contenido" value="{{ $tipoActual }}">
            @endif
            <label class="sr-only" for="filtro-area">Área</label>
            <select id="filtro-area" name="area" class="form-control form-control-sm" onchange="this.form.submit()">
                <option value="">Todas las áreas</option>
                @foreach ($areas as $area)
                    <option value="{{ $area->id }}" {{ (int) request('area') === $area->id ? 'selected' : '' }}>{{ $area->nombre }}</option>
                @endforeach
            </select>
            <label class="adm-search adm-panel__grow mb-0">
                <i class="fa fa-search" aria-hidden="true"></i>
                <span class="sr-only">Buscar por título o tema</span>
                <input type="search" name="q" value="{{ request('q') }}" class="form-control form-control-sm" placeholder="Buscar por título o tema…">
            </label>
            <button type="submit" class="btn btn-sm btn-primary">Buscar</button>
            @if ($hayFiltros)
                <a href="{{ route('kawsayarchivos.index') }}" class="btn btn-sm btn-outline-secondary"><i class="fa fa-times"></i> Limpiar</a>
            @endif
        </form>

        {{-- Formatos: cada chip filtra y muestra cuántos hay, con su color --}}
        <div class="adm-panel__bar">
            <nav class="kw-fmt-chips" aria-label="Filtrar por formato">
                <a href="{{ $urlTipo(null) }}" class="kw-fmt-chip {{ $tipoActual ? '' : 'is-active' }}" style="--tone: var(--kw-accent)">
                    <span class="kw-fmt-chip__icon"><i class="fa fa-th-large"></i></span> Todos
                    <span class="kw-fmt-chip__count">{{ $totalSinTipo }}</span>
                </a>
                @foreach ($tiposContenido as $slug => $tipo)
                    @php $n = (int) ($conteosPorTipo[$slug] ?? 0); @endphp
                    <a href="{{ $urlTipo($slug) }}" data-tipo="{{ $slug }}"
                        class="kw-fmt-chip {{ $tipoActual === $slug ? 'is-active' : '' }} {{ $n === 0 ? 'is-empty' : '' }}">
                        <span class="kw-fmt-chip__icon"><i class="fa {{ KawsayTaxonomia::iconoAdmin($tipo['icono']) }}"></i></span>
                        {{ $tipo['label'] }}
                        <span class="kw-fmt-chip__count">{{ $n }}</span>
                    </a>
                @endforeach
            </nav>
        </div>

        <div class="adm-rows">
            @forelse ($archivos as $archivo)
                @php
                    $tipoInfo = $tiposContenido[$archivo->tipo_contenido] ?? null;
                    $tema = $archivo->tema;
                @endphp
                <article class="adm-row">
                    <div class="adm-row__media adm-row__icon" data-tipo="{{ $archivo->tipo_contenido }}" title="{{ $tipoInfo['label'] ?? $archivo->tipo_contenido }}">
                        <i class="fa {{ KawsayTaxonomia::iconoAdmin($tipoInfo['icono'] ?? 'fa-file') }}" aria-hidden="true"></i>
                    </div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">{{ $archivo->titulo }}</h3>
                        <div class="adm-row__sub">
                            @if ($tema)
                                <ol class="adm-crumbs">
                                    <li><a href="{{ route('kawsayarchivos.index', ['area' => $tema->kawsay_area_id]) }}">{{ $tema->area->nombre ?? '—' }}</a></li>
                                    <li><a href="{{ route('kawsaytemas.edit', $tema) }}">{{ $tema->titulo }}</a></li>
                                </ol>
                            @endif
                        </div>
                    </div>

                    <div class="adm-row__stats">
                        <span class="adm-chip" data-tipo="{{ $archivo->tipo_contenido }}">{{ $tipoInfo['label'] ?? $archivo->tipo_contenido }}</span>
                        @if ($archivo->peso_mb)
                            <span class="adm-chip" title="Peso">{{ $archivo->peso_mb }} MB</span>
                        @endif
                        <span class="adm-chip" title="Subido el {{ $archivo->created_at->format('d/m/Y') }}"><i class="fa fa-calendar"></i> {{ $archivo->created_at->format('d/m/Y') }}</span>
                    </div>

                    <div class="adm-row__actions">
                        <button type="button" class="adm-iconbtn" title="Vista previa" aria-label="Vista previa de {{ $archivo->titulo }}"
                            onclick="abrirVistaPreviaLibro({{ \Illuminate\Support\Js::from($archivo->drive_id) }}, {{ \Illuminate\Support\Js::from($archivo->titulo) }}, 'Abrir en nueva ventana')">
                            <i class="fa fa-eye"></i>
                        </button>
                        <a href="{{ $archivo->getUrl() }}" target="_blank" rel="noopener" class="adm-iconbtn" title="Abrir en nueva ventana" aria-label="Abrir {{ $archivo->titulo }}">
                            <i class="fa fa-external-link"></i>
                        </a>
                        @if ($tema)
                            <a href="{{ route('kawsaytemas.edit', $tema) }}" class="adm-iconbtn" title="Editar desde el tema" aria-label="Editar {{ $archivo->titulo }} desde su tema">
                                <i class="fa fa-pencil"></i>
                            </a>
                        @endif
                        <form action="{{ route('kawsayarchivos.destroy', $archivo) }}" method="POST"
                            data-confirm-delete="¿Eliminar &quot;{{ $archivo->titulo }}&quot;?"
                            data-confirm-delete-text="Esta acción no se puede deshacer.">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $archivo->titulo }}">
                                <i class="fa fa-trash"></i>
                            </button>
                        </form>
                    </div>
                </article>
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-folder-open"></i>
                    <strong>{{ $hayFiltros ? 'No hay archivos con estos filtros.' : 'Todavía no hay archivos subidos.' }}</strong>
                    @if ($hayFiltros)
                        <a href="{{ route('kawsayarchivos.index') }}">Ver todos los archivos</a>
                    @endif
                </div>
            @endforelse
        </div>
    </section>

    <div class="bv-crud-pagination">
        {{ $archivos->links() }}
    </div>

    @include('partials.libro-preview-modal')
@endsection
