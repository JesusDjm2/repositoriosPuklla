@extends('layouts.app')
@section('titulo', '- Materias Kawsay')

@section('contenido')
    <x-hero-banner titulo="Materias de las fichas" subtitulo="Áreas curriculares donde se aplica cada ficha. Su color identifica la materia en la página de Fichas."
        icono="fa-graduation-cap" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-graduation-cap" :valor="$materias->count()" etiqueta="Materias" />
            <x-hero-stat icono="fa-file-text" :valor="$materias->sum('archivos_count')" etiqueta="Fichas asignadas" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsaymaterias.create') }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nueva materia
            </a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="adm-callout adm-tone--info mb-3">
        <span class="adm-callout__icon"><i class="fa fa-lightbulb-o"></i></span>
        <div class="adm-callout__body">
            <span class="adm-callout__title">¿Dónde se asignan?</span>
            En cada ficha, desde <strong>Temas › editar tema › Fichas</strong>. Una ficha puede tener varias materias.
        </div>
    </div>

    <section class="adm-panel">
        <div class="adm-rows" id="lista-materias">
            @forelse ($materias as $materia)
                <article class="adm-row">
                    <div class="adm-row__media kw-materia-swatch" style="--materia: {{ $materia->color }}" aria-hidden="true"></div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">
                            <a href="{{ route('kawsaymaterias.edit', $materia) }}">{{ $materia->nombre }}</a>
                        </h3>
                        <div class="adm-row__sub">
                            <span>Nombre corto: <strong>{{ $materia->etiqueta }}</strong></span>
                            <span><code>{{ $materia->color }}</code></span>
                        </div>
                    </div>

                    <div class="adm-row__stats">
                        <span class="adm-chip {{ $materia->archivos_count ? 'adm-chip--accent' : '' }}">
                            <i class="fa fa-file-text"></i> {{ $materia->archivos_count }} {{ $materia->archivos_count === 1 ? 'ficha' : 'fichas' }}
                        </span>
                    </div>

                    <div class="adm-row__actions">
                        <a href="{{ route('kawsaymaterias.edit', $materia) }}" class="adm-iconbtn" title="Editar" aria-label="Editar {{ $materia->nombre }}">
                            <i class="fa fa-pencil"></i>
                        </a>
                        <form action="{{ route('kawsaymaterias.destroy', $materia) }}" method="POST"
                            data-confirm-delete="¿Eliminar la materia &quot;{{ $materia->nombre }}&quot;?"
                            data-confirm-delete-text="{{ $materia->archivos_count ? 'Sus ' . $materia->archivos_count . ' fichas se quedan, solo pierden esta materia. ' : '' }}Esta acción no se puede deshacer.">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar {{ $materia->nombre }}">
                                <i class="fa fa-trash"></i>
                            </button>
                        </form>
                    </div>
                </article>
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-graduation-cap"></i>
                    <strong>Todavía no hay materias.</strong>
                    Crea la primera con el botón «Nueva materia».
                </div>
            @endforelse
        </div>
    </section>
@endsection
