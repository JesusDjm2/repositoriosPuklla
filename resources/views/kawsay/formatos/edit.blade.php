@extends('layouts.app')
@section('titulo', '- Editar icono de material')

@section('contenido')
    <x-hero-banner :titulo="$formato->nombre" subtitulo="Editar ícono y datos del formato" icono="fa-th-large" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsayformatos.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a iconos</a>
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsayformatos.update', $formato) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')
            @include('kawsay.formatos.partials.campos', ['formato' => $formato])

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar cambios</button>
                <a href="{{ route('kawsayformatos.index') }}" class="btn btn-sm btn-outline-secondary">Volver</a>
            </div>
        </form>
    </div>
@endsection
