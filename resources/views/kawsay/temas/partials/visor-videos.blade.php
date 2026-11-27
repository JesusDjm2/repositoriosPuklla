{{-- Visor de videos del tema en popup (mismo lenguaje visual que el visor de la galería).
     Requiere: $videos (KawsayArchivo de YouTube o de Drive). Opcional: $verTodo (URL de la
     página completa del formato, cuando hay archivos que no se reproducen aquí).
     YouTube: iframe sin cookies; Drive: <video> por la ruta de streaming. El reproductor se
     crea solo al abrir y se destruye al cambiar o cerrar, así nunca quedan dos sonando. --}}
@php
    $verTodo = $verTodo ?? null;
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
<div id="kvid" class="kvid" role="dialog" aria-modal="true" aria-label="Videos del tema" hidden>
    <div class="kvid__bar">
        <div class="kvid__info">
            <span class="kvid__contador" id="kvidContador" aria-live="polite"></span>
            <span class="kvid__titulo" id="kvidTitulo"></span>
        </div>
        <div class="kvid__acciones">
            @if ($verTodo)
                <a href="{{ $verTodo }}" class="kvid__btn kvid__btn--texto" title="Ver todos los archivos de Videos">
                    <i class="fa fa-th-large" aria-hidden="true"></i> <span>Ver todo</span>
                </a>
            @endif
            <a id="kvidAbrir" class="kvid__btn kvid__btn--texto" href="#" target="_blank" rel="noopener" title="Abrir en una pestaña nueva">
                <i class="fa fa-external-link-alt" aria-hidden="true"></i> <span>Nueva pestaña</span>
            </a>
            <button type="button" class="kvid__btn" id="kvidCerrar" aria-label="Cerrar"><i class="fa fa-xmark" aria-hidden="true"></i></button>
        </div>
    </div>

    <div class="kvid__escena" id="kvidEscena">
        <button type="button" class="kvid__nav kvid__nav--prev" id="kvidPrev" aria-label="Video anterior"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>
        <div class="kvid__marco">
            <div class="kvid__player" id="kvidPlayer"></div>
            <p class="kvid__desc" id="kvidDesc" hidden></p>
        </div>
        <button type="button" class="kvid__nav kvid__nav--next" id="kvidNext" aria-label="Video siguiente"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>
    </div>

    <div class="kvid__tira" id="kvidTira" role="tablist" aria-label="Lista de videos"></div>
</div>

