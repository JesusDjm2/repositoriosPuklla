@extends('layouts.app')
@section('titulo', '- Nueva área Kawsay')

@section('contenido')
    <x-hero-banner titulo="Nueva área" subtitulo="El punto de partida: los temas y sus archivos van dentro de un área"
        icono="fa-th-large" color="kawsay" :compacto="true">
        <x-slot:actions>
            <a href="{{ route('adminKawsay') }}" class="btn btn-sm btn-light">
                <i class="fa fa-arrow-left"></i> Volver al panel
            </a>
        </x-slot:actions>
    </x-hero-banner>

    @include('kawsay.areas_admin._form', [
        'area' => null,
        'action' => route('kawsayareas.store'),
        'metodo' => 'POST',
    ])
@endsection
