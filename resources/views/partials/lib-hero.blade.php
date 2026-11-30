{{--
    Hero unificado del sistema "lib-*": misma altura, misma animación
    (parallax + reveal con GSAP/ScrollTrigger) y misma estructura para
    cualquier vista de listado o detalle, sin importar el proyecto
    (Escuela, Kawsay, Radio, Sisipedia). Las páginas de inicio de cada
    proyecto (eesppukllasunchis, kawsay, welcome) tienen su propio hero
    "rico" (logo + buscador + accesos) y no usan este parcial.

    La vista que lo incluye debe cargar gsap + ScrollTrigger antes de
    este include (@section('estilos') con los <script> del CDN), igual
    que ya hace resources/views/libros/lista.blade.php.

    Variables:
    - $heroBg         (string)          ruta de la imagen de fondo (asset())
    - $heroBgAlt      (string)          alt de la imagen
    - $heroEyebrow    (string)          texto pequeño sobre el título
    - $heroTitle      (string)          título principal
    - $heroTitleSmall (bool, opcional)  usa el tamaño reducido (para nombres de categoría/registro)
    - $heroMeta       (array, opcional) [['icon' => 'fa-book-open', 'text' => '12 textos'], ...]
    - $heroCta        (array|null, opcional) ['href' => ..., 'icon' => ..., 'label' => ...]
    - $heroCompact    (bool, opcional)  hero bajo para páginas de uso (listados, un aporte):
                          el contenido aparece sin tener que deslizar una pantalla entera.
    - $heroSearchRoute (string|null, opcional) URL de un buscador simple en el hero (ej. la
                          búsqueda propia de Kawsay); $heroSearchPlaceholder su texto de ayuda.
    - $heroSearchName  (string, opcional) nombre del campo: 'query' (Kawsay, por defecto) o 'q' (Sisipedia).
    - $heroFormatButtons (bool, opcional) buscador + accesos por formato (Audios/PDF/
                          Imágenes/Videos) + link al árbol completo, igual que en el
                          hero de /repositorio/sisipedia (welcome.blade.php). Uso
                          exclusivo de las vistas públicas de Sisipedia — no activar
                          en el resto de proyectos (Biblioteca/Kawsay/Radio-canciones)
                          que también usan este parcial.
--}}
@php
    $heroTitleSmall = $heroTitleSmall ?? false;
    $heroMeta = $heroMeta ?? [];
    $heroCta = $heroCta ?? null;
    $heroFormatButtons = $heroFormatButtons ?? false;
    $heroSearchRoute = $heroSearchRoute ?? null;
    $heroCompact = $heroCompact ?? false;
    $heroSearchName = $heroSearchName ?? 'query';

    // Celulares: si junto a la imagen .webp existe su versión "-960.webp", el
    // navegador baja esa (≈100 KB) en vez de la de escritorio. Se generan juntas.
    $heroBgMovil = null;
    if (str_ends_with($heroBg, '.webp')) {
        $movil = preg_replace('/\.webp$/', '-960.webp', $heroBg);
        $relativa = ltrim(str_replace(rtrim(asset(''), '/'), '', $movil), '/');
        $heroBgMovil = is_file(public_path($relativa)) ? $movil : null;
    }
