{{-- Demasiadas peticiones seguidas (middleware throttle), p. ej. más de 10 aportes en un minuto --}}
@extends('errors.base')
@section('codigo', 'Espera un momento')
@section('titulo', 'Hiciste muchas acciones seguidas')
@section('mensaje')
    Espera <strong>un minuto</strong> y vuelve a intentarlo. Si estabas enviando un formulario, ese último envío no se guardó.
@endsection
