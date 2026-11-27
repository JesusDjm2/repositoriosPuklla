@extends('layouts.app')
@section('titulo', '- Editar área Kawsay')

@section('contenido')
    <x-hero-banner :titulo="$area->nombre" subtitulo="Editar área" icono="fa-th-large" color="kawsay" :compacto="true">
        <x-slot:actions>
            <a href="{{ route('adminKawsay') }}#area-{{ $area->id }}" class="btn btn-sm btn-light">
                <i class="fa fa-arrow-left"></i> Volver al panel
            </a>
            <a href="{{ route('kawsay.area', $area->slug) }}" target="_blank" rel="noopener" class="btn btn-sm btn-outline-light">
                <i class="fa fa-eye"></i> Ver en el sitio
            </a>
        </x-slot:actions>
    </x-hero-banner>

    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @include('kawsay.areas_admin._form', [
        'area' => $area,
        'action' => route('kawsayareas.update', $area),
        'metodo' => 'PUT',
    ])

    @php $temas = $area->temas()->orderBy('orden')->orderBy('titulo')->get(); @endphp
    <section class="kaf__card kaf__temas">
        <div class="kaf__temas-head">
            <h2 class="kaf__titulo mb-0">Temas de esta área <span class="kaf__n">{{ $temas->count() }}</span></h2>
            <a href="{{ route('kawsaytemas.create', ['area' => $area->id]) }}" class="btn btn-sm btn-outline-secondary">
                <i class="fa fa-plus"></i> Agregar tema
            </a>
        </div>
        @if ($temas->isEmpty())
            <p class="kaf__vacio">Todavía no hay temas en esta área.</p>
        @else
            <div class="kaf__chips">
                @foreach ($temas as $tema)
                    <a href="{{ route('kawsaytemas.edit', $tema) }}" class="kaf__chip">{{ $tema->titulo }}</a>
                @endforeach
            </div>
        @endif
    </section>
@endsection
