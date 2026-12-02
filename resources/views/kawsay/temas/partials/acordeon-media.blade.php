{{-- Acordeón inline para Videos y Galería fotográfica justo debajo de los íconos de materiales.
     Requiere: $videos, $fotos, $verTodoVideos (string|null). --}}
@php
    $videosJs = $videos->map(fn ($v) => [
        'titulo' => $v->titulo,
        'desc' => $v->descripcion,
        'yt' => $v->esYoutube() ? $v->youtube_id : null,
        'src' => $v->esYoutube() ? null : route('kawsay.archivo.video.stream', $v),
        'poster' => $v->miniaturaUrl(960),
        'mini' => $v->miniaturaUrl(320),
        'ver' => $v->getUrl(),
        'fuente' => $v->esYoutube() ? 'YouTube' : 'Drive',
        'vista' => route('kawsay.archivo.vista', $v),
    ])->values();
@endphp

<div class="ktema-acordeon" id="ktemaAcordeon">
    @if ($videos->isNotEmpty())
        <section class="ktema-acc-panel" id="ktema-acordeon-video" data-ktema-panel="video" aria-labelledby="ktema-acc-video-titulo" hidden>
            <div class="ktema-acc-panel__inner">
                <div class="ktema-acc-card" style="--acc-color: {{ $tiposContenido['video']['color'] ?? '#dc2626' }}">
                    <header class="ktema-acc-head">
                        <div class="ktema-acc-head__left">
                            <span class="ktema-acc-badge"><i class="fa fa-play-circle" aria-hidden="true"></i></span>
                            <div>
                                <h3 class="ktema-acc-title" id="ktema-acc-video-titulo">{{ $tiposContenido['video']['label'] ?? 'Videos' }}</h3>
                                <p class="ktema-acc-sub">{{ $videos->count() }} {{ $videos->count() === 1 ? 'video disponible' : 'videos disponibles' }}</p>
                            </div>
                        </div>
                        <div class="ktema-acc-actions">
                            @if ($verTodoVideos)
                                <a href="{{ $verTodoVideos }}" class="ktema-acc-action" title="Ver todos los archivos de Videos">
                                    <i class="fa fa-th-large" aria-hidden="true"></i> <span>Ver todo</span>
                                </a>
                            @endif
                            <a id="ktemaVidAbrir" href="#" target="_blank" rel="noopener" class="ktema-acc-action" title="Abrir video en una pestaña nueva">
                                <i class="fa fa-external-link-alt" aria-hidden="true"></i> <span>Nueva pestaña</span>
                            </a>
                            <button type="button" class="ktema-acc-close" data-ktema-acordeon-cerrar aria-label="Cerrar videos">
                                <i class="fa fa-times" aria-hidden="true"></i>
                            </button>
                        </div>
                    </header>

                    <div class="ktema-vid-layout {{ $videos->count() === 1 ? 'ktema-vid-layout--solo' : '' }}">
                        <div class="ktema-vid-stage">
                            <div class="ktema-vid-player" id="ktemaVidPlayer"></div>
                            <div class="ktema-vid-meta">
                                <div class="ktema-vid-meta__top">
                                    <h4 class="ktema-vid-titulo" id="ktemaVidTitulo"></h4>
                                    <span class="ktema-vid-fuente" id="ktemaVidFuente"></span>
                                </div>
                                <p class="ktema-vid-desc" id="ktemaVidDesc" hidden></p>
                            </div>
                        </div>

                        @if ($videos->count() > 1)
                            <div class="ktema-vid-lista" id="ktemaVidLista" role="tablist" aria-label="Lista de videos"></div>
                        @endif
                    </div>
                </div>
            </div>
        </section>
    @endif

    @if ($fotos->isNotEmpty())
        <section class="ktema-acc-panel" id="ktema-acordeon-galeria" data-ktema-panel="galeria" aria-labelledby="ktema-acc-galeria-titulo" hidden>
            <div class="ktema-acc-panel__inner">
                <div class="ktema-acc-card" style="--acc-color: {{ $tiposContenido['galeria']['color'] ?? '#db2777' }}">
                    <header class="ktema-acc-head">
                        <div class="ktema-acc-head__left">
                            <span class="ktema-acc-badge"><i class="fa fa-camera" aria-hidden="true"></i></span>
                            <div>
                                <h3 class="ktema-acc-title" id="ktema-acc-galeria-titulo">{{ $tiposContenido['galeria']['label'] ?? 'Galería fotográfica' }}</h3>
                                <p class="ktema-acc-sub">{{ $fotos->count() }} {{ $fotos->count() === 1 ? 'fotografía' : 'fotografías' }} · Haz clic en una imagen para ampliarla</p>
                            </div>
                        </div>
                        <div class="ktema-acc-actions">
                            <button type="button" class="ktema-acc-close" data-ktema-acordeon-cerrar aria-label="Cerrar galería">
                                <i class="fa fa-times" aria-hidden="true"></i>
                            </button>
                        </div>
                    </header>

                    <div class="ktema-gal-grid" role="list">
                        @foreach ($fotos as $foto)
                            <button type="button" class="ktema-gal-item" role="listitem"
                                data-kvis-indice="{{ $loop->index }}"
                                aria-label="Ampliar {{ $foto->titulo }}">
                                <span class="ktema-gal-thumb">
                                    <img src="{{ \App\Services\GoogleDriveService::getThumbnailUrl($foto->drive_id, 640) }}"
                                        alt="{{ $foto->titulo }}" loading="lazy" decoding="async">
                                    <span class="ktema-gal-zoom" aria-hidden="true"><i class="fa fa-expand"></i></span>
                                </span>
                                <span class="ktema-gal-caption">{{ $foto->titulo }}</span>
                            </button>
                        @endforeach
                    </div>
                </div>
            </div>
        </section>
    @endif
