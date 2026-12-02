@extends('layouts.app')
@section('titulo', '- Nuevo formato Kawsay')

@section('contenido')
    <x-hero-banner titulo="Nuevo formato de material" subtitulo="Crear ícono de material" icono="fa-th-large" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsayformatos.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a iconos</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsayformatos.store') }}" method="POST" enctype="multipart/form-data">
            @csrf
            @include('kawsay.formatos.partials.campos', ['formato' => null])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Crear formato</button>
                <a href="{{ route('kawsayformatos.index') }}" class="btn btn-sm btn-outline-secondary">Cancelar</a>
            </div>
        </form>
    </div>
@endsection
