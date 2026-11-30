{{--
    Reproductor persistente inferior estilo SoundCloud para Radio / Sisipedia.
    Vive fuera de <main class="main-content"> en layouts/padre.blade.php para que
    al navegar entre vistas el audio no se interrumpa.
--}}
<div class="radio-spa-bar" id="radio-spa-bar" aria-hidden="true"></div>

<div id="radio-dock" class="radio-dock" hidden role="region" aria-label="Reproductor de audio persistente">
    {{-- Cola de reproducción flotante --}}
    <div id="radio-queue-drawer" class="radio-queue" hidden role="dialog" aria-label="Cola de reproducción">
        <div class="radio-queue__head">
            <div>
                <h6 class="radio-queue__title mb-0">Cola de reproducción</h6>
                <small class="radio-queue__sub" id="radio-queue-count">0 audios</small>
            </div>
            <div class="d-flex align-items-center gap-2">
                <button type="button" class="radio-queue__clear" id="radio-queue-clear" title="Vaciar cola">
                    Limpiar
                </button>
                <button type="button" class="radio-queue__close" id="radio-queue-close" aria-label="Cerrar cola">
                    <i class="fa fa-times" aria-hidden="true"></i>
                </button>
            </div>
        </div>
        <ul class="radio-queue__list" id="radio-queue-list"></ul>
    </div>

    <div class="radio-dock__inner">
        {{-- Controles de reproducción --}}
        <div class="radio-dock__controls">
            <button type="button" class="radio-dock__btn" id="radio-dock-prev" title="Anterior" aria-label="Audio anterior">
                <i class="fa fa-step-backward" aria-hidden="true"></i>
            </button>
            <button type="button" class="radio-dock__play" id="radio-dock-play" title="Reproducir / Pausar (Espacio)" aria-label="Reproducir o pausar">
                <i class="fa fa-play" aria-hidden="true"></i>
            </button>
            <button type="button" class="radio-dock__btn" id="radio-dock-next" title="Siguiente" aria-label="Siguiente audio">
                <i class="fa fa-step-forward" aria-hidden="true"></i>
            </button>
            <button type="button" class="radio-dock__btn radio-dock__btn--sm d-none d-md-inline-flex" id="radio-dock-shuffle" title="Aleatorio" aria-label="Reproducción aleatoria" aria-pressed="false">
                <i class="fa fa-random" aria-hidden="true"></i>
            </button>
            <button type="button" class="radio-dock__btn radio-dock__btn--sm d-none d-md-inline-flex" id="radio-dock-repeat" title="Repetir" aria-label="Repetir" aria-pressed="false">
                <i class="fa fa-redo" aria-hidden="true"></i>
            </button>
        </div>

        {{-- Línea de tiempo --}}
        <div class="radio-dock__timeline">
            <span class="radio-dock__time" id="radio-dock-current">0:00</span>
            <div class="radio-dock__progress-wrap" id="radio-dock-progress-wrap" role="slider" tabindex="0"
                aria-label="Progreso del audio" aria-valuemin="0" aria-valuemax="100" aria-valuenow="0">
                <div class="radio-dock__progress-bg">
                    <div class="radio-dock__progress-fill" id="radio-dock-progress-fill"></div>
                    <div class="radio-dock__progress-thumb" id="radio-dock-progress-thumb"></div>
                </div>
            </div>
            <span class="radio-dock__time radio-dock__time--dur" id="radio-dock-duration">--:--</span>
        </div>

        {{-- Info del track + utilidades --}}
        <div class="radio-dock__right">
            <div class="radio-dock__vol d-none d-sm-flex">
                <button type="button" class="radio-dock__btn radio-dock__btn--sm" id="radio-dock-mute" title="Silenciar / Activar sonido" aria-label="Volumen">
                    <i class="fa fa-volume-up" aria-hidden="true"></i>
                </button>
                <div class="radio-dock__vol-pop">
                    <input type="range" id="radio-dock-volume" class="radio-dock__vol-range" min="0" max="1" step="0.01" value="1" aria-label="Nivel de volumen">
                </div>
            </div>

            <div class="radio-dock__track">
                <div class="radio-dock__art" aria-hidden="true">
                    <i class="fa fa-headphones"></i>
                    <span class="sc-eq sc-eq--dock"><span></span><span></span><span></span></span>
                </div>
                <div class="radio-dock__meta">
                    <div class="radio-dock__title" id="radio-dock-title">Selecciona un audio</div>
                    <a href="#" class="radio-dock__artist" id="radio-dock-artist" hidden></a>
                </div>
            </div>

            <div class="radio-dock__actions">
                <a href="#" class="radio-dock__btn radio-dock__btn--sm d-none d-md-inline-flex" id="radio-dock-download" title="Descargar audio" aria-label="Descargar audio" hidden>
                    <i class="fa fa-download" aria-hidden="true"></i>
                </a>
                <button type="button" class="radio-dock__btn radio-dock__btn--sm radio-dock__queue-btn" id="radio-dock-queue-btn" title="Cola de reproducción" aria-label="Abrir cola de reproducción" aria-expanded="false">
                    <i class="fa fa-list-ul" aria-hidden="true"></i>
                    <span class="radio-dock__badge" id="radio-dock-queue-badge" hidden>0</span>
                </button>
                <button type="button" class="radio-dock__btn radio-dock__btn--sm" id="radio-dock-close" title="Cerrar reproductor" aria-label="Cerrar reproductor">
                    <i class="fa fa-times" aria-hidden="true"></i>
                </button>
            </div>
        </div>
    </div>

    <audio id="radio-dock-audio" preload="none"></audio>
</div>
