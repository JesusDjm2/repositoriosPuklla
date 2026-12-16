@extends('layouts.padre')
@section('titulo', '- Biblioteca virtual')

@section('estilos')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/Flip.min.js"></script>
@endsection

@section('contenido')

    {{-- ===== HERO ===== --}}
    @include('partials.lib-hero', [
        'heroBg' => asset('img/fondo/tramites-2026.webp'),
        'heroBgAlt' => 'Biblioteca Pukllasunchis',
        'heroEyebrow' => 'ESPP Pukllasunchis',
        'heroTitle' => 'Biblioteca Virtual',
        'heroMeta' => [
            ['icon' => 'fa-book-open', 'text' => $libros->count() . ' textos recientes'],
            ['icon' => 'fa-layer-group', 'text' => $secciones->count() . ' secciones'],
        ],
        'heroCta' => ['href' => route('catalogo-fisico'), 'icon' => 'fa-book', 'label' => 'Ver Biblioteca Física'],
    ])

    {{-- FAB: siempre visible en mobile, oculto cuando el sidebar está en pantalla --}}
    <button id="lib-sidebar-fab" class="lib-sidebar-fab" aria-label="Ver secciones">
        <i class="fa fa-layer-group"></i> Secciones
    </button>

    {{-- ===== BODY ===== --}}
    <div class="container py-4 py-lg-5">
        <div class="row g-4">

            {{-- Sidebar: order-2 en mobile (content va primero) --}}
            <div class="col-lg-4 order-2 order-lg-1">
                <aside class="lib-sidebar" id="lib-sidebar">
                    <h4 class="lib-sidebar__title">
                        <i class="fa fa-layer-group"></i> Secciones
                    </h4>
                    @foreach ($secciones as $seccion)
                        @php $totalLibros = $seccion->categorias->sum('libros_count'); @endphp
                        <div class="lib-sidebar__section">
                            <button type="button" class="lib-sidebar__section-btn">
                                <span class="lib-sidebar__section-name">{{ $seccion->nombre }}</span>
                                <span class="lib-sidebar__meta">
                                    <span class="sidebar-badge sidebar-badge-cat"
                                        title="{{ $seccion->categorias_count }} categorías">
                                        {{ $seccion->categorias_count }}
                                    </span>
                                    <span class="sidebar-badge sidebar-badge-book" title="{{ $totalLibros }} textos">
                                        {{ $totalLibros }}
                                    </span>
                                </span>
                                <span class="lib-sidebar__chevron">▼</span>
                            </button>
                            <div class="lib-sidebar__submenu">
                                @foreach ($seccion->categorias as $cat)
                                    <a href="{{ route('categorias.show', $cat->url) }}" class="lib-sidebar__cat-link">
                                        <span class="lib-sidebar__cat-name">{{ $cat->nombre }}</span>
                                        <span class="lib-sidebar__cat-count">{{ $cat->libros_count }}</span>
                                    </a>
                                @endforeach
                            </div>
                        </div>
                    @endforeach
                </aside>
            </div>

            {{-- Content: order-1 en mobile --}}
            <div class="col-lg-8 order-1 order-lg-2">

                {{-- Heading --}}
                <div class="lib-content-head">
                    @if (! empty($q))
                        {{-- Llegó desde el buscador general ("Ver los N resultados en EESP") --}}
                        <h2 class="lib-content-head__title">Resultados para «{{ $q }}»</h2>
                        <p class="lib-content-head__sub">
                            {{ $libros->count() }} {{ $libros->count() === 1 ? 'texto encontrado' : 'textos encontrados' }} ·
                            <a href="{{ route('libros') }}">Ver todos los textos</a>
                        </p>
                    @else
                        <h2 class="lib-content-head__title">Últimas publicaciones</h2>
                        <p class="lib-content-head__sub">Mostrando los {{ $libros->count() }} textos más recientes</p>
                    @endif
                </div>

                {{-- Controls --}}
                <div class="lib-controls">
                    <div class="lib-search">
                        <i class="fa fa-search lib-search__icon"></i>
                        <input type="text" id="search-input" class="lib-search__input" placeholder=""
                            aria-label="Buscar por título o autor">
                    </div>
                    <div class="lib-sort-btns">
                        <button type="button" class="lib-sort-btn" onclick="ordenarPor('nombre', this)">
                            <i class="fa fa-font"></i> Título A–Z
                        </button>
                        <button type="button" class="lib-sort-btn" onclick="ordenarPor('autor', this)">
                            <i class="fa fa-user"></i> Autor A–Z
                        </button>
                    </div>
                </div>

                {{-- Grid de libros --}}
                <div id="contenedorLibros" class="row g-3">
                    @foreach ($libros as $libro)
                        @php
                            $urlVistaPrevia = "https://drive.google.com/thumbnail?id={$libro->identificador}&sz=w600";
                        @endphp
                        <div class="col-6 col-md-4 lib-book-col" data-nombre="{{ $libro->nombre }}"
                            data-autor="{{ $libro->autor }}">
                            <div class="lib-book-card">
                                <div class="lib-book-card__cover">
                                    <img src="{{ $urlVistaPrevia }}" alt="{{ $libro->nombre }}" loading="lazy">
                                    <div class="lib-book-card__overlay">
                                        <button type="button" class="lib-book-card__btn"
                                            onclick="abrirVistaPreviaLibro({{ \Illuminate\Support\Js::from($libro->identificador) }}, {{ \Illuminate\Support\Js::from($libro->nombre) }})">
                                            <i class="fa fa-eye"></i> Vista previa
                                        </button>
                                    </div>
                                </div>
                                <div class="lib-book-card__info">
                                    <h3 class="lib-book-card__title" title="{{ $libro->nombre }}">{{ $libro->nombre }}</h3>
                                    <p class="lib-book-card__author">
                                        <i class="fa fa-user"></i> {{ $libro->autor }}
                                    </p>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>

            </div>{{-- /col content --}}
        </div>{{-- /row --}}
    </div>{{-- /container --}}

    <script>
        (function() {
            gsap.registerPlugin(ScrollTrigger, Flip);

            /* ---- Hero: parallax + reveal (ver partials/lib-hero.blade.php) ---- */

            /* ---- Cards scroll-reveal (solo y, sin opacity para evitar transparencias) ---- */
            gsap.from('.lib-book-col', {
                y: 28,
                duration: .45,
                stagger: .05,
                ease: 'power2.out',
                scrollTrigger: {
                    trigger: '#contenedorLibros',
                    start: 'top 88%',
                    once: true
                }
            });

            /* ---- Sidebar accordion (GSAP height) ---- */
            document.querySelectorAll('.lib-sidebar__section-btn').forEach(btn => {
                const sub = btn.nextElementSibling;
                gsap.set(sub, {
                    height: 0,
                    overflow: 'hidden'
                });

                btn.addEventListener('click', () => {
                    const isOpen = btn.classList.toggle('is-open');
                    gsap.to(sub, {
                        height: isOpen ? 'auto' : 0,
                        duration: isOpen ? .38 : .26,
                        ease: isOpen ? 'power2.out' : 'power2.in'
                    });
                });
            });

            /* ---- Search ---- */
            function norm(s) {
                return s.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase();
            }
            document.getElementById('search-input').addEventListener('input', function() {
                const q = norm(this.value.trim());
                document.querySelectorAll('.lib-book-col').forEach(col => {
                    const hit = norm(col.dataset.nombre).includes(q) ||
                        norm(col.dataset.autor).includes(q);
                    col.classList.toggle('hidden', !hit);
                });
            });

            /* ---- Typewriter placeholder ---- */
            const inp = document.getElementById('search-input');
            const texts = ['Educación intercultural bilingüe...', 'Metodología Montessori...',
                'El docente como educador...'
            ];
            let ti = 0,
                ci = 0;

            function typeOn() {
                if (ci < texts[ti].length) {
                    inp.placeholder += texts[ti][ci++];
                    setTimeout(typeOn, 90);
                } else setTimeout(typeOff, 2200);
            }

            function typeOff() {
                if (ci > 0) {
                    inp.placeholder = inp.placeholder.slice(0, --ci);
                    setTimeout(typeOff, 42);
                } else {
                    ti = (ti + 1) % texts.length;
                    setTimeout(typeOn, 500);
                }
            }
            setTimeout(typeOn, 900);

            /* ---- FAB: scroll al sidebar, se oculta cuando sidebar es visible ---- */
            const fab = document.getElementById('lib-sidebar-fab');
            const sidebar = document.getElementById('lib-sidebar');
            if (fab && sidebar) {
                fab.addEventListener('click', () =>
                    sidebar.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    })
                );
                new IntersectionObserver(([e]) => {
                    if (e.isIntersecting) {
                        gsap.to(fab, {
                            y: 70,
                            opacity: 0,
                            duration: .28,
                            ease: 'power2.in',
                            onComplete: () => {
                                fab.style.pointerEvents = 'none';
                            }
                        });
                    } else {
                        fab.style.pointerEvents = 'auto';
                        gsap.to(fab, {
                            y: 0,
                            opacity: 1,
                            duration: .35,
                            ease: 'power2.out'
                        });
                    }
                }, {
                    threshold: 0.15
                }).observe(sidebar);
            }

            /* ---- Sort with GSAP Flip ---- */
            const ordenActual = {
                nombre: 'asc',
                autor: 'asc'
            };
            window.ordenarPor = function(campo, btn) {
                const wrap = document.getElementById('contenedorLibros');
                const cards = Array.from(wrap.querySelectorAll('.lib-book-col'));
                const state = Flip.getState(cards);
                const orden = ordenActual[campo];

                cards.sort((a, b) => {
                    const vA = a.dataset[campo].toLowerCase();
                    const vB = b.dataset[campo].toLowerCase();
                    return orden === 'asc' ?
                        vA.localeCompare(vB, 'es') :
                        vB.localeCompare(vA, 'es');
                });
                cards.forEach(c => wrap.appendChild(c));

                Flip.from(state, {
                    duration: .48,
                    ease: 'power2.inOut',
                    stagger: .025
                });
                ordenActual[campo] = orden === 'asc' ? 'desc' : 'asc';

                document.querySelectorAll('.lib-sort-btn').forEach(b => b.classList.remove('active'));
                if (btn) btn.classList.add('active');
            };
        })();
    </script>

@endsection
