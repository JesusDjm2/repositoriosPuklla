{{-- Página no encontrada (enlace viejo, aporte ocultado o dirección mal escrita) --}}
@extends('errors.base')
@section('codigo', 'Error 404')
@section('titulo', 'No encontramos esta página')
@section('mensaje')
    Puede que el enlace sea antiguo, que el contenido se haya retirado o que la dirección tenga un error.
    Prueba buscando lo que necesitas.
@endsection
@section('acciones')
    <form action="{{ url('/resultados-de-busqueda') }}" method="GET" role="search" class="err__buscar">
        <label for="err_q" class="err__oculto">Buscar en Pukllasunchis</label>
        <input type="search" id="err_q" name="query" minlength="3" maxlength="120" required
               placeholder="Busca un tema, un libro o un video…" class="err__input">
        <button type="submit" class="err__btn err__btn--primario">Buscar</button>
    </form>
    <a href="{{ url('/') }}" class="err__btn">Ir al inicio</a>
    <a href="{{ url('/repositorio/sisipedia') }}" class="err__btn">Ir a Sisipedia</a>
@endsection
