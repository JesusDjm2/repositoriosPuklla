@extends('layouts.padre')
@section('titulo', '- Kawsay - ' . $tema->titulo)

@section('meta')
    <meta property="og:type" content="article">
    <meta property="og:title" content="{{ $tema->titulo }} — Kawsay">
    @if ($tema->descripcion)
        <meta property="og:description" content="{{ \Illuminate\Support\Str::limit(strip_tags($tema->descripcion), 200) }}">
    @endif
    @if ($tema->imagen)
        <meta property="og:image" content="{{ asset($tema->imagen) }}">
        <meta name="twitter:card" content="summary_large_image">
    @endif
    <meta property="og:url" content="{{ request()->url() }}">
@endsection

@section('contenido')
@php
    $areaColor = $area->color ?: '#6e7d1e';
    // Mapeo de nombres cortos para optimizar la fila única horizontal en PC
    $nombresCortos = [
        'ficha' => 'Fichas',
        'teoria' => 'Teoría',
        'video' => 'Videos',
        'presentacion' => 'Presentaciones',
        'bibliografia' => 'Bibliografía',
        'galeria' => 'Galería',
        'audio' => 'Audios',
        'experiencia' => 'Experiencias',
        'mapa' => 'Mapas',
    ];
@endphp

@php
    $totalMateriales = (int) collect($conteos)->sum();
    $formatosConMaterial = collect($tiposContenido)->keys()->filter(fn ($t) => ($conteos[$t] ?? 0) > 0)->count();
    $fotoHero = $tema->imagen ?: $area->imagen;
@endphp

{{-- ═══ Cabecera del tema: misma cabecera verde que la página de área (.karea-hero),
     pero con la foto a la IZQUIERDA (.karea-hero--izq) fundida hacia el texto. Si el
     tema no tiene foto se usa la del área. Estilos: public/css/kawsay.css ═══ --}}
{{-- Primera pantalla: cabecera + formatos juntos en 100vh (PC); ver .ktema-pantalla en kawsay.css --}}
<div class="ktema-pantalla">
<header class="karea-hero karea-hero--izq {{ $fotoHero ? '' : 'karea-hero--sin-foto' }}" style="--area-color: {{ $areaColor }}">
    <figure class="karea-hero__media" aria-hidden="true">
        @if ($fotoHero)
            <img src="{{ asset($fotoHero) }}" alt="" fetchpriority="high" decoding="async">
        @else
            <i class="fa {{ $area->icono ?: 'fa-leaf' }}"></i>
        @endif
    </figure>
    <div class="container karea-hero__contenido">
        <div class="karea-hero__texto">
            <a href="{{ route('kawsay.area', $areaSlug) }}" class="karea-hero__volver"><i class="fa fa-arrow-left" aria-hidden="true"></i> {{ $area->nombre }}</a>
            <p class="karea-hero__eyebrow">Tema</p>
            <h1 class="karea-hero__titulo">{{ $tema->titulo }}</h1>
            @if ($tema->descripcion)
                <p class="karea-hero__desc">{!! nl2br(e($tema->descripcion)) !!}</p>
            @endif
            <p class="karea-hero__datos">
                <span><i class="fa fa-folder-open" aria-hidden="true"></i> <strong>{{ $totalMateriales }}</strong> {{ $totalMateriales === 1 ? 'material' : 'materiales' }}</span>
                <span><i class="fa fa-layer-group" aria-hidden="true"></i> <strong>{{ $formatosConMaterial }}</strong> {{ $formatosConMaterial === 1 ? 'formato' : 'formatos' }}</span>
            </p>
            <div class="karea-hero__compartir">
                <span class="karea-hero__compartir-label">Compartir</span>
                <div class="kawsay-share">
                    <a href="https://wa.me/?text={{ urlencode($tema->titulo . ' - ' . request()->url()) }}" target="_blank" rel="noopener" aria-label="Compartir por WhatsApp" title="Compartir en WhatsApp">
                        <i class="fab fa-whatsapp" aria-hidden="true"></i>
                    </a>
                    <a href="https://www.facebook.com/sharer/sharer.php?u={{ urlencode(request()->url()) }}" target="_blank" rel="noopener" aria-label="Compartir en Facebook" title="Compartir en Facebook">
                        <i class="fab fa-facebook-f" aria-hidden="true"></i>
                    </a>
                    <button type="button" class="kawsay-share__copy" data-url="{{ request()->url() }}" aria-label="Copiar enlace" title="Copiar enlace al portapapeles">
                        <i class="fa fa-link" aria-hidden="true"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</header>

