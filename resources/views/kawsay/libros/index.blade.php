@extends('layouts.app')
@section('titulo', '- Libros Kawsay')

@section('contenido')
    @php $sinCategoria = $libros->filter(fn ($l) => $l->categorias->isEmpty())->count(); @endphp

    <x-hero-banner titulo="Libros Kawsay" subtitulo="Publicaciones y lecturas del catálogo. Cada libro se abre desde Google Drive."
        icono="fa-book" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-book" :valor="$libros->count()" etiqueta="Libros" />
            <x-hero-stat icono="fa-tags" :valor="$libros->flatMap->categorias->unique('id')->count()" etiqueta="Categorías en uso" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsaylibros.create') }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nuevo libro
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <section class="adm-panel">
        <div class="adm-panel__bar">
            <label class="adm-search adm-panel__grow mb-0">
                <i class="fa fa-search" aria-hidden="true"></i>
                <span class="sr-only">Buscar libro</span>
                <input type="search" class="form-control form-control-sm" placeholder="Buscar por título, autor o categoría…" data-rows-search="lista-libros" autocomplete="off">
            </label>
            <a href="{{ route('kawsaycategorias.index') }}" class="btn btn-sm btn-outline-secondary"><i class="fa fa-tags"></i> Categorías</a>
            @if ($sinCategoria)
                <span class="adm-chip adm-chip--off"><i class="fa fa-exclamation-circle"></i> {{ $sinCategoria }} sin categoría</span>
            @endif
        </div>

        <div class="adm-rows" id="lista-libros">
            @forelse ($libros as $libro)
                <article class="adm-row" data-buscar="{{ $libro->nombre }} {{ $libro->autor }} {{ $libro->categorias->pluck('nombre')->implode(' ') }}">
                    <div class="adm-row__media adm-row__icon adm-tone--accent">
                        <i class="fa fa-book" aria-hidden="true"></i>
                    </div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">
                            <a href="{{ route('kawsaylibros.edit', $libro->id) }}">{{ $libro->nombre }}</a>
                        </h3>
                        <div class="adm-row__sub">
                            @if ($libro->autor)
                                <span><i class="fa fa-user"></i> {{ $libro->autor }}</span>
                            @endif
                        </div>
                    </div>

                    <div class="adm-row__stats">
                        @forelse ($libro->categorias as $categoria)
                            <a href="{{ route('kawsaycategorias.show', $categoria->url) }}" class="adm-chip adm-chip--accent">{{ $categoria->nombre }}</a>
                        @empty
                            <span class="adm-chip adm-chip--off">Sin categoría</span>
                        @endforelse
                    </div>

                    <div class="adm-row__actions">
                        @if ($libro->identificador)
                            <a href="https://drive.google.com/file/d/{{ $libro->identificador }}/view" target="_blank" rel="noopener" class="adm-iconbtn" title="Abrir en Drive" aria-label="Abrir {{ $libro->nombre }} en Drive">
                                <i class="fa fa-external-link"></i>
                            </a>
                        @endif
                        <a href="{{ route('kawsaylibros.edit', $libro->id) }}" class="adm-iconbtn" title="Editar" aria-label="Editar {{ $libro->nombre }}">
                            <i class="fa fa-pencil"></i>
                        </a>
                        <form action="{{ route('kawsaylibros.destroy', $libro->id) }}" method="POST"
                            data-confirm-delete="¿Eliminar &quot;{{ $libro->nombre }}&quot;?"
                            data-confirm-delete-text="Se quitará del catálogo de Kawsay. Esta acción no se puede deshacer.">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $libro->nombre }}">
                                <i class="fa fa-trash"></i>
                            </button>
                        </form>
                    </div>
                </article>
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-book"></i>
                    <strong>Todavía no hay libros.</strong>
                    Agrega el primero con el botón «Nuevo libro».
                </div>
            @endforelse
            <p class="adm-rows__vacio" hidden>Ningún libro coincide con la búsqueda.</p>
        </div>
    </section>
@endsection
