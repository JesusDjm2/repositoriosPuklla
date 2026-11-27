@extends('layouts.app')
@section('titulo', '- Nueva materia Kawsay')

@section('contenido')
    <x-hero-banner titulo="Nueva materia" subtitulo="Área curricular donde se pueden aplicar las fichas." icono="fa-graduation-cap" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsaymaterias.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a materias</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsaymaterias.store') }}" method="POST">
            @csrf
            @include('kawsay.materias.partials.campos', ['materia' => null])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar materia</button>
                <a href="{{ route('kawsaymaterias.index') }}" class="btn btn-sm btn-outline-secondary">Cancelar</a>
            </div>
        </form>
    </div>
@endsection
