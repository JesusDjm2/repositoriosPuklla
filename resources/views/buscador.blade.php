@extends('layouts.hub')
@section('titulo', '- Resultados de búsqueda')
@section('contenido')
    @php
        $CAP = 5;
        $hl = function (?string $text, string $q): string {
            $text = (string) ($text ?? '');
            if ($text === '' || $q === '') {
                return e($text);
            }
            $parts = preg_split('/(' . preg_quote($q, '/') . ')/iu', $text, -1, PREG_SPLIT_DELIM_CAPTURE);
            if ($parts === false || $parts === []) {
                return e($text);
            }
            $out = '';
            foreach ($parts as $i => $part) {
                $out .= $i % 2 === 1 ? '<mark class="buscador-hl">' . e($part) . '</mark>' : e($part);
            }
            return $out;
        };
    @endphp

    {{-- ═══ Encabezado plano: logo de vuelta al inicio, sin foto de fondo ═══ --}}
    <div class="buscador-topbar">
        <div class="buscador-topbar-inner">
            <a href="{{ route('hub') }}" class="buscador-topbar-logo-link" aria-label="Volver a la página de inicio">
                <img src="{{ asset('img/Asociacion-logo-rojo.png') }}" alt="Asociación Pukllasunchis"
                    class="buscador-topbar-logo">
            </a>

            <h1 class="buscador-topbar-title buscador-reveal">
                {{ $hasResults ? 'Resultados para' : 'Sin resultados para' }}
                <span class="buscador-topbar-query">“{{ $query }}”</span>
            </h1>

            @if ($hasResults)
                @php $totalGeneral = collect($resultadosPorProyecto)->sum('total'); @endphp
                <p class="buscador-topbar-summary buscador-reveal">
                    {{ number_format($totalGeneral) }} {{ $totalGeneral === 1 ? 'resultado' : 'resultados' }} en
                    {{ count($resultadosPorProyecto) }} {{ count($resultadosPorProyecto) === 1 ? 'proyecto' : 'proyectos' }}
                </p>
                {{-- Saltos rápidos a cada proyecto (con su cantidad) --}}
                <p class="buscador-topbar-proyectos buscador-reveal">
                    @foreach ($resultadosPorProyecto as $p)
                        <a href="#resultados-{{ $p['clave'] }}" class="buscador-proyecto-link"
                            data-target="resultados-{{ $p['clave'] }}">{{ $p['nombre'] }} ({{ number_format($p['total']) }})</a>{{ ! $loop->last ? ' · ' : '' }}
                    @endforeach
                </p>
            @endif

            <form action="{{ route('busqueda') }}" method="GET" role="search"
                class="buscador-refine-form mx-auto mt-3 buscador-reveal">
                <label for="buscadorRefineInput" class="visually-hidden">
                    {{ $hasResults ? 'Refinar búsqueda' : 'Buscar de nuevo' }}
                </label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa fa-search"></i></span>
                    <input type="search" id="buscadorRefineInput" name="query" class="form-control"
                        value="{{ $query }}"
                        placeholder="{{ $hasResults ? 'Refinar o buscar otro tema…' : 'Prueba con otras palabras…' }}"
                        minlength="3" maxlength="120" autocomplete="off" required>
                    <button class="btn" type="submit">Buscar</button>
                </div>
            </form>
        </div>
    </div>

    {{-- ═══ Resultados: un carrusel por proyecto (hasta 15) y al final "Ver los N resultados en…",
         que abre la búsqueda propia del proyecto con el mismo texto.
         Datos: EnlacesController::resultadosPorProyecto. Estilos: public/css/estilos.css (.bgen-*) ═══ --}}
    <div class="container mt-4 {{ $hasResults ? 'mb-5' : 'mb-0' }}" id="buscadorResultados">
        @foreach ($resultadosPorProyecto as $p)
            <section class="buscador-section bgen-proyecto bgen-proyecto--{{ $p['clave'] }}" id="resultados-{{ $p['clave'] }}"
                aria-labelledby="bgen-titulo-{{ $p['clave'] }}" data-bgen-carrusel>
                <header class="bgen-proyecto__head">
                    <span class="bgen-proyecto__icono" aria-hidden="true"><i class="fa {{ $p['icono'] }}"></i></span>
                    <div class="bgen-proyecto__texto">
                        <h2 class="bgen-proyecto__titulo" id="bgen-titulo-{{ $p['clave'] }}">{{ $p['nombre'] }}</h2>
                        <span class="bgen-proyecto__total">{{ number_format($p['total']) }} {{ $p['total'] === 1 ? 'resultado' : 'resultados' }}</span>
                    </div>
                    <div class="bgen-flechas" aria-hidden="true">
                        <button type="button" class="bgen-flecha" data-bgen-ant tabindex="-1" title="Anteriores"><i class="fa fa-chevron-left"></i></button>
                        <button type="button" class="bgen-flecha" data-bgen-sig tabindex="-1" title="Siguientes"><i class="fa fa-chevron-right"></i></button>
                    </div>
                </header>

                <ul class="bgen-pista" data-bgen-pista aria-labelledby="bgen-titulo-{{ $p['clave'] }}">
                    @foreach ($p['items'] as $r)
                        <li class="bgen-pista__item">
                            <a href="{{ $r['href'] ?: '#' }}" class="bgen-card"
                                @if ($r['externo'] && $r['href']) target="_blank" rel="noopener" @endif>
                                <span class="bgen-card__tipo"><i class="fa {{ $r['icono'] }}" aria-hidden="true"></i>{{ $r['tipo'] }}</span>
                                <span class="bgen-card__titulo">{!! $hl($r['titulo'], $query) !!}</span>
                                @if ($r['meta'])
                                    <span class="bgen-card__meta">{!! $hl($r['meta'], $query) !!}</span>
                                @endif
                                <span class="bgen-card__abrir">
                                    {{ $r['externo'] ? 'Abrir' : 'Ver' }}
                                    <i class="fa {{ $r['externo'] ? 'fa-external-link-alt' : 'fa-arrow-right' }}" aria-hidden="true"></i>
                                </span>
                            </a>
                        </li>
                    @endforeach
                    <li class="bgen-pista__item">
                        <a href="{{ $p['verMas'] }}" class="bgen-card bgen-card--vermas">
                            <span class="bgen-card__vermas-icono" aria-hidden="true"><i class="fa fa-search"></i></span>
                            <span class="bgen-card__vermas-texto">
                                @if ($p['total'] > $p['items']->count())
                                    Ver los {{ number_format($p['total']) }} resultados
                                @else
                                    Buscar «{{ $query }}»
                                @endif
                            </span>
                            <span class="bgen-card__vermas-sub">en {{ $p['nombre'] }}</span>
                            <i class="fa fa-arrow-right bgen-card__vermas-flecha" aria-hidden="true"></i>
                        </a>
                    </li>
                </ul>
            </section>
        @endforeach
    </div>
    <style>
        /* ── Encabezado plano (sin foto de fondo) ── */
        .buscador-topbar {
            background: #f7f4ef;
            border-bottom: 1px solid rgba(106, 3, 16, .08);
            padding: 2.25rem 1.25rem 1.75rem;
            text-align: center;
        }

        .buscador-topbar-inner {
            max-width: 640px;
            margin: 0 auto;
        }

        .buscador-topbar-logo-link {
            display: inline-block;
        }

        .buscador-topbar-logo {
            width: 130px;
            max-width: 45vw;
        }

        .buscador-topbar-title {
            font-family: "EB Garamond", Garamond, "Times New Roman", serif;
            font-weight: 700;
            color: #2a2520;
            font-size: clamp(1.35rem, 3.2vw, 1.85rem);
            margin: 1rem 0 .35rem;
        }

        .buscador-topbar-query {
            color: #6a0310;
        }

        .buscador-topbar-summary {
            color: #8a8278;
            font-size: .88rem;
            margin: 0;
        }

        .buscador-topbar-proyectos {
            color: #8a8278;
            font-size: .82rem;
            margin: .3rem 0 0;
        }

        .buscador-proyecto-link {
            color: #6a0310;
            font-weight: 600;
            text-decoration: underline;
            text-decoration-color: rgba(106, 3, 16, .35);
            text-underline-offset: 2px;
            transition: text-decoration-color .2s ease;
        }

        .buscador-proyecto-link:hover {
            text-decoration-color: rgba(106, 3, 16, .8);
        }

        /* ── Secciones compactas ── */
        .buscador-section {
            margin-top: 2.25rem;
        }

        .buscador-section:first-child {
            margin-top: 2rem;
        }

        .buscador-section-header {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: .5rem;
            margin-bottom: .65rem;
        }

        .buscador-section-title {
            font-size: 1.05rem;
            font-weight: 700;
            margin: 0;
            color: #2a2520;
        }

        /* Breve resalte al llegar a una sección desde la línea de proyectos */
        .buscador-section.is-highlighted {
            animation: buscador-section-flash 1.1s ease-out;
            border-radius: .75rem;
        }

        @keyframes buscador-section-flash {
            0% {
                box-shadow: inset 0 0 0 2px rgba(106, 3, 16, 0);
            }

            25% {
                box-shadow: inset 0 0 0 2px rgba(106, 3, 16, .25);
            }

            100% {
                box-shadow: inset 0 0 0 2px rgba(106, 3, 16, 0);
            }
        }

        /* Etiqueta "a qué proyecto pertenece" cada sección: link discreto a la
           vista propia de ese proyecto, en el color de marca. */
        .buscador-badge-proyecto {
            background: rgba(106, 3, 16, .07);
            color: #6a0310;
            border: 1px solid rgba(106, 3, 16, .22);
            font-weight: 600;
            font-size: .68rem;
            letter-spacing: .02em;
            padding: .3rem .65rem;
            border-radius: 999px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: .35rem;
            transition: background .2s ease, color .2s ease, border-color .2s ease;
        }

        .buscador-badge-proyecto i {
            font-size: .62rem;
            opacity: .75;
            transition: transform .2s ease;
        }

        .buscador-badge-proyecto:hover {
            background: #6a0310;
            color: #fff;
            border-color: #6a0310;
            text-decoration: none;
        }

        .buscador-badge-proyecto:hover i {
            transform: translateX(2px);
        }

        /* Fila compacta de resultado */
        .buscador-row-list {
            display: flex;
            flex-direction: column;
            gap: .4rem;
        }

        .buscador-row {
            display: flex;
            align-items: center;
            gap: .75rem;
            padding: .55rem .8rem;
            border-radius: .6rem;
            background: #fff;
            border: 1px solid rgba(0, 0, 0, .06);
            text-decoration: none;
            color: inherit;
            transition: background .15s ease, border-color .15s ease, transform .15s ease;
        }

        .buscador-row:hover {
            background: rgba(106, 3, 16, .04);
            border-color: rgba(106, 3, 16, .18);
            text-decoration: none;
            color: inherit;
            transform: translateX(2px);
        }

        .buscador-row--nolink {
            cursor: default;
            pointer-events: none;
        }

        .buscador-row-icon {
            flex-shrink: 0;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: color-mix(in srgb, var(--row-icon-color, #6a0310) 12%, white);
            color: var(--row-icon-color, #6a0310);
            font-size: .78rem;
        }

        .buscador-row-body {
            min-width: 0;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: .05rem;
        }

        .buscador-row-title {
            font-weight: 600;
            font-size: .86rem;
            color: #2a2520;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .buscador-row-meta {
            font-size: .74rem;
            color: #8a8278;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .buscador-row-arrow {
            flex-shrink: 0;
            font-size: .66rem;
            color: #b8a898;
            transition: transform .15s ease;
        }

        .buscador-row:hover .buscador-row-arrow {
            transform: translateX(3px);
            color: #6a0310;
        }

        .buscador-vermas {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            font-size: .78rem;
            font-weight: 600;
            color: #6a0310;
            text-decoration: none;
            padding: .5rem 0 0;
        }

        .buscador-vermas:hover {
            text-decoration: underline;
            color: #6a0310;
        }

        .buscador-vermas i {
            font-size: .65rem;
            transition: transform .15s ease;
        }

        .buscador-vermas:hover i {
            transform: translateX(3px);
        }

        /* Resaltado de coincidencia */
        .buscador-hl {
            background: #fde68a;
            color: #1e293b;
            border-radius: 3px;
            padding: 0 2px;
            font-weight: 700;
            font-style: normal;
        }

        @media (max-width: 575.98px) {
            .buscador-topbar {
                padding: 1.75rem 1rem 1.4rem;
            }

            .buscador-row-title,
            .buscador-row-meta {
                white-space: normal;
            }
        }
    </style>

    <script>
        (function() {
            var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

            function revealFallback() {
                document.querySelectorAll('.buscador-reveal').forEach(function(el) {
                    el.style.opacity = 1;
                });
            }

            function animate() {
                if (typeof gsap === 'undefined') {
                    revealFallback();
                    return;
                }
                // Cada elemento recibe UN solo tween: las secciones también llevan .buscador-reveal y,
                // con dos from() encima, el segundo tomaba opacity:0 como valor final y las dejaba invisibles.
                gsap.from('.buscador-topbar .buscador-reveal', {
                    opacity: 0,
                    y: 16,
                    duration: 0.5,
                    stagger: 0.08,
                    ease: 'power2.out'
                });
                gsap.from('.buscador-section', {
                    opacity: 0,
                    y: 14,
                    duration: 0.4,
                    stagger: 0.06,
                    delay: 0.15,
                    ease: 'power2.out'
                });
            }

            if (reduceMotion) {
                revealFallback();
            } else if (typeof gsap !== 'undefined') {
                animate();
            } else {
                var script = document.createElement('script');
                script.src = 'https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js';
                script.onload = animate;
                script.onerror = revealFallback;
                document.head.appendChild(script);
            }

            // ── Link sutil "En: [proyecto]": scroll suave + breve resalte ──
            // (esta vista no tiene nav fijo, así que solo un pequeño respiro)
            document.querySelectorAll('.buscador-proyecto-link').forEach(function(link) {
                link.addEventListener('click', function(e) {
                    var target = document.getElementById(link.getAttribute('data-target'));
                    if (!target) return;
                    e.preventDefault();

                    var y = target.getBoundingClientRect().top + window.pageYOffset - 20;
                    window.scrollTo({
                        top: Math.max(y, 0),
                        behavior: reduceMotion ? 'auto' : 'smooth'
                    });

                    target.classList.remove('is-highlighted');
                    void target.offsetWidth; // reinicia la animación CSS si ya se había mostrado
                    target.classList.add('is-highlighted');
                });
            });
        })();
    </script>

<script>
    /* Carruseles del buscador general (uno por proyecto): flechas con mouse, deslizar en celular. */
    (function () {
        document.querySelectorAll('[data-bgen-carrusel]').forEach(function (raiz) {
            var pista = raiz.querySelector('[data-bgen-pista]');
            var ant = raiz.querySelector('[data-bgen-ant]');
            var sig = raiz.querySelector('[data-bgen-sig]');
            if (!pista || !ant || !sig) return;
            var mover = function (dir) {
                var reducido = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
                pista.scrollBy({ left: dir * pista.clientWidth * 0.9, behavior: reducido ? 'auto' : 'smooth' });
            };
            var actualizar = function () {
                ant.disabled = pista.scrollLeft <= 2;
                sig.disabled = pista.scrollLeft >= pista.scrollWidth - pista.clientWidth - 2;
            };
            ant.addEventListener('click', function () { mover(-1); });
            sig.addEventListener('click', function () { mover(1); });
            pista.addEventListener('scroll', function () { window.requestAnimationFrame(actualizar); }, { passive: true });
            window.addEventListener('resize', actualizar);
            actualizar();
        });
    })();
</script>
@endsection
