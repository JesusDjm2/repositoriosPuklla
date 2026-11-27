{{-- Sesión caducada (token CSRF): pasa al enviar un formulario tras dejar la página abierta mucho rato --}}
@extends('errors.base')
@section('codigo', 'La página caducó')
@section('titulo', 'Pasó mucho tiempo desde que abriste la página')
@section('mensaje')
    Por seguridad, los formularios caducan después de un rato. Vuelve atrás, <strong>recarga la página</strong>
    y envía otra vez. Lo que escribiste puede haberse borrado: si es largo, cópialo antes de recargar.
@endsection
