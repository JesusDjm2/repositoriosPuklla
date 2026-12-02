@extends('layouts.app')
@section('titulo', '- Iconos de materiales Kawsay')

@section('contenido')
    <x-hero-banner titulo="Iconos de materiales" subtitulo="Personaliza el ícono, nombre corto, color y orden de cada tipo de material en los temas de Kawsay."
        icono="fa-th-large" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-th-large" :valor="$formatos->count()" etiqueta="Formatos" />
            <x-hero-stat icono="fa-file-text" :valor="$conteos->sum()" etiqueta="Materiales publicados" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsayformatos.create') }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nuevo formato
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="adm-callout adm-tone--info mb-3">
        <span class="adm-callout__icon"><i class="fa fa-lightbulb-o"></i></span>
        <div class="adm-callout__body">
            <span class="adm-callout__title">¿Dónde se ven?</span>
            En la fila <strong>Materiales de este tema</strong> dentro de cada tema público de Kawsay. Los 9 formatos base se pueden editar y reordenar (no eliminar).
        </div>
    </div>

    <section class="adm-panel">
        <div class="adm-rows" id="lista-formatos">
            @foreach ($formatos as $formato)
                @php
                    $imgUrl = $formato->imagenUrl();
                    $totalArchivos = (int) ($conteos[$formato->slug] ?? 0);
                @endphp
                <article class="adm-row">
                    <div class="adm-row__media d-flex align-items-center justify-content-center"
                        style="width: 52px; height: 52px; border-radius: 12px; border-top: 3px solid {{ $formato->color }}; background: #f8fafc; flex-shrink: 0;">
                        @if ($imgUrl)
                            <img src="{{ $imgUrl }}" alt="{{ $formato->nombre_corto }}" style="width: 36px; height: 36px; object-fit: contain;">
                        @else
                            <i class="fa {{ \App\Services\KawsayTaxonomia::iconoAdmin($formato->icono_fa) }}" style="font-size: 1.35rem; color: {{ $formato->color }};"></i>
                        @endif
                    </div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">
                            <a href="{{ route('kawsayformatos.edit', $formato) }}">{{ $formato->nombre }}</a>
                        </h3>
                        <div class="adm-row__sub">
                            <span>En tarjeta: <strong>{{ $formato->nombre_corto }}</strong></span>
                            <span>Orden: <strong>{{ $formato->orden }}</strong></span>
                            <span><code>{{ $formato->slug }}</code></span>
                            <span class="d-inline-flex align-items-center">
                                <span style="display:inline-block;width:10px;height:10px;border-radius:50%;background:{{ $formato->color }};margin-right:4px;"></span>
                                <code>{{ $formato->color }}</code>
                            </span>
                        </div>
                    </div>

                    <div class="adm-row__stats">
                        <span class="adm-chip {{ $totalArchivos ? 'adm-chip--accent' : '' }}">
                            <i class="fa fa-file-text"></i> {{ $totalArchivos }} {{ $totalArchivos === 1 ? 'archivo' : 'archivos' }}
                        </span>
                    </div>

                    <div class="adm-row__actions">
                        <a href="{{ route('kawsayformatos.edit', $formato) }}" class="adm-iconbtn" title="Editar" aria-label="Editar {{ $formato->nombre }}">
                            <i class="fa fa-pencil"></i>
                        </a>
                        @unless ($formato->esBase())
                            <form action="{{ route('kawsayformatos.destroy', $formato) }}" method="POST"
                                data-confirm-delete="¿Eliminar el formato &quot;{{ $formato->nombre }}&quot;?"
                                data-confirm-delete-text="Esta acción no se puede deshacer.">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $formato->nombre }}">
                                    <i class="fa fa-trash"></i>
                                </button>
                            </form>
                        @endunless
                    </div>
                </article>
            @endforeach
        </div>
    </section>
@endsection
