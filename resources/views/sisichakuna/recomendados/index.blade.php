@extends('layouts.app')
@section('titulo', '- Audios recomendados')

{{--
    Audios recomendados por el Proyecto (RecomendadosController): los que se muestran
    en la portada de Radio, en este orden. Sin ninguno, la portada muestra los recientes.
    Estilos: resources/sass/admin/modules/_sisipedia.scss (.rec-*)
--}}
@section('contenido')
    <x-hero-banner titulo="Audios recomendados" subtitulo="Los audios que el Proyecto destaca en la portada de Radio"
        icono="fa-star" color="radio" :compacto="true">
        <x-slot:actions>
            <a href="{{ route('index') }}" target="_blank" rel="noopener" class="btn btn-sm btn-light">
                <i class="fa fa-external-link"></i> Ver la portada
            </a>
        </x-slot:actions>
    </x-hero-banner>

    @include('sisichakuna.partials.sisipedia-admin-nav', ['active' => 'recomendados'])

    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    @if ($errors->any())
        <div class="alert alert-danger">{{ $errors->first() }}</div>
    @endif

    @if (! $disponible)
        <div class="adm-callout adm-tone--warning" role="status">
            <i class="fa fa-database adm-callout__icon" aria-hidden="true"></i>
            <div class="adm-callout__body">
                <strong>Falta un paso en la base de datos.</strong>
                <p class="mb-0">Ejecuta <code>database/migracion_produccion_recomendados_20261215.sql</code> en phpMyAdmin.
                    Mientras tanto la portada muestra los audios más recientes.</p>
            </div>
        </div>
    @else
        <div class="rec-grid">
            {{-- ── Lista actual ── --}}
            <section class="adm-panel" aria-labelledby="rec-actuales">
                <div class="adm-panel__head">
                    <span class="adm-panel__eyebrow">En la portada · {{ $recomendados->count() }} de {{ $maximo }}</span>
                    <h2 class="adm-panel__title" id="rec-actuales">Recomendados por el Proyecto</h2>
                    <p class="adm-panel__sub">Se muestran en este orden. Si quitas todos, la portada vuelve a mostrar los más recientes.</p>
                </div>

                @if ($recomendados->isEmpty())
                    <div class="adm-empty rec-vacio">
                        <i class="fa fa-star-o" aria-hidden="true"></i>
                        <p class="mb-0">Todavía no hay audios recomendados. Busca uno a la derecha o elige entre los más escuchados.</p>
                    </div>
                @else
                    <ol class="rec-lista">
                        @foreach ($recomendados as $audio)
                            <li class="rec-item">
                                <span class="rec-item__pos">{{ $loop->iteration }}</span>
                                <div class="rec-item__texto">
                                    <a href="{{ route('sisipedia.categories.show', $audio->category) }}" target="_blank" rel="noopener" class="rec-item__nombre">{{ $audio->nombre_legible }}</a>
                                    <small>{{ $audio->category?->display_name }}@if ($audio->category?->parent) · {{ $audio->category->parent->display_name }}@endif</small>
                                </div>
                                <div class="rec-item__acciones">
                                    <form method="POST" action="{{ route('sisipedia.recomendados.mover', $audio) }}">
                                        @csrf
                                        <input type="hidden" name="direccion" value="arriba">
                                        <button type="submit" class="btn btn-sm btn-outline-secondary" @disabled($loop->first) aria-label="Subir «{{ $audio->nombre_legible }}»" title="Subir">
                                            <i class="fa fa-arrow-up" aria-hidden="true"></i>
                                        </button>
                                    </form>
                                    <form method="POST" action="{{ route('sisipedia.recomendados.mover', $audio) }}">
                                        @csrf
                                        <input type="hidden" name="direccion" value="abajo">
                                        <button type="submit" class="btn btn-sm btn-outline-secondary" @disabled($loop->last) aria-label="Bajar «{{ $audio->nombre_legible }}»" title="Bajar">
                                            <i class="fa fa-arrow-down" aria-hidden="true"></i>
                                        </button>
                                    </form>
                                    <form method="POST" action="{{ route('sisipedia.recomendados.destroy', $audio) }}">
                                        @csrf @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-outline-danger" aria-label="Quitar «{{ $audio->nombre_legible }}» de recomendados" title="Quitar">
                                            <i class="fa fa-times" aria-hidden="true"></i>
                                        </button>
                                    </form>
                                </div>
                            </li>
                        @endforeach
                    </ol>
                @endif
            </section>

            {{-- ── Agregar ── --}}
            <section class="adm-panel" aria-labelledby="rec-agregar">
                <div class="adm-panel__head">
                    <span class="adm-panel__eyebrow">Agregar</span>
                    <h2 class="adm-panel__title" id="rec-agregar">Buscar un audio</h2>
                </div>
                <form method="GET" action="{{ route('sisipedia.recomendados.index') }}" class="adm-panel__bar" role="search">
                    <label class="adm-search adm-panel__grow mb-0">
                        <i class="fa fa-search" aria-hidden="true"></i>
                        <span class="sr-only">Buscar por nombre del audio o del tema</span>
                        <input type="search" name="q" value="{{ $q }}" class="form-control" placeholder="Nombre del audio o del tema…" minlength="2" autocomplete="off">
                    </label>
                    <button type="submit" class="btn btn-sm btn-primary">Buscar</button>
                </form>

                @php
                    $lleno = $recomendados->count() >= $maximo;
                    $lista = mb_strlen($q) >= 2 ? $resultados : $masEscuchados;
                @endphp

                @if (mb_strlen($q) < 2)
                    <p class="rec-subtitulo"><i class="fa fa-headphones" aria-hidden="true"></i> Los más escuchados (últimos 90 días)</p>
                @endif

                @if ($lista->isEmpty())
                    <div class="adm-empty rec-vacio">
                        <i class="fa fa-search" aria-hidden="true"></i>
                        <p class="mb-0">
                            @if (mb_strlen($q) >= 2)
                                Ningún audio coincide con «{{ $q }}». Prueba con otra palabra del nombre o del tema.
                            @else
                                Aún no hay escuchas suficientes. Usa el buscador.
                            @endif
                        </p>
                    </div>
                @else
                    <ul class="rec-lista rec-lista--resultados">
                        @foreach ($lista as $audio)
                            <li class="rec-item">
                                <div class="rec-item__texto">
                                    <span class="rec-item__nombre">{{ $audio->nombre_legible }}</span>
                                    <small>{{ $audio->category?->display_name }}@isset($audio->escuchas_90) · {{ number_format($audio->escuchas_90) }} {{ $audio->escuchas_90 === 1 ? 'escucha' : 'escuchas' }}@endisset</small>
                                </div>
                                <form method="POST" action="{{ route('sisipedia.recomendados.store') }}" class="rec-item__acciones">
                                    @csrf
                                    <input type="hidden" name="archivo" value="{{ $audio->id }}">
                                    <button type="submit" class="btn btn-sm btn-outline-primary" @disabled($lleno)
                                        title="{{ $lleno ? 'Ya hay ' . $maximo . ' recomendados' : 'Agregar a recomendados' }}">
                                        <i class="fa fa-star" aria-hidden="true"></i> Recomendar
                                    </button>
                                </form>
                            </li>
                        @endforeach
                    </ul>
                @endif
            </section>
        </div>
    @endif
@endsection
