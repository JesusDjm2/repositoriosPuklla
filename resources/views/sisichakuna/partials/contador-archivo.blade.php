{{--
    Contador discreto de un material: "12 escuchas · 3 descargas" (en 0 no se muestra).
    Recibe: $archivo (CategoryFile), $escuchas ([id => total], del controlador).
    Estilos: public/css/sisipedia.css (.sisi-cuenta)
--}}
@php
    $nEsc = (int) (($escuchas ?? [])[$archivo->id] ?? 0);
    $nDes = (int) ($archivo->descargas ?? 0);
@endphp
@if ($nEsc > 0 || $nDes > 0)
    <p class="sisi-cuenta">
        @if ($nEsc > 0)
            <span><i class="fa fa-headphones" aria-hidden="true"></i> {{ number_format($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}</span>
        @endif
        @if ($nDes > 0)
            <span><i class="fa fa-download" aria-hidden="true"></i> {{ number_format($nDes) }} {{ $nDes === 1 ? 'descarga' : 'descargas' }}</span>
        @endif
    </p>
@endif
