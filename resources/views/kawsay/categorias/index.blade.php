@extends('layouts.app')
@section('titulo', '- Categorías Kawsay')

@section('contenido')
    @php $vacias = $categorias->where('libros_count', 0)->count(); @endphp

    <x-hero-banner titulo="Categorías de libros" subtitulo="Agrupan los libros del catálogo de Kawsay por tema o línea editorial."
        icono="fa-tags" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-tags" :valor="$categorias->count()" etiqueta="Categorías" />
            <x-hero-stat icono="fa-book" :valor="$categorias->sum('libros_count')" etiqueta="Libros asignados" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsaycategorias.create') }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nueva categoría
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <section class="adm-panel">
        <div class="adm-panel__bar">
            <label class="adm-search adm-panel__grow mb-0">
                <i class="fa fa-search" aria-hidden="true"></i>
                <span class="sr-only">Buscar categoría</span>
                <input type="search" class="form-control form-control-sm" placeholder="Buscar categoría…" data-rows-search="lista-categorias" autocomplete="off">
            </label>
            <a href="{{ route('kawsaylibros.index') }}" class="btn btn-sm btn-outline-secondary"><i class="fa fa-book"></i> Libros</a>
            @if ($vacias)
                <span class="adm-chip"><i class="fa fa-info-circle"></i> {{ $vacias }} sin libros</span>
            @endif
        </div>

        <div class="adm-rows" id="lista-categorias">
            @forelse ($categorias->sortBy('nombre', SORT_NATURAL | SORT_FLAG_CASE) as $categoria)
                <article class="adm-row">
                    <div class="adm-row__media adm-row__icon adm-tone--accent">
                        <i class="fa fa-tag" aria-hidden="true"></i>
                    </div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">
                            <a href="{{ route('kawsaycategorias.show', $categoria->url) }}">{{ $categoria->nombre }}</a>
                        </h3>
                        <div class="adm-row__sub"><span>/{{ $categoria->url }}</span></div>
                    </div>

                    <div class="adm-row__stats">
                        <span class="adm-chip {{ $categoria->libros_count ? 'adm-chip--accent' : '' }}">
                            <i class="fa fa-book"></i> {{ $categoria->libros_count }} {{ $categoria->libros_count === 1 ? 'libro' : 'libros' }}
                        </span>
                    </div>

                    <div class="adm-row__actions">
                        <a href="{{ route('kawsaycategorias.show', $categoria->url) }}" class="adm-iconbtn" title="Ver sus libros" aria-label="Ver libros de {{ $categoria->nombre }}">
                            <i class="fa fa-eye"></i>
                        </a>
                        <a href="{{ route('kawsaycategorias.edit', $categoria->id) }}" class="adm-iconbtn" title="Editar" aria-label="Editar {{ $categoria->nombre }}">
                            <i class="fa fa-pencil"></i>
                        </a>
                        <form action="{{ route('kawsaycategorias.destroy', $categoria->id) }}" method="POST"
                            data-confirm-delete="¿Eliminar la categoría &quot;{{ $categoria->nombre }}&quot;?"
                            data-confirm-delete-text="{{ $categoria->libros_count ? 'Sus ' . $categoria->libros_count . ' libros se quedan, solo pierden esta etiqueta. ' : '' }}Esta acción no se puede deshacer.">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $categoria->nombre }}">
                                <i class="fa fa-trash"></i>
                            </button>
                        </form>
                    </div>
                </article>
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-tags"></i>
                    <strong>Todavía no hay categorías.</strong>
                    Crea la primera con el botón «Nueva categoría».
                </div>
            @endforelse
            <p class="adm-rows__vacio" hidden>Ninguna categoría coincide con la búsqueda.</p>
        </div>
    </section>
@endsection
