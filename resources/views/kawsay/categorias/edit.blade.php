@extends('layouts.app')
@section('titulo', '- Editar categoría Kawsay')

@section('contenido')
    <x-hero-banner :titulo="$categoria->nombre" subtitulo="Editar categoría" icono="fa-tags" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsaycategorias.show', $categoria->url) }}" class="btn btn-sm btn-light"><i class="fa fa-eye"></i> Ver sus libros</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaycategorias.update', $categoria->id) }}" method="POST">
            @csrf
            @method('PUT')
            @include('kawsay.categorias.partials.campos', ['categoria' => $categoria])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar cambios</button>
                <a href="{{ route('kawsaycategorias.index') }}" class="btn btn-sm btn-outline-secondary">Volver</a>
            </div>
        </form>
    </div>
@endsection