@endphp
<div class="lib-hero {{ $heroFormatButtons ? 'lib-hero--formats' : '' }} {{ $heroCompact ? 'lib-hero--compact' : '' }}">
    <img src="{{ $heroBg }}" alt="{{ $heroBgAlt }}" class="lib-hero__bg" loading="eager" fetchpriority="high" decoding="async"
        @if ($heroBgMovil) srcset="{{ $heroBgMovil }} 960w, {{ $heroBg }} 1600w" sizes="100vw" @endif>
    <div class="lib-hero__overlay"></div>
    <div class="lib-hero__content">
        <p class="lib-hero__eyebrow">{{ $heroEyebrow }}</p>
        <h1 class="lib-hero__title {{ $heroTitleSmall ? 'lib-hero__title--cat' : '' }}">{{ $heroTitle }}</h1>
        <div class="lib-hero__divider"></div>
        @if (count($heroMeta))
            <div class="lib-hero__meta">
                @foreach ($heroMeta as $item)
                    <span><i class="fa {{ $item['icon'] }}"></i> {{ $item['text'] }}</span>
                @endforeach
            </div>
        @endif
        @if ($heroSearchRoute && ! $heroFormatButtons)
            <form action="{{ $heroSearchRoute }}" method="GET" role="search" class="sisipedia-hero-search kawsay-hero-search mx-auto mt-3">
                <div class="input-group shadow">
                    <span class="input-group-text bg-white"><i class="fa fa-search"></i></span>
                    <input type="search" name="{{ $heroSearchName }}" class="form-control" aria-label="Buscar"
                        placeholder="{{ $heroSearchPlaceholder ?? 'Buscar...' }}" value="{{ request($heroSearchName) }}"
                        minlength="{{ $heroSearchName === 'q' ? 2 : 3 }}" maxlength="120" autocomplete="off" required>
                    <button class="btn fw-semibold px-4 text-white" type="submit">Buscar</button>
                </div>
            </form>
        @endif
        @if ($heroFormatButtons)
            {{-- Busca solo dentro de Sisipedia (BusquedaController). La búsqueda global de
                 toda la Asociación es la del pie de página (route('busqueda')). --}}
            <form action="{{ route('sisipedia.buscar') }}" method="GET" role="search" class="sisipedia-hero-search mx-auto mt-3">
                <div class="input-group shadow">
                    <span class="input-group-text bg-white">
                        <i class="fa fa-search"></i>
                    </span>
                    <input type="search" name="q" class="form-control" aria-label="Buscar en Sisipedia" data-sisi-suggest
                        placeholder="Busca un tema: plantas medicinales, fiestas, tejido..." value="{{ request('q') }}"
                        minlength="2" maxlength="120" autocomplete="off" required>
                    <button class="btn fw-semibold px-4 text-white" type="submit">
                        Buscar
                    </button>
                </div>
            </form>

            <p class="sisipedia-hero-formats-label">O explora por formato</p>
            <div class="sisipedia-hero-formats">
                <a href="{{ route('public.sisi', ['tipo' => 'audio']) }}"
                    class="sisipedia-hero-format-btn sisipedia-hero-format-btn--audio">
                    <i class="fa fa-music"></i>Audios
                </a>
                <a href="{{ route('public.sisi', ['tipo' => 'pdf']) }}"
                    class="sisipedia-hero-format-btn sisipedia-hero-format-btn--pdf">
                    <i class="fa fa-file-pdf"></i>PDF
                </a>
                <a href="{{ route('public.sisi', ['tipo' => 'imagen']) }}"
                    class="sisipedia-hero-format-btn sisipedia-hero-format-btn--imagen">
                    <i class="fa fa-image"></i>Imágenes
                </a>
                <a href="{{ route('public.sisi', ['tipo' => 'video']) }}"
                    class="sisipedia-hero-format-btn sisipedia-hero-format-btn--video">
                    <i class="fa fa-video"></i>Videos
                </a>
            </div>

            <a href="{{ route('public.sisi') }}" class="sisipedia-hero-explore-link">
                <i class="fa fa-sitemap me-1"></i>Ver el árbol completo de registros
            </a>
            @include('sisichakuna.partials.buscar-sugerencias')
        @endif
        @if ($heroCta)
            <div class="lib-hero__cta-wrap">
                <a href="{{ $heroCta['href'] }}" class="lib-hero__cta">
                    <i class="fa {{ $heroCta['icon'] ?? 'fa-arrow-right' }}" aria-hidden="true"></i> {{ $heroCta['label'] }}
                    <i class="fa fa-arrow-right lib-hero__cta-arrow" aria-hidden="true"></i>
                </a>
            </div>
        @endif
    </div>
</div>

<script>
    (function() {
        function initHero() {
            if (typeof gsap === 'undefined') return;

            if (typeof ScrollTrigger !== 'undefined') {
                gsap.registerPlugin(ScrollTrigger);
                gsap.to('.lib-hero__bg', {
                    yPercent: -15,
                    ease: 'none',
                    scrollTrigger: {
                        trigger: '.lib-hero',
                        start: 'top top',
                        end: 'bottom top',
                        scrub: true
                    }
                });
            }

            // El texto es visible por defecto (estilos.css): si GSAP no carga o falla,
            // el título igual se lee. Aquí solo se anima DESDE invisible.
            if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
            gsap.timeline({ defaults: { ease: 'power3.out' } })
                .from('.lib-hero__eyebrow', { opacity: 0, y: 24, duration: .8 }, .15)
                .from('.lib-hero__title', { opacity: 0, y: 32, duration: .9 }, .3)
                .from('.lib-hero__divider', { width: 0, duration: .55 }, .65)
                .from('.lib-hero__meta', { opacity: 0, y: 18, duration: .6 }, .8)
                .from('.lib-hero__cta-wrap', { opacity: 0, y: 14, duration: .5 }, .95);
        }

        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', initHero);
        } else {
            initHero();
        }
    })();
</script>