<style>
    .kvid { position: fixed; inset: 0; z-index: 10600; display: flex; flex-direction: column; background: rgba(12, 14, 9, .96); color: #fff; }
    .kvid[hidden] { display: none; }
    .kvid__bar { display: flex; align-items: center; justify-content: space-between; gap: 1rem; padding: .7rem 1rem; }
    .kvid__info { display: flex; align-items: baseline; gap: .8rem; min-width: 0; }
    .kvid__contador { font-weight: 800; font-variant-numeric: tabular-nums; padding: .2rem .65rem; border-radius: 999px; background: rgba(255, 255, 255, .14); font-size: .82rem; flex-shrink: 0; }
    .kvid__titulo { font-size: .95rem; opacity: .92; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .kvid__acciones { display: flex; align-items: center; gap: .5rem; flex-shrink: 0; }
    .kvid__btn {
        display: inline-flex; align-items: center; justify-content: center; gap: .45rem;
        min-width: 2.5rem; height: 2.5rem; padding: 0 .8rem; border: 0; border-radius: 999px; cursor: pointer;
        background: rgba(255, 255, 255, .14); color: #fff; font-size: .85rem; font-weight: 600; text-decoration: none;
        transition: background .15s ease;
    }
    .kvid__btn:hover { background: rgba(255, 255, 255, .28); color: #fff; text-decoration: none; }
    .kvid__btn:focus-visible, .kvid__nav:focus-visible, .kvid__item:focus-visible { outline: 3px solid #fff; outline-offset: 2px; }

    .kvid__escena { position: relative; flex: 1; min-height: 0; display: flex; align-items: center; justify-content: center; padding: 0 4.2rem; }
    /* El marco calcula el 16:9 más grande que entra en el alto disponible. */
    .kvid__marco { width: min(100%, 1180px, calc((100dvh - 15rem) * 16 / 9)); display: flex; flex-direction: column; gap: .6rem; }
    .kvid__player { position: relative; aspect-ratio: 16 / 9; background: #000; border-radius: 10px; overflow: hidden; box-shadow: 0 10px 40px rgba(0, 0, 0, .5); }
    .kvid__player iframe, .kvid__player video { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; object-fit: contain; background: #000; }
    .kvid__desc { margin: 0; font-size: .88rem; opacity: .8; text-align: center; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
    .kvid__desc[hidden] { display: none; }

    .kvid__nav {
        position: absolute; top: 50%; transform: translateY(-50%); z-index: 2;
        width: 3rem; height: 3rem; border: 0; border-radius: 50%; cursor: pointer;
        background: rgba(255, 255, 255, .16); color: #fff; font-size: 1.05rem;
        display: flex; align-items: center; justify-content: center; transition: background .15s ease;
    }
    .kvid__nav:hover:not(:disabled) { background: rgba(255, 255, 255, .32); }
    .kvid__nav:disabled { opacity: .3; cursor: default; }
    .kvid__nav--prev { left: .8rem; }
    .kvid__nav--next { right: .8rem; }
    .kvid__nav[hidden] { display: none; }

    .kvid__tira { display: flex; gap: .6rem; padding: .8rem 1rem 1rem; overflow-x: auto; justify-content: safe center; scrollbar-width: thin; }
    .kvid__item {
        flex: 0 0 auto; width: 9.5rem; padding: 0; border: 2px solid transparent; border-radius: 10px; overflow: hidden;
        cursor: pointer; opacity: .6; background: #1d1f1a; color: #fff; text-align: left; transition: opacity .15s ease, border-color .15s ease;
    }
    .kvid__item:hover { opacity: .9; }
    .kvid__item.is-activa { opacity: 1; border-color: #fff; }
    .kvid__item-img { position: relative; display: block; aspect-ratio: 16 / 9; background: #000; }
    .kvid__item-img img { width: 100%; height: 100%; object-fit: cover; display: block; }
    .kvid__item-img i { position: absolute; inset: 0; margin: auto; width: 1.9rem; height: 1.9rem; border-radius: 50%; background: rgba(0, 0, 0, .55); display: flex; align-items: center; justify-content: center; font-size: .7rem; }
    .kvid__item-txt { display: block; padding: .35rem .5rem .45rem; font-size: .74rem; line-height: 1.25; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

    @media (max-width: 767.98px) {
        .kvid__escena { padding: 0 .4rem; flex-direction: column; justify-content: center; }
        .kvid__marco { width: 100%; }
        .kvid__nav { width: 2.6rem; height: 2.6rem; background: rgba(0, 0, 0, .55); top: calc(50% - 1rem); }
        .kvid__nav--prev { left: .6rem; } .kvid__nav--next { right: .6rem; }
        .kvid__btn--texto span { display: none; }
        .kvid__item { width: 7.5rem; }
    }
</style>

<script>
    (function () {
        var videos = @json($videosJs);
        var visor = document.getElementById('kvid');
        var abrirBtn = document.getElementById('kawsayVideosBtn');
        if (!visor || !abrirBtn || !videos.length) return;

        var player = document.getElementById('kvidPlayer');
        var desc = document.getElementById('kvidDesc');
        var contador = document.getElementById('kvidContador');
        var titulo = document.getElementById('kvidTitulo');
        var abrirEnlace = document.getElementById('kvidAbrir');
        var prev = document.getElementById('kvidPrev');
        var next = document.getElementById('kvidNext');
        var cerrar = document.getElementById('kvidCerrar');
        var tira = document.getElementById('kvidTira');
        var token = document.querySelector('meta[name="csrf-token"]');
        var vistos = {};
        var actual = 0;
        var origen = null;

        // Lista de videos (miniatura + título)
        videos.forEach(function (v, i) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'kvid__item';
            b.setAttribute('role', 'tab');
            b.setAttribute('aria-label', 'Video ' + (i + 1) + ': ' + (v.titulo || ''));
            var caja = document.createElement('span');
            caja.className = 'kvid__item-img';
            var m = document.createElement('img');
            m.src = v.mini; m.alt = ''; m.loading = 'lazy';
            var ic = document.createElement('i');
            ic.className = 'fa fa-play';
            ic.setAttribute('aria-hidden', 'true');
            caja.appendChild(m); caja.appendChild(ic);
            var txt = document.createElement('span');
            txt.className = 'kvid__item-txt';
            txt.textContent = v.titulo || '';
            b.appendChild(caja); b.appendChild(txt);
            b.addEventListener('click', function () { ir(i); });
            tira.appendChild(b);
        });
        var items = tira.querySelectorAll('.kvid__item');
        if (videos.length < 2) tira.hidden = true;

        // Cuenta una vista por video y por página (el servidor además deduplica por sesión).
        function avisarVista(v) {
            if (vistos[v.vista] || !navigator.sendBeacon) return;
            vistos[v.vista] = true;
            var datos = new FormData();
            if (token) datos.append('_token', token.content);
            navigator.sendBeacon(v.vista, datos);
        }

        function vaciar() { player.innerHTML = ''; }

        function ir(i) {
            if (i < 0 || i >= videos.length) return;
            actual = i;
            var v = videos[i];
            vaciar();

            if (v.yt) {
                var marco = document.createElement('iframe');
                marco.src = 'https://www.youtube-nocookie.com/embed/' + encodeURIComponent(v.yt) + '?autoplay=1&rel=0&playsinline=1';
                marco.title = v.titulo || 'Video de YouTube';
                marco.allow = 'accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture; fullscreen';
                marco.allowFullscreen = true;
                player.appendChild(marco);
            } else {
                var el = document.createElement('video');
                el.controls = true;
                el.autoplay = true;
                el.playsInline = true;
                el.preload = 'metadata';
                el.poster = v.poster;
                el.src = v.src;
                el.setAttribute('aria-label', v.titulo || 'Video');
                player.appendChild(el);
            }
            avisarVista(v);

            contador.textContent = (i + 1) + ' / ' + videos.length;
            titulo.textContent = v.titulo || '';
            desc.textContent = v.desc || '';
            desc.hidden = !v.desc;
            abrirEnlace.href = v.ver;
            abrirEnlace.title = 'Abrir en ' + v.fuente + ' (pestaña nueva)';
            prev.hidden = next.hidden = videos.length < 2;
            prev.disabled = i === 0;
            next.disabled = i === videos.length - 1;

            items.forEach(function (it, k) {
                it.classList.toggle('is-activa', k === i);
                it.setAttribute('aria-selected', k === i ? 'true' : 'false');
            });
            var activa = items[i];
            if (activa && activa.scrollIntoView) activa.scrollIntoView({ block: 'nearest', inline: 'center', behavior: 'smooth' });
        }

        function abrir() {
            origen = document.activeElement;
            visor.hidden = false;
            document.body.style.overflow = 'hidden';
            ir(0);
            cerrar.focus();
        }

        function cerrarVisor() {
            vaciar(); // detiene la reproducción
            visor.hidden = true;
            document.body.style.overflow = '';
            if (origen && origen.focus) origen.focus();
        }

        abrirBtn.addEventListener('click', abrir);
        cerrar.addEventListener('click', cerrarVisor);
        prev.addEventListener('click', function () { ir(actual - 1); });
        next.addEventListener('click', function () { ir(actual + 1); });

        // Clic en el fondo oscuro (fuera del video y los controles) cierra.
        document.getElementById('kvidEscena').addEventListener('click', function (e) {
            if (e.target === this) cerrarVisor();
        });

        document.addEventListener('keydown', function (e) {
            if (visor.hidden) return;
            // Dentro del <video> las flechas adelantan o atrasan: no cambiar de video.
            var enVideo = document.activeElement && document.activeElement.tagName === 'VIDEO';
            if (e.key === 'Escape') { cerrarVisor(); }
            else if (e.key === 'ArrowLeft' && !enVideo) { ir(actual - 1); }
            else if (e.key === 'ArrowRight' && !enVideo) { ir(actual + 1); }
            else if (e.key === 'Tab') {
                var foco = visor.querySelectorAll('button:not([disabled]):not([hidden]), a[href], video');
                if (!foco.length) return;
                var primero = foco[0], ultimo = foco[foco.length - 1];
                if (e.shiftKey && document.activeElement === primero) { e.preventDefault(); ultimo.focus(); }
                else if (!e.shiftKey && document.activeElement === ultimo) { e.preventDefault(); primero.focus(); }
            }
        });
    })();
</script>
