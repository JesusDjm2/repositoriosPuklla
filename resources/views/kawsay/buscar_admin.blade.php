@extends('layouts.app')
@section('titulo', '- Buscar en Kawsay')

{{--
    Resultados del buscador del panel de Kawsay (App\Services\KawsayBuscadorAdmin).
    El mismo buscador está en la barra superior de todas las vistas de Kawsay.
    Estilos: resources/sass/admin/modules/_kawsay.scss (.kab-*)
--}}

@section('contenido')
    <header class="kac-cabecera">
        <h1 class="kac-cabecera__titulo"><i class="fa fa-search" aria-hidden="true"></i>Buscar en Kawsay</h1>
        <a href="{{ route('adminKawsay') }}" class="btn btn-sm btn-outline-secondary">
            <i class="fa fa-arrow-left"></i> Volver al panel
        </a>
    </header>

    <form action="{{ route('kawsaybuscar.index') }}" method="GET" role="search" class="kab-pagina__form">
        <label for="kab_q" class="sr-only">Buscar en Kawsay</label>
        <i class="fa fa-search" aria-hidden="true"></i>
        <input type="search" id="kab_q" name="q" value="{{ $q }}" maxlength="120" class="form-control"
               placeholder="Busca un tema, archivo, libro, video o aporte…" autofocus>
        <button type="submit" class="btn btn-primary">Buscar</button>
    </form>

    @if (mb_strlen($q) < 2)
        <div class="kab-vacio">
            <i class="fa fa-search" aria-hidden="true"></i>
            <p><strong>Escribe al menos 2 letras.</strong> Se busca en áreas, temas, archivos, libros, videos y aportes.</p>
        </div>
    @elseif (! $total)
        <div class="kab-vacio">
            <i class="fa fa-folder-open-o" aria-hidden="true"></i>
            <p><strong>No encontramos nada con «{{ $q }}».</strong> Prueba con menos palabras o revisa cómo está escrito.</p>
        </div>
    @else
        <p class="kab-resumen" role="status">
            {{ $total }} {{ $total === 1 ? 'resultado' : 'resultados' }} para <strong>«{{ $q }}»</strong>
        </p>

        {{-- Atajos a cada grupo --}}
        <nav class="kab-saltos" aria-label="Ir a un tipo de resultado">
            @foreach ($grupos as $clave => $g)
                <a href="#kab-{{ $clave }}" class="kab-salto"><i class="fa {{ $g['icono'] }}" aria-hidden="true"></i>{{ $g['label'] }} <span>{{ $g['total'] }}</span></a>
            @endforeach
        </nav>

        @foreach ($grupos as $clave => $g)
            <section class="kab-grupo" id="kab-{{ $clave }}" aria-labelledby="kab-{{ $clave }}-t">
                <h2 class="kab-grupo__titulo" id="kab-{{ $clave }}-t">
                    <i class="fa {{ $g['icono'] }}" aria-hidden="true"></i>{{ $g['label'] }}
                    <span class="kab-grupo__total">{{ $g['total'] }}</span>
                </h2>
                <ul class="kab-lista">
                    @foreach ($g['items'] as $item)
                        <li>
                            <a href="{{ $item['url'] }}" class="kab-item">
                                <span class="kab-item__titulo">{{ $item['titulo'] }}</span>
                                <span class="kab-item__detalle">{{ $item['detalle'] }}</span>
                                <i class="fa fa-chevron-right kab-item__ir" aria-hidden="true"></i>
                            </a>
                        </li>
                    @endforeach
                </ul>
                @if ($g['total'] > count($g['items']))
                    <p class="kab-grupo__mas">Se muestran {{ count($g['items']) }} de {{ $g['total'] }}. Agrega otra palabra para acotar.</p>
                @endif
            </section>
        @endforeach
    @endif
@endsection
