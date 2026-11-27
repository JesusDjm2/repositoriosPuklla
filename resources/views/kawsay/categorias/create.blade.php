@extends('layouts.app')
@section('titulo', '- Nueva categoría Kawsay')

@section('contenido')
    <x-hero-banner titulo="Nueva categoría" subtitulo="Sirve para agrupar libros del catálogo de Kawsay." icono="fa-tags" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsaycategorias.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a categorías</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaycategorias.store') }}" method="POST">
            @csrf
            @include('kawsay.categorias.partials.campos', ['categoria' => null])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar categoría</button>
                <a href="{{ route('kawsaycategorias.index') }}" class="btn btn-sm btn-outline-secondary">Cancelar</a>
            </div>
        </form>
    </div>
@endsection
