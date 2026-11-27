@extends('layouts.app')
@section('titulo', '- Nuevo libro Kawsay')

@section('contenido')
    <x-hero-banner titulo="Nuevo libro" subtitulo="Se suma al catálogo de Kawsay y, si eliges un tema, también aparece en esa página."
        icono="fa-book" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsaylibros.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a libros</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaylibros.store') }}" method="POST">
            @csrf
            @include('kawsay.libros.partials.campos', ['libro' => null, 'marcadas' => $categoriaSeleccionada ?? []])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar libro</button>
                <a href="{{ route('kawsaylibros.index') }}" class="btn btn-sm btn-outline-secondary">Cancelar</a>
            </div>
        </form>
    </div>
@endsection
