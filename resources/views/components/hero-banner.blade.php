{{-- compacto: una sola banda baja (título + contadores + acciones en una fila) para paneles de trabajo --}}
@props(['titulo', 'subtitulo' => null, 'icono' => 'fa-th-large', 'color' => null, 'eyebrow' => null, 'compacto' => false])

<div class="hero-banner @if ($color) hero-banner--{{ $color }} @endif @if ($compacto) hero-banner--compacto @endif" data-animate-hero>
    <div class="hero-banner__decor" aria-hidden="true"></div>
    <div class="hero-banner__row">
        <div class="hero-banner__content">
            @if ($eyebrow)
                <div class="hero-banner__eyebrow">
                    <i class="fa {{ $icono }}"></i> {{ $eyebrow }}
                </div>
            @endif
            <h1 class="hero-banner__title">{{ $titulo }}</h1>
            @if ($subtitulo)
                <p class="hero-banner__subtitle">{{ $subtitulo }}</p>
            @endif
            @isset($stats)
                <div class="hero-banner__stats" data-animate-stagger>
                    {{ $stats }}
                </div>
            @endisset
        </div>
        @isset($actions)
            <div class="hero-banner__actions">
                {{ $actions }}
            </div>
        @endisset
    </div>
</div>
