@extends('layouts.padre')
@section('titulo', '- Kawsay - ' . $area->nombre)

@section('meta')
    <meta property="og:title" content="{{ $area->nombre }} — Kawsay">
    @if ($area->descripcion)
        <meta property="og:description" content="{{ \Illuminate\Support\Str::limit($area->descripcion, 200) }}">
    @endif
    @if ($area->imagen)
        <meta property="og:image" content="{{ asset($area->imagen) }}">
    @endif
@endsection

@section('contenido')
    @php
        $color = $area->color ?: '#6e7d1e';
        $totalMateriales = $temas->sum('archivos_count');
        $formatoInfo = [
            'video' => ['icono' => 'fa-play-circle', 'uno' => 'video', 'varios' => 'videos'],
            'audio' => ['icono' => 'fa-headphones', 'uno' => 'audio', 'varios' => 'audios'],
            'foto' => ['icono' => 'fa-camera', 'uno' => 'foto', 'varios' => 'fotos'],
            'documento' => ['icono' => 'fa-file-pdf', 'uno' => 'documento', 'varios' => 'documentos'],
        ];
    @endphp

    {{-- Toda la página del área sobre blanco (el sitio usa gris #f2f2f2). Estilos: .karea-pagina en kawsay.css --}}
    <div class="karea-pagina">

    {{-- ═══ Cabecera del área: fondo blanco, texto a la izquierda y la foto del área a la
         derecha (desde la mitad, fundida hacia la izquierda). En celular la foto va arriba
         y se funde hacia abajo. Estilos: public/css/kawsay.css (.karea-hero*) ═══ --}}
    <header class="karea-hero {{ $area->imagen ? '' : 'karea-hero--sin-foto' }}" style="--area-color: {{ $color }}">
        <figure class="karea-hero__media" aria-hidden="true">
            @if ($area->imagen)
                <img src="{{ asset($area->imagen) }}" alt="" fetchpriority="high" decoding="async">
            @else
                <i class="fa {{ $area->icono ?: 'fa-leaf' }}"></i>
            @endif
        </figure>
        <div class="container karea-hero__contenido">
            <div class="karea-hero__texto">
                <a href="{{ route('kawsay') }}" class="karea-hero__volver"><i class="fa fa-arrow-left" aria-hidden="true"></i> Kawsay</a>
                <p class="karea-hero__eyebrow">Área de trabajo</p>
                <h1 class="karea-hero__titulo">{{ $area->nombre }}</h1>
                @if ($area->descripcion)
                    <p class="karea-hero__desc">{{ $area->descripcion }}</p>
                @endif
                <p class="karea-hero__datos">
                    <span><i class="fa fa-th-large" aria-hidden="true"></i> <strong>{{ $temas->count() }}</strong> {{ $temas->count() === 1 ? 'tema' : 'temas' }}</span>
                    <span><i class="fa fa-folder-open" aria-hidden="true"></i> <strong>{{ \App\Services\Contador::formato($totalMateriales) }}</strong> {{ $totalMateriales === 1 ? 'material' : 'materiales' }}</span>
                </p>
            </div>
        </div>
    </header>

    <div class="container py-4 py-md-5">
        @if ($temas->isEmpty())
            <div class="kport-vacio">
                <i class="fa {{ $area->icono ?: 'fa-leaf' }}" aria-hidden="true"></i>
                <p class="mb-0">Pronto vamos a publicar los temas de esta área.</p>
            </div>
        @else
            <h2 class="karea-seccion k-titulo-ramas">Temas de esta área</h2>
            {{-- Tarjetas volteables: mismas clases que las áreas de la portada (.kawsay-flip-card*,
                 public/css/kawsay.css). Frente: foto + título. Reverso: detalle, conteos y "Explorar".
                 En celular el primer toque voltea y el segundo entra (public/js/kawsay.js). --}}
            <div class="karea-temas" role="list">
                @foreach ($temas as $tema)
                    @php
                        $formatos = $formatosPorTema[$tema->id] ?? collect();
                        $nMat = (int) $tema->archivos_count;
                        $textoMat = $nMat === 0 ? 'Próximamente' : $nMat . ' ' . ($nMat === 1 ? 'material' : 'materiales');
                    @endphp
                    <a href="{{ route('kawsay.tema', [$areaSlug, $tema->slug]) }}" class="kawsay-flip-card" role="listitem"
                        style="--area-color: {{ $color }}" aria-label="{{ $tema->titulo }} — {{ $textoMat }}. Explorar tema">
                        <div class="kawsay-flip-card-inner">
                            {{-- CARA FRONTAL --}}
                            <div class="kawsay-flip-card-front">
                                <div class="kawsay-flip-card-media {{ $tema->imagen ? '' : 'kawsay-flip-card-media--atenuada' }}">
                                    @if ($tema->imagen)
                                        <img src="{{ asset($tema->imagen) }}" alt="" loading="lazy" decoding="async">
                                    @else
                                        {{-- Sin imagen propia: la foto del área, atenuada, con el ícono del área encima --}}
                                        @if ($area->imagen)
                                            <img src="{{ asset($area->imagen) }}" alt="" loading="lazy" decoding="async">
                                        @endif
                                        <span class="kawsay-flip-card-media__icono" aria-hidden="true"><i class="fa {{ $area->icono ?: 'fa-leaf' }}"></i></span>
                                    @endif
                                    <span class="kawsay-card-count-badge">
                                        <i class="fa {{ $nMat === 0 ? 'fa-clock' : 'fa-folder-open' }}" aria-hidden="true"></i>
                                        <span>{{ $textoMat }}</span>
                                    </span>
                                </div>
                                <div class="kawsay-flip-card-foot">
                                    <h3 class="kawsay-card-title">{{ $tema->titulo }}</h3>
                                </div>
                            </div>

                            {{-- CARA TRASERA (VOLTEADA EN HOVER) --}}
                            <div class="kawsay-flip-card-back" aria-hidden="true">
                                <div class="kawsay-flip-card-back-body">
                                    <h3 class="kawsay-card-back-title">{{ $tema->titulo }}</h3>
                                    <p class="kawsay-card-back-desc">
                                        {{ \Illuminate\Support\Str::limit($tema->descripcion ?: 'Recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 220) }}
                                    </p>
                                    @if ($formatos->isNotEmpty())
                                        <span class="kawsay-card-back-chips">
                                            @foreach ($formatoInfo as $clave => $info)
                                                @if (($formatos[$clave] ?? 0) > 0)
                                                    @php $n = (int) $formatos[$clave]; @endphp
                                                    <span class="kawsay-card-back-chip"><i class="fa {{ $info['icono'] }}"></i>
                                                        {{ $n }} {{ $n === 1 ? $info['uno'] : $info['varios'] }}</span>
                                                @endif
                                            @endforeach
                                        </span>
                                    @else
                                        <span class="kawsay-card-back-badge"><i class="fa fa-clock"></i> <span>Materiales próximamente</span></span>
                                    @endif
                                    <span class="kawsay-card-back-btn">
                                        <span>Explorar</span>
                                        <i class="fa fa-arrow-right"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </a>
                @endforeach
            </div>
        @endif
    </div>
    </div>{{-- /.karea-pagina --}}

    @include('kawsay.partials.estilos')
    <script src="{{ asset('js/kawsay.js') }}?v={{ @filemtime(public_path('js/kawsay.js')) }}" defer></script>
@endsection
