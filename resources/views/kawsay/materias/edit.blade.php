@extends('layouts.app')
@section('titulo', '- Editar materia Kawsay')

@section('contenido')
    <x-hero-banner :titulo="$materia->nombre" subtitulo="Editar materia" icono="fa-graduation-cap" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsaymaterias.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a materias</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaymaterias.update', $materia) }}" method="POST">
            @csrf
            @method('PUT')
            @include('kawsay.materias.partials.campos', ['materia' => $materia])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar cambios</button>
                <a href="{{ route('kawsaymaterias.index') }}" class="btn btn-sm btn-outline-secondary">Volver</a>
            </div>
        </form>
    </div>
@endsection
