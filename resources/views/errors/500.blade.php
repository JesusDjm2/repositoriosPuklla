{{-- Error interno. Solo se muestra con APP_DEBUG=false; con true Laravel enseña el detalle técnico. --}}
@extends('errors.base')
@section('codigo', 'Error 500')
@section('titulo', 'Algo salió mal de nuestro lado')
@section('mensaje')
    No es tu culpa. Ya quedó registrado para que el equipo lo revise. Intenta de nuevo en unos minutos.
@endsection