</div>

<script>
    (function () {
        var acordeon = document.getElementById('ktemaAcordeon');
        if (!acordeon) return;

        var botones = document.querySelectorAll('[data-ktema-acordeon-btn]');
        var paneles = acordeon.querySelectorAll('[data-ktema-panel]');
        var videos = @json($videosJs);
        var player = document.getElementById('ktemaVidPlayer');
        var tituloEl = document.getElementById('ktemaVidTitulo');
        var fuenteEl = document.getElementById('ktemaVidFuente');
        var descEl = document.getElementById('ktemaVidDesc');
        var abrirEl = document.getElementById('ktemaVidAbrir');
        var listaEl = document.getElementById('ktemaVidLista');
        var videoActual = 0;
        var vistasRegistradas = {};
        var panelAbierto = null;

        function detenerVideo() {
            if (player) player.innerHTML = '';
        }

        function renderListaVideos() {
            if (!listaEl || !videos.length) return;
            listaEl.innerHTML = '';
            videos.forEach(function (v, idx) {
                var btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'ktema-vid-item' + (idx === videoActual ? ' is-activo' : '');
                btn.setAttribute('role', 'tab');
                btn.setAttribute('aria-selected', idx === videoActual ? 'true' : 'false');
                btn.innerHTML =
                    '<span class="ktema-vid-item__thumb">' +
                        (v.mini ? '<img src="' + v.mini + '" alt="" loading="lazy">' : '') +
                        '<i class="fa fa-play" aria-hidden="true"></i>' +
                    '</span>' +
                    '<span class="ktema-vid-item__info">' +
                        '<span class="ktema-vid-item__num">Video ' + (idx + 1) + '</span>' +
                        '<span class="ktema-vid-item__tit"></span>' +
                    '</span>';
                btn.querySelector('.ktema-vid-item__tit').textContent = v.titulo;
                btn.addEventListener('click', function () { cargarVideo(idx); });
                listaEl.appendChild(btn);
            });
        }

        function cargarVideo(idx) {
            if (!videos.length || !player) return;
            videoActual = idx;
            var v = videos[idx];

            detenerVideo();
            if (v.yt) {
                var ifr = document.createElement('iframe');
                ifr.src = 'https://www.youtube-nocookie.com/embed/' + encodeURIComponent(v.yt) + '?rel=0&modestbranding=1';
                ifr.title = v.titulo;
                ifr.allow = 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share';
                ifr.allowFullscreen = true;
                player.appendChild(ifr);
            } else if (v.src) {
                var vid = document.createElement('video');
                vid.src = v.src;
                if (v.poster) vid.poster = v.poster;
                vid.controls = true;
                vid.playsInline = true;
                vid.preload = 'metadata';
                player.appendChild(vid);
            }

            if (tituloEl) tituloEl.textContent = v.titulo;
            if (fuenteEl) fuenteEl.textContent = v.fuente || '';
            if (descEl) {
                descEl.textContent = v.desc || '';
                descEl.hidden = !v.desc;
            }
            if (abrirEl) abrirEl.href = v.ver || '#';

            if (listaEl) {
                listaEl.querySelectorAll('.ktema-vid-item').forEach(function (el, i) {
                    el.classList.toggle('is-activo', i === idx);
                    el.setAttribute('aria-selected', i === idx ? 'true' : 'false');
                });
            }

            if (v.vista && !vistasRegistradas[idx]) {
                vistasRegistradas[idx] = true;
                fetch(v.vista, { method: 'POST', headers: { 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': '{{ csrf_token() }}' } }).catch(function () {});
            }
        }

        function cerrarTodos() {
            detenerVideo();
            panelAbierto = null;
            botones.forEach(function (b) {
                b.classList.remove('is-abierto');
                b.setAttribute('aria-expanded', 'false');
            });
            paneles.forEach(function (p) {
                p.classList.remove('is-abierto');
                setTimeout(function () {
                    if (!p.classList.contains('is-abierto')) p.hidden = true;
                }, 260);
            });
        }

        function abrirPanel(tipo) {
            if (panelAbierto === tipo) {
                cerrarTodos();
                return;
            }

            detenerVideo();
            panelAbierto = tipo;

            botones.forEach(function (b) {
                var activo = b.getAttribute('data-ktema-acordeon-btn') === tipo;
                b.classList.toggle('is-abierto', activo);
                b.setAttribute('aria-expanded', activo ? 'true' : 'false');
            });

            var objetivo = null;
            paneles.forEach(function (p) {
                var es = p.getAttribute('data-ktema-panel') === tipo;
                if (es) {
                    p.hidden = false;
                    objetivo = p;
                    requestAnimationFrame(function () {
                        p.classList.add('is-abierto');
                    });
                } else {
                    p.classList.remove('is-abierto');
                    p.hidden = true;
                }
            });

            if (tipo === 'video' && videos.length) {
                renderListaVideos();
                cargarVideo(videoActual);
            }

            if (objetivo) {
                setTimeout(function () {
                    objetivo.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                }, 60);
            }
        }

        botones.forEach(function (btn) {
            btn.addEventListener('click', function () {
                abrirPanel(btn.getAttribute('data-ktema-acordeon-btn'));
            });
        });

        acordeon.querySelectorAll('[data-ktema-acordeon-cerrar]').forEach(function (btn) {
            btn.addEventListener('click', cerrarTodos);
        });

        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && panelAbierto) {
                var kvis = document.getElementById('kvis');
                if (kvis && !kvis.hidden) return;
                cerrarTodos();
            }
        });
    })();
</script>
