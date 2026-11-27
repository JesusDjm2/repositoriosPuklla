{{--
    Un aporte completo: en la página de su tema (sisichakuna.detalle) y en su propia
    página (sisichakuna.aportaciones.show).
    Recibe: $aportacion (model), $archivos (colección de AportacionArchivo),
            $enPaginaPropia (bool, opcional).

    El color del rol llega como variable CSS (--ap-color); el resto vive en
    public/css/sisipedia.css (.sisi-ap*). Script: public/js/aportes.js.
--}}
@php
    $enPaginaPropia = $enPaginaPropia ?? false;
    $urlAporte = route('sisipedia.aportaciones.show', $aportacion);
    $rolMeta = \App\Models\sisipedia\Aportacion::rolMeta($aportacion->rol_nombre);
    $tipoMeta = [
        'imagen' => ['icon' => 'fa-image', 'label' => 'Imagen'],
        'pdf' => ['icon' => 'fa-file-pdf', 'label' => 'PDF'],
        'doc' => ['icon' => 'fa-file-word', 'label' => 'Word'],
        'audio' => ['icon' => 'fa-music', 'label' => 'Audio'],
        'video' => ['icon' => 'fa-video', 'label' => 'Video'],
    ];
    $Drive = \App\Services\GoogleDriveService::class;
@endphp

