<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    {{-- Para peticiones desde JS (p. ej. contador de vistas de Kawsay, public/js/kawsay.js) --}}
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="reproduccion-url" content="{{ route('estadisticas.reproduccion') }}">
    @php
        $estilosPath = public_path('css/estilos.css');
        $estilosVersion = file_exists($estilosPath) ? filemtime($estilosPath) : null;
        $proyectoActual = \App\Services\ProyectoDetector::actual();
        $bodyClassProyecto = \App\Services\ProyectoDetector::bodyClass();
        $proyectoTituloBase = match ($proyectoActual) {
            'eesp' => 'Biblioteca EESP Pukllasunchis',
            'kawsay' => 'Kawsay',
            'sisipedia' => 'Sisipedia',
            default => 'Asociación Pukllasunchis',
        };
        $tituloPagina = html_entity_decode(trim((string) View::yieldContent('titulo')), ENT_QUOTES, 'UTF-8');
        $tituloPagina = preg_replace('/^\s*[-—·|]+\s*/u', '', $tituloPagina);
        if ($tituloPagina === '') {
            $tituloFinal = $proyectoTituloBase;
        } elseif (
            strcasecmp($tituloPagina, $proyectoTituloBase) === 0
            || stripos($tituloPagina, $proyectoTituloBase) === 0
        ) {
            $tituloFinal = $tituloPagina;
        } else {
            $tituloFinal = $tituloPagina . ' · ' . $proyectoTituloBase;
        }
    @endphp
    <title>{{ $tituloFinal }}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="{{ asset('css/owl.carousel.min.css') }}">
    @if ($estilosVersion)
        <link rel="stylesheet" href="{{ asset('css/estilos.css') }}?v={{ $estilosVersion }}">
    @else
        <link rel="stylesheet" href="{{ asset('css/estilos.css') }}">
    @endif
    <link rel="shortcut icon" type="image/x-icon" href="{{ asset('img/Icono-Puklla.png') }}">
    <link rel="icon" type="image/png" sizes="192x192" href="{{ asset('img/Icono-Puklla.png') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&family=Lato:wght@400;500;600;700&display=swap"
        rel="stylesheet">
    @if (\App\Services\ProyectoDetector::actual() === 'kawsay')
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Montserrat:wght@700&display=swap" rel="stylesheet">
    @endif
    {{-- Hoja propia de Sisipedia / Radio (como kawsay.css para Kawsay). En el <head>
         para que no haya parpadeo de estilos. Lo común sigue en estilos.css. --}}
    @if (\App\Services\ProyectoDetector::actual() === 'sisipedia')
        <link rel="stylesheet" href="{{ asset('css/sisipedia.css') }}?v={{ @filemtime(public_path('css/sisipedia.css')) }}">
        <link rel="stylesheet" href="{{ asset('css/radio-player.css') }}?v={{ @filemtime(public_path('css/radio-player.css')) }}">
    @endif
    <div id="fb-root"></div>
    <script async defer crossorigin="anonymous"
        src="https://connect.facebook.net/es_LA/sdk.js#xfbml=1&version=v22.0&appId=366341694202025"></script>
    @yield('meta')
    @yield('estilos')
</head>

<body style="background: #f2f2f2" class="@yield('bodyClass', $bodyClassProyecto)">

    @php
        $proyectoLoaderLabel = match ($proyectoActual = \App\Services\ProyectoDetector::actual()) {
            'eesp' => 'Biblioteca Pukllasunchis',
            'kawsay' => 'Kawsay',
            'sisipedia' => 'Sisipedia Pukllasunchis',
            default => 'Asociación Pukllasunchis',
        };
    @endphp
    {{-- Loader de página --}}
    <div id="puklla-loader" role="status" aria-label="Cargando">
        <div class="puklla-loader__box">
            <div class="puklla-loader__track"><div class="puklla-loader__bar"></div></div>
            <p class="puklla-loader__label">{{ $proyectoLoaderLabel }}</p>
        </div>
    </div>
    <script>
    (function () {
        // Se quita al terminar de cargar la página, pero NUNCA después de 2,5 s
        // de tener el contenido listo: 'load' espera también a las miniaturas
        // de Google Drive (lentas con datos móviles) y dejaba la página tapada.
        var hecho = false;
        function ocultarLoader() {
            if (hecho) return;
            hecho = true;
            var l = document.getElementById('puklla-loader');
            if (!l) return;
            setTimeout(function () {
                l.classList.add('out');
                setTimeout(function () { l.remove(); }, 500);
            }, 180);
        }
        window.addEventListener('load', ocultarLoader);
        document.addEventListener('DOMContentLoaded', function () { setTimeout(ocultarLoader, 2500); });
    })();
    </script>

    @livewire('menu')
    <main class="main-content">
        @yield('contenido')
    </main>
    @livewire('foot')
    <script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc4s9bIOgUxi8T/jzmia9VlWSoWzNqj9wq7QWg8p0Lp" crossorigin="anonymous"></script>

    @include('partials.libro-preview-modal')
    {{-- Estadísticas: cuenta el "play" de audios y videos de Radio (ReproduccionController) --}}
    <script src="{{ asset('js/estadisticas-reproduccion.js') }}?v={{ @filemtime(public_path('js/estadisticas-reproduccion.js')) }}" defer></script>
    @if ($proyectoActual === 'sisipedia')
        @include('partials.radio-dock')
        <script src="{{ asset('js/radio-player.js') }}?v={{ @filemtime(public_path('js/radio-player.js')) }}" defer></script>
    @endif
</body>

</html>