{{-- ═══ Formatos del tema: una ficha por formato con ícono grande y su propio color
     (data-tipo → --fmt en kawsay.css). Los que aún no tienen archivos van en gris. ═══ --}}
<section class="ktema-formatos" aria-labelledby="ktema-formatos-titulo">
    <div class="container">
        <div class="ktema-formatos__head">
            <h2 class="karea-seccion k-titulo-ramas mb-0" id="ktema-formatos-titulo">Materiales de este tema</h2>
            {{-- Atajo a lo que hay más abajo: el catálogo solo si este tema tiene libros o videos asignados --}}
            <a href="#mas-contenido" class="ktema-formatos__cue d-none d-lg-inline-flex">
                <span>{{ $catalogo->isNotEmpty() ? 'Catálogo y comentarios' : 'Comentarios' }}</span>
                <i class="fa fa-chevron-down" aria-hidden="true"></i>
            </a>
        </div>

        <div class="ktema-fmts" role="list">
            @foreach ($tiposContenido as $tipoSlug => $tipo)
                @php
                    $total = (int) ($conteos[$tipoSlug] ?? 0);
                    $nombreCorto = $nombresCortos[$tipoSlug] ?? $tipo['label'];
                    $esGaleria = $total > 0 && $tipoSlug === 'galeria' && $fotos->isNotEmpty();
                    if ($esGaleria) {
                        $total = $fotos->count();
                    }
                    $esVideos = $total > 0 && $tipoSlug === 'video' && $videos->isNotEmpty();
                    $unidad = match (true) {
                        $tipoSlug === 'galeria' => $total === 1 ? 'foto' : 'fotos',
                        $tipoSlug === 'video' => $total === 1 ? 'video' : 'videos',
                        default => $total === 1 ? 'archivo' : 'archivos',
                    };
                    $detalle = $total === 0 ? 'Próximamente' : $total . ' ' . $unidad;
                    // Ícono ilustrado del formato (public/img/kawsay/formatos/{tipo}.png); si no hay, el de Font Awesome.
                    $iconoPng = is_file(public_path("img/kawsay/formatos/{$tipoSlug}.png")) ? asset("img/kawsay/formatos/{$tipoSlug}.png") : null;
                @endphp

                @if ($esGaleria)
                    {{-- Galería: no lleva a otra página, abre el visor en popup --}}
                    <button type="button" class="ktema-fmt" data-tipo="{{ $tipoSlug }}" id="kawsayGaleriaBtn" role="listitem" aria-haspopup="dialog" title="{{ $tipo['label'] }}">
                        <span class="ktema-fmt__icono {{ $iconoPng ? 'ktema-fmt__icono--img' : '' }}" aria-hidden="true">@if ($iconoPng)<img src="{{ $iconoPng }}" alt="" loading="lazy" decoding="async">@else<i class="fa {{ $tipo['icono'] }}"></i>@endif</span>
                        <span class="ktema-fmt__nombre">{{ $nombreCorto }}</span>
                        <span class="ktema-fmt__detalle">{{ $detalle }}</span>
                    </button>
                @elseif ($esVideos)
                    {{-- Videos: también en popup, con reproductor y lista para pasar de uno a otro --}}
                    <button type="button" class="ktema-fmt" data-tipo="{{ $tipoSlug }}" id="kawsayVideosBtn" role="listitem" aria-haspopup="dialog" title="{{ $tipo['label'] }}">
                        <span class="ktema-fmt__icono {{ $iconoPng ? 'ktema-fmt__icono--img' : '' }}" aria-hidden="true">@if ($iconoPng)<img src="{{ $iconoPng }}" alt="" loading="lazy" decoding="async">@else<i class="fa {{ $tipo['icono'] }}"></i>@endif</span>
                        <span class="ktema-fmt__nombre">{{ $nombreCorto }}</span>
                        <span class="ktema-fmt__detalle">{{ $detalle }}</span>
                    </button>
                @elseif ($total > 0)
                    <a href="{{ route('kawsay.contenido', [$areaSlug, $temaSlug, $tipoSlug]) }}" class="ktema-fmt" data-tipo="{{ $tipoSlug }}" role="listitem" title="{{ $tipo['label'] }}">
                        <span class="ktema-fmt__icono {{ $iconoPng ? 'ktema-fmt__icono--img' : '' }}" aria-hidden="true">@if ($iconoPng)<img src="{{ $iconoPng }}" alt="" loading="lazy" decoding="async">@else<i class="fa {{ $tipo['icono'] }}"></i>@endif</span>
                        <span class="ktema-fmt__nombre">{{ $nombreCorto }}</span>
                        <span class="ktema-fmt__detalle">{{ $detalle }}</span>
                    </a>
                @else
                    <span class="ktema-fmt ktema-fmt--vacio" data-tipo="{{ $tipoSlug }}" role="listitem" title="{{ $tipo['label'] }} (próximamente)">
                        <span class="ktema-fmt__icono {{ $iconoPng ? 'ktema-fmt__icono--img' : '' }}" aria-hidden="true">@if ($iconoPng)<img src="{{ $iconoPng }}" alt="" loading="lazy" decoding="async">@else<i class="fa {{ $tipo['icono'] }}"></i>@endif</span>
                        <span class="ktema-fmt__nombre">{{ $nombreCorto }}</span>
                        <span class="ktema-fmt__detalle">{{ $detalle }}</span>
                    </span>
                @endif
            @endforeach
        </div>
    </div>