<article class="sisi-ap" style="--ap-color: {{ $rolMeta['color'] }};">
    <header class="sisi-ap__head">
        <span class="sisi-ap__avatar" aria-hidden="true">{{ $aportacion->iniciales }}</span>

        <div class="sisi-ap__who">
            <div class="sisi-ap__who-line">
                <h3 class="sisi-ap__name">{{ $aportacion->nombre_publico }}</h3>
                @if ($aportacion->rol_nombre)
                    <span class="sisi-ap__rol">
                        <i class="fa {{ $rolMeta['icon'] }}" aria-hidden="true"></i>{{ \App\Models\sisipedia\Aportacion::etiquetaRol($aportacion->rol_nombre) }}
                    </span>
                @endif
            </div>
            <ul class="sisi-ap__meta">
                @if ($aportacion->institucion)
                    <li><i class="fa fa-school" aria-hidden="true"></i>{{ $aportacion->institucion }}</li>
                @endif
                @if ($aportacion->ubicacion)
                    <li><i class="fa fa-map-marker-alt" aria-hidden="true"></i>{{ $aportacion->ubicacion }}</li>
                @endif
                @if ($aportacion->created_at)
                    <li><i class="fa fa-calendar" aria-hidden="true"></i><time datetime="{{ $aportacion->created_at->toDateString() }}" title="{{ $aportacion->created_at->format('d/m/Y') }}">{{ $aportacion->created_at->locale('es')->diffForHumans() }}</time></li>
                @endif
            </ul>
        </div>

        <div class="sisi-ap__actions">
            @unless ($enPaginaPropia)
                <a href="{{ $urlAporte }}" class="sisi-ap__btn" title="Abrir este aporte en su propia página">
                    <i class="fa fa-external-link-alt" aria-hidden="true"></i><span class="sisi-ap__lbl">Abrir</span>
                </a>
            @endunless
            <button type="button" class="sisi-ap__btn"
                    data-ap-share="{{ $urlAporte }}" data-ap-title="{{ $aportacion->titulo_mostrar }}"
                    title="Compartir el enlace de este aporte" aria-label="Compartir este aporte">
                <i class="fa fa-share-alt" aria-hidden="true"></i><span class="sisi-ap__lbl">Compartir</span>
            </button>
            @hasanyrole('admin|sisicha')
                <form action="{{ $aportacion->category_id
                        ? route('sisipedia.categories.aportaciones.destroy', [$aportacion->category_id, $aportacion])
                        : route('sisipedia.aportaciones.destroy', $aportacion) }}"
                      method="POST" data-confirmar="¿Eliminar este aporte y sus archivos? No se puede deshacer.">
                    @csrf @method('DELETE')
                    @if ($enPaginaPropia)
                        {{-- Tras borrar, back() volvería a una página que ya no existe --}}
                        <input type="hidden" name="volver" value="{{ $aportacion->category && $aportacion->category->is_active ? route('sisipedia.categories.show', $aportacion->category) : route('index') }}">
                    @endif
                    <button class="sisi-ap__btn sisi-ap__btn--peligro" title="Eliminar aporte (solo equipo)" aria-label="Eliminar aporte">
                        <i class="fa fa-trash" aria-hidden="true"></i>
                    </button>
                </form>
            @endhasanyrole
        </div>
    </header>

    {{-- En su propia página el título ya está en la cabecera --}}
    @if ($aportacion->titulo && ! $enPaginaPropia)
        <h4 class="sisi-ap__title">{{ $aportacion->titulo }}</h4>
    @endif

    @if ($aportacion->detalle)
        {{-- Se limpia al guardar (Aportacion::setDetalleAttribute) y también aquí,
             para cubrir aportes antiguos guardados antes del filtro. --}}
        <div class="sisi-ap__detalle">{!! \App\Services\HtmlSeguro::limpiar($aportacion->detalle) !!}</div>
    @endif

    @if ($archivos->isNotEmpty())
        <div class="sisi-ap__files">
            @foreach ($archivos as $archivo)
                @php
                    $m = $tipoMeta[$archivo->tipo] ?? ['icon' => 'fa-file', 'label' => ucfirst((string) $archivo->tipo)];
                    $nombre = $archivo->nombre_original ?? $m['label'];
                    // Sin drive_id (en cola o fallido) no hay URLs de Drive que construir.
                    $listo = (bool) $archivo->drive_id;
                    $driveUrl = $listo ? $archivo->getUrl() : null;
                    $downloadUrl = $listo ? route('sisipedia.descargar.aporte', $archivo) : null; // descarga contada
                    $previewUrl = $listo ? $archivo->getPreviewUrl() : null;
                    // Drive genera miniatura también de la primera página de un PDF.
                    $conMiniatura = $listo && in_array($archivo->tipo, ['imagen', 'video', 'pdf'], true);
                    $thumbUrl = $conMiniatura ? $Drive::getThumbnailUrl($archivo->drive_id, 400) : null;
                @endphp
                <div class="sisi-ap-file {{ $conMiniatura ? 'sisi-ap-file--media' : 'sisi-ap-file--wide' }}" data-tipo="{{ $archivo->tipo }}">
                    @if ($archivo->pendiente)
                        {{-- Aún subiéndose a Drive en segundo plano (ver SubirArchivoAportacionJob) --}}
                        <div class="sisi-ap-file__state">
                            <i class="fa fa-spinner fa-spin" aria-hidden="true"></i>Procesando archivo…
                        </div>
                    @elseif ($archivo->fallo_en)
                        <div class="sisi-ap-file__state sisi-ap-file__state--error">
                            <i class="fa fa-exclamation-triangle" aria-hidden="true"></i>No se pudo subir
                        </div>
                    @elseif ($archivo->tipo === 'imagen')
                        {{-- Imagen: miniatura ligera; ampliar abre modal (nunca iframe) --}}
                        <button type="button" class="sisi-ap-file__thumb sisipedia-img-preview-trigger"
                                data-full-url="{{ $Drive::getThumbnailUrl($archivo->drive_id, 1200) }}" data-nombre="{{ $nombre }}"
                                aria-label="Ampliar {{ $nombre }}">
                            <img src="{{ $thumbUrl }}" alt="" loading="lazy" decoding="async"
                                 onerror="this.parentNode.classList.add('is-sin-imagen');this.remove()">
                            <i class="fa {{ $m['icon'] }} sisi-ap-file__fallback" aria-hidden="true"></i>
                        </button>
                    @elseif ($archivo->tipo === 'video')
                        {{-- Video: miniatura + play, abre popup con <video controls> real --}}
                        <button type="button" class="sisi-ap-file__thumb sisi-ap-file__thumb--video sisipedia-ap-video-preview"
                                aria-label="Reproducir {{ $nombre }}"
                                onclick="abrirVistaPreviaVideo({{ \Illuminate\Support\Js::from(route('sisipedia.video.aportacion.stream', $archivo)) }}, {{ \Illuminate\Support\Js::from($nombre) }}, {{ \Illuminate\Support\Js::from($driveUrl) }})">
                            <img src="{{ $thumbUrl }}" alt="" loading="lazy" decoding="async"
                                 onerror="this.parentNode.classList.add('is-sin-imagen');this.remove()">
                            <span class="sisipedia-ap-video-play-btn" aria-hidden="true"><i class="fa fa-play"></i></span>
                        </button>
                    @elseif ($archivo->tipo === 'pdf')
                        {{-- PDF: miniatura de la primera página; abre la vista previa compartida --}}
                        <button type="button" class="sisi-ap-file__thumb sisi-ap-file__thumb--doc sisipedia-open-preview-modal"
                                data-preview="{{ $previewUrl }}" data-nombre="{{ $nombre }}"
                                data-drive="{{ $driveUrl }}" data-download="{{ $downloadUrl }}"
                                aria-label="Ver {{ $nombre }}">
                            <img src="{{ $thumbUrl }}" alt="" loading="lazy" decoding="async"
                                 onerror="this.parentNode.classList.add('is-sin-imagen');this.remove()">
                            <i class="fa {{ $m['icon'] }} sisi-ap-file__fallback" aria-hidden="true"></i>
                        </button>
                    @elseif ($archivo->tipo === 'audio')
                        <div class="sisi-ap-file__player">
                            @include('partials.audio-player', [
                                'src' => route('sisipedia.audio.aportacion.stream', $archivo),
                                'title' => $nombre,
                                'driveUrl' => $driveUrl,
                                'downloadUrl' => $downloadUrl,
                            ])
                        </div>
                    @endif

                    <div class="sisi-ap-file__foot">
                        <span class="sisi-ap-file__icon" aria-hidden="true"><i class="fa {{ $m['icon'] }}"></i></span>
                        <span class="sisi-ap-file__name" title="{{ $nombre }}">{{ $nombre }}</span>
                        @if ($listo)
                            @if ($archivo->tipo === 'doc')
                                <a href="{{ $driveUrl }}" target="_blank" rel="noopener" class="sisi-ap-file__accion"
                                   title="Abrir en Drive" aria-label="Abrir {{ $nombre }} en Drive">
                                    <i class="fa fa-external-link-alt" aria-hidden="true"></i>
                                </a>
                            @endif
                            <a href="{{ $downloadUrl }}" class="sisi-ap-file__accion"
                               title="Descargar" aria-label="Descargar {{ $nombre }}">
                                <i class="fa fa-download" aria-hidden="true"></i>
                            </a>
                        @endif
                    </div>
                </div>
            @endforeach
        </div>
    @endif
</article>
