@extends('layouts.app')
@section('titulo', '- Editar libro Kawsay')

@section('contenido')
    <x-hero-banner :titulo="$libro->nombre" :subtitulo="'Editar libro · ' . $libro->autor" icono="fa-book" color="kawsay">
        <x-slot:actions>
            @if ($libro->identificador)
                <a href="https://drive.google.com/file/d/{{ $libro->identificador }}/view" target="_blank" rel="noopener" class="btn btn-sm btn-light">
                    <i class="fa fa-external-link"></i> Abrir en Drive
                </a>
            @endif
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaylibros.update', $libro->id) }}" method="POST">
            @csrf
            @method('PUT')
            @include('kawsay.libros.partials.campos', ['libro' => $libro, 'marcadas' => $libroCategorias])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar cambios</button>
                <a href="{{ route('kawsaylibros.index') }}" class="btn btn-sm btn-outline-secondary">Volver</a>
            </div>
        </form>
    </div>
@endsection