</section>
</div>

{{-- Sección secundaria accesible al hacer scroll: Catálogo y comentarios --}}
<div class="container py-4 py-md-5" id="mas-contenido">
    {{-- Libros y videos del catálogo asignados a este tema --}}
    @if ($catalogo->isNotEmpty())
        <section class="kcar ktema-catalogo mb-5" id="catalogo-tema" aria-labelledby="kcar-titulo-catalogo" data-kcar>
            <div class="kcar__head">
                <span class="kcar__icon" aria-hidden="true"><i class="fa fa-book-open"></i></span>
                <div class="kcar__heading">
                    <h2 class="kcar__title" id="kcar-titulo-catalogo">Del catálogo</h2>
                    <p class="kcar__sub">Libros y videos relacionados con este tema.</p>
                </div>
                <div class="kcar__controls">
                    <button type="button" class="kcar__btn" data-kcar-prev aria-controls="kcar-pista-catalogo" aria-label="Catálogo: anteriores">
                        <i class="fa fa-chevron-left" aria-hidden="true"></i>
                    </button>
                    <button type="button" class="kcar__btn" data-kcar-next aria-controls="kcar-pista-catalogo" aria-label="Catálogo: siguientes">
                        <i class="fa fa-chevron-right" aria-hidden="true"></i>
                    </button>
                </div>
            </div>
            <div class="kcar__pista" id="kcar-pista-catalogo" data-kcar-pista tabindex="0"
                role="region" aria-roledescription="carrusel" aria-label="Del catálogo">
                @foreach ($catalogo as $item)
                    @include('kawsay.partials.carrusel-card', ['item' => $item, 'posicion' => $loop->iteration, 'total' => $loop->count])
                @endforeach
            </div>
        </section>
    @endif

    @include('kawsay.temas.partials.comentarios')
</div>

@if ($fotos->isNotEmpty())
    @include('kawsay.temas.partials.visor-galeria', ['fotos' => $fotos])
@endif

@if ($videos->isNotEmpty())
    @include('kawsay.temas.partials.visor-videos', [
        'videos' => $videos,
        // Si el formato Videos tiene otros archivos que no se reproducen, el visor enlaza a la página completa.
        'verTodo' => (int) ($conteos['video'] ?? 0) > $videos->count() ? route('kawsay.contenido', [$areaSlug, $temaSlug, 'video']) : null,
    ])
@endif

@include('kawsay.partials.estilos')
<script src="{{ asset('js/kawsay.js') }}?v={{ @filemtime(public_path('js/kawsay.js')) }}" defer></script>

<script>
    (function () {
        var copyBtn = document.querySelector('.kawsay-share__copy');
        if (copyBtn) {
            copyBtn.addEventListener('click', function () {
                var url = copyBtn.getAttribute('data-url');
                navigator.clipboard.writeText(url).then(function () {
                    var icon = copyBtn.querySelector('i');
                    copyBtn.classList.add('is-copiado');
                    icon.className = 'fa fa-check';
                    setTimeout(function () {
                        copyBtn.classList.remove('is-copiado');
                        icon.className = 'fa fa-link';
                    }, 1800);
                });
            });
        }
    })();
</script>
@endsection
