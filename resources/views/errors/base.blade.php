{{--
    Base de las páginas de error (404, 419, 429, 500). Independiente del layout del
    sitio: sin base de datos, sesión, Livewire ni menú, para que se muestre incluso
    cuando lo demás falla. Estilos: public/css/errores.css
    Secciones: titulo, icono, mensaje, acciones (opcional).
--}}
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex">
    <title>@yield('titulo') · Pukllasunchis</title>
    <link rel="icon" type="image/png" href="{{ asset('img/Icono-Puklla.png') }}">
    <link rel="stylesheet" href="{{ asset('css/errores.css') }}">
</head>
<body class="err">
    <main class="err__caja">
        <img src="{{ asset('img/Icono-Puklla.png') }}" alt="Asociación Pukllasunchis" class="err__logo" width="56" height="56">
        <p class="err__codigo">@yield('codigo')</p>
        <h1 class="err__titulo">@yield('titulo')</h1>
        <p class="err__mensaje">@yield('mensaje')</p>
        <div class="err__acciones">
            @section('acciones')
                <button type="button" class="err__btn err__btn--primario" onclick="history.back()">Volver</button>
                <a href="{{ url('/') }}" class="err__btn">Ir al inicio</a>
            @show
        </div>
    </main>
</body>
</html>
