@extends('layouts.app')
@section('titulo', '- Temas Kawsay')

@section('contenido')
    @php
        use App\Services\KawsayTaxonomia;
        $areaActual = request('area') ? $areas->firstWhere('id', (int) request('area')) : null;
        $totalTemas = $areas->sum('temas_count');
        $sinMaterial = $temas->where('archivos_count', 0)->count();
        $destacado = $temas->firstWhere('destacado', true);
    @endphp

    <x-hero-banner titulo="Temas Kawsay" subtitulo="Cada tema vive dentro de un área y reúne sus fichas, videos, audios y demás materiales."
        icono="fa-map-signs" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-map-signs" :valor="$totalTemas" etiqueta="Temas" />
            <x-hero-stat icono="fa-sitemap" :valor="$areas->count()" etiqueta="Áreas" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsaytemas.create', $areaActual ? ['area' => $areaActual->id] : []) }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nuevo tema
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <section class="adm-panel">
        {{-- Filtro por área (con cuántos temas tiene cada una) + buscador en vivo --}}
        <div class="adm-panel__bar">
            <nav class="adm-seg adm-seg--scroll" aria-label="Filtrar por área">
                <a href="{{ route('kawsaytemas.index') }}" class="adm-seg__item {{ $areaActual ? '' : 'is-active' }}">
                    Todas <span class="adm-seg__count">{{ $totalTemas }}</span>
                </a>
                @foreach ($areas as $area)
                    <a href="{{ route('kawsaytemas.index', ['area' => $area->id]) }}"
                        class="adm-seg__item {{ $areaActual?->id === $area->id ? 'is-active' : '' }}">
                        {{ $area->nombre }} <span class="adm-seg__count">{{ $area->temas_count }}</span>
                    </a>
                @endforeach
            </nav>
            <label class="adm-search adm-panel__grow mb-0">
                <i class="fa fa-search" aria-hidden="true"></i>
                <span class="sr-only">Buscar tema</span>
                <input type="search" class="form-control form-control-sm" placeholder="Buscar tema…" data-rows-search="lista-temas" autocomplete="off">
            </label>
        </div>

        @if ($destacado || $sinMaterial)
            <div class="adm-panel__bar">
                @if ($destacado)
                    <span class="adm-chip adm-chip--accent"><i class="fa fa-star"></i> Tema del mes: {{ $destacado->titulo }}</span>
                @endif
                @if ($sinMaterial)
                    <span class="adm-chip adm-chip--off"><i class="fa fa-exclamation-circle"></i> {{ $sinMaterial }} {{ $sinMaterial === 1 ? 'tema sin materiales' : 'temas sin materiales' }}</span>
                @endif
            </div>
        @endif

        <div class="adm-rows" id="lista-temas">
            @forelse ($temas->groupBy('kawsay_area_id') as $temasArea)
                @php $area = $temasArea->first()->area; @endphp
                <div class="adm-rows__group" style="--tone: {{ $area->color ?: 'var(--kw-accent)' }}">
                    <span class="adm-rows__dot" aria-hidden="true"></span>
                    {{ $area->nombre ?? 'Sin área' }}
                    <span class="adm-rows__count">{{ $temasArea->count() }} {{ $temasArea->count() === 1 ? 'tema' : 'temas' }}</span>
                </div>

                @foreach ($temasArea as $tema)
                    @php $formatos = $formatosPorTema[$tema->id] ?? collect(); @endphp
                    <article class="adm-row" data-buscar="{{ $tema->titulo }} {{ $area->nombre ?? '' }}">
                        <div class="adm-row__media">
                            @if ($tema->imagen)
                                <img src="{{ asset($tema->imagen) }}" alt="" loading="lazy">
                            @else
                                <i class="fa fa-picture-o" aria-hidden="true" title="Sin imagen"></i>
                            @endif
                        </div>

                        <div class="adm-row__main">
                            <h3 class="adm-row__title">
                                <a href="{{ route('kawsaytemas.edit', $tema) }}">{{ $tema->titulo }}</a>
                                @if ($tema->destacado)
                                    <span class="adm-chip adm-chip--accent"><i class="fa fa-star"></i> Tema del mes</span>
                                @endif
                            </h3>
                            <div class="adm-row__sub">
                                @if ($formatos->isEmpty())
                                    <span class="text-danger"><i class="fa fa-exclamation-circle text-danger"></i> Sin materiales todavía</span>
                                @else
                                    <span class="kw-fmt-dots" aria-label="Materiales por formato">
                                        @foreach ($tiposContenido as $slug => $tipo)
                                            @if ($formatos[$slug] ?? 0)
                                                <span class="kw-fmt-dot" data-tipo="{{ $slug }}" title="{{ $tipo['label'] }}">
                                                    <i class="fa {{ KawsayTaxonomia::iconoAdmin($tipo['icono']) }}" aria-hidden="true"></i>{{ $formatos[$slug] }}
                                                </span>
                                            @endif
                                        @endforeach
                                    </span>
                                @endif
                            </div>
                        </div>

                        <div class="adm-row__stats">
                            <span class="adm-chip" title="Archivos"><i class="fa fa-folder-open"></i> <span class="adm-chip__count">{{ $tema->archivos_count }}</span></span>
                            <a href="{{ route('kawsaycomentarios.index', ['kawsay_tema_id' => $tema->id]) }}" class="adm-chip" title="Ver comentarios de este tema">
                                <i class="fa fa-comments"></i> <span class="adm-chip__count">{{ $tema->comentarios_count }}</span>
                            </a>
                        </div>

                        <div class="adm-row__actions">
                            <a href="{{ route('kawsaytemas.edit', $tema) }}" class="adm-iconbtn" title="Editar y subir materiales" aria-label="Editar {{ $tema->titulo }}">
                                <i class="fa fa-pencil"></i>
                            </a>
                            @if ($area)
                                <a href="{{ route('kawsay.tema', [$area->slug, $tema->slug]) }}" target="_blank" rel="noopener" class="adm-iconbtn" title="Ver en el sitio" aria-label="Ver {{ $tema->titulo }} en el sitio">
                                    <i class="fa fa-external-link"></i>
                                </a>
                            @endif
                            {{-- Tema del mes: tarjeta grande en la portada de Kawsay (solo uno a la vez) --}}
                            <form action="{{ route('kawsaytemas.destacar', $tema) }}" method="POST">
                                @csrf
                                <button type="submit" class="adm-iconbtn {{ $tema->destacado ? 'is-on' : '' }}"
                                    title="{{ $tema->destacado ? 'Quitar de tema del mes' : 'Destacar como tema del mes' }}"
                                    aria-pressed="{{ $tema->destacado ? 'true' : 'false' }}">
                                    <i class="fa {{ $tema->destacado ? 'fa-star' : 'fa-star-o' }}"></i>
                                </button>
                            </form>
                            <form action="{{ route('kawsaytemas.destroy', $tema) }}" method="POST"
                                data-confirm-delete="¿Eliminar &quot;{{ $tema->titulo }}&quot;?"
                                data-confirm-delete-text="Se borrará también su galería. Esta acción no se puede deshacer.">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $tema->titulo }}">
                                    <i class="fa fa-trash"></i>
                                </button>
                            </form>
                        </div>
                    </article>
                @endforeach
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-map-signs"></i>
                    <strong>Todavía no hay temas{{ $areaActual ? ' en ' . $areaActual->nombre : '' }}.</strong>
                    Crea el primero con el botón «Nuevo tema».
                </div>
            @endforelse
            <p class="adm-rows__vacio" hidden>Ningún tema coincide con la búsqueda.</p>
        </div>
    </section>
@endsection
