{{--
    Portada de Radio: lo más reciente de un formato (audio/pdf/imagen/video).
    - Audios y PDF: filas compactas (2 columnas en escritorio) con nombre, tema,
      contador discreto ("12 escuchas · 3 descargas") y sus acciones.
    - Imágenes y videos: galería; tocar abre la vista previa.
    Recibe: $tipo, $items (objetos de EnlacesController::latestArchivosPorTipo:
            id, tipo, drive_id, nombre, category, aportante, download_url, stream_url,
            descargas, escuchas), $total (int, cuántos hay de ese formato),
            $titulo (opcional, reemplaza "Audios recientes", etc.).
    Estilos: public/css/sisipedia.css (.sisi-ult*)
--}}
@php
    $tipoConfig = [
        'audio' => ['icon' => 'fa-headphones', 'titulo' => 'Audios recientes', 'plural' => 'audios', 'accion' => 'Escuchar', 'accionIcon' => 'fa-play'],
        'pdf' => ['icon' => 'fa-file-pdf', 'titulo' => 'Documentos recientes', 'plural' => 'documentos PDF', 'accion' => 'Ver', 'accionIcon' => 'fa-eye'],
        'imagen' => ['icon' => 'fa-image', 'titulo' => 'Imágenes recientes', 'plural' => 'imágenes', 'accion' => 'Ampliar', 'accionIcon' => 'fa-expand'],
        'video' => ['icon' => 'fa-video', 'titulo' => 'Videos recientes', 'plural' => 'videos', 'accion' => 'Reproducir', 'accionIcon' => 'fa-play'],
    ];
    $tc = $tipoConfig[$tipo] ?? ['icon' => 'fa-file', 'titulo' => ucfirst($tipo), 'plural' => $tipo, 'accion' => 'Ver', 'accionIcon' => 'fa-eye'];
    // Título propio (p. ej. "Recomendados por el Proyecto" para los audios elegidos por el equipo).
    if (! empty($titulo)) {
        $tc['titulo'] = $titulo;
    }
    $esGaleria = in_array($tipo, ['imagen', 'video'], true);
    $total = (int) ($total ?? 0);
    $verTodos = route('public.sisi', ['tipo' => $tipo]);
@endphp

@if ($items->isNotEmpty())
    <section class="sisi-ult" data-tipo="{{ $tipo }}" aria-labelledby="sisi-ult-{{ $tipo }}">
        <header class="sisi-ult__head">
            <div class="sisi-ult__head-texto">
                <span class="sisi-ult__eyebrow"><i class="fa {{ $tc['icon'] }}" aria-hidden="true"></i>
                    {{ $total > 0 ? number_format($total) . ' ' . $tc['plural'] : ucfirst($tc['plural']) }}</span>
                <h2 class="sisi-ult__titulo" id="sisi-ult-{{ $tipo }}">{{ $tc['titulo'] }}</h2>
            </div>
            <a href="{{ $verTodos }}" class="sisi-ult__todos">
                Ver {{ $total > 0 ? 'los ' . number_format($total) : 'todos' }}<span class="d-none d-sm-inline"> {{ $tc['plural'] }}</span>
                <i class="fa fa-arrow-right" aria-hidden="true"></i>
            </a>
        </header>

        <div class="{{ $esGaleria ? 'sisi-ult__galeria' : ($tipo === 'audio' ? 'sc-list-box' : 'sisi-ult__lista') }}">
            @if ($tipo === 'audio')
                <div class="sc-list sc-list--2col">
            @endif
            @foreach ($items as $item)
                @php
                    $cat = $item->category;
                    $nombre = $item->nombre ?: ucfirst($tc['plural']);
                    $previewUrl = \App\Services\GoogleDriveService::getPreviewUrl($item->drive_id);
                    $driveUrl = \App\Services\GoogleDriveService::getUrl($item->drive_id);
                    // Descarga contada; si faltara, directo a Drive.
                    $downloadUrl = $item->download_url ?? \App\Services\GoogleDriveService::getEmbedUrl($item->drive_id);
                    $registroUrl = $cat ? route('sisipedia.categories.show', $cat) : null;
                    $padre = $cat?->parent?->display_name;
                    $nEsc = (int) ($item->escuchas ?? 0);
                    $nDes = (int) ($item->descargas ?? 0);
                @endphp

                @if ($esGaleria)
                    @php $thumb = \App\Services\GoogleDriveService::getThumbnailUrl($item->drive_id, $tipo === 'video' ? 640 : 480); @endphp
                    <article class="sisi-ult__item sisi-ult__foto">
                        <button type="button" class="sisi-ult__foto-btn sisi-ult__preview"
                            data-tipo="{{ $tipo }}" data-preview="{{ $previewUrl }}" data-nombre="{{ $nombre }}"
                            data-drive="{{ $driveUrl }}" data-download="{{ $downloadUrl }}" data-stream="{{ $item->stream_url ?? '' }}"
                            aria-label="{{ $tc['accion'] }}: {{ $nombre }}">
                            <img src="{{ $thumb }}" alt="" loading="lazy" decoding="async" onerror="this.remove()">
                            <span class="sisi-ult__foto-icono" aria-hidden="true"><i class="fa {{ $tc['accionIcon'] }}"></i></span>
                            <span class="sisi-ult__foto-nombre">{{ $nombre }}</span>
                        </button>
                        @if ($registroUrl)
                            <a href="{{ $registroUrl }}" class="sisi-ult__tema"><i class="fa fa-folder-open" aria-hidden="true"></i> {{ $cat->display_name }}</a>
                        @elseif ($item->aportante)
                            <span class="sisi-ult__tema"><i class="fa fa-user" aria-hidden="true"></i> Aporte de {{ $item->aportante }}</span>
                        @endif
                    </article>
                @elseif ($tipo === 'audio')
                    <article class="sisi-ult__item sc-row"
                        data-radio-src="{{ $item->stream_url }}"
                        data-radio-title="{{ $nombre }}"
                        data-radio-category="{{ $cat?->display_name ?? ($item->aportante ? 'Aporte de ' . $item->aportante : 'Radio Pukllasunchis') }}"
                        data-radio-category-url="{{ $registroUrl ?? '' }}"
                        data-radio-download="{{ $downloadUrl }}">
                        <button type="button" class="sc-row__thumb" data-radio-play aria-label="Reproducir {{ $nombre }}">
                            <i class="fa fa-headphones sc-row__icon-rest" aria-hidden="true"></i>
                            <i class="fa fa-play sc-row__icon-play" aria-hidden="true"></i>
                            <span class="sc-eq" aria-hidden="true"><span></span><span></span><span></span></span>
                        </button>
                        <span class="sc-row__num">{{ $loop->iteration }}</span>
                        <div class="sc-row__main">
                            <div class="sc-row__line" title="{{ $nombre }}">
                                @if ($registroUrl)
                                    <a href="{{ $registroUrl }}" class="sc-row__cat">{{ $cat->display_name }}</a><span class="sc-row__sep">·</span>
                                @elseif ($item->aportante)
                                    <span class="sc-row__cat">{{ $item->aportante }}</span><span class="sc-row__sep">·</span>
                                @endif
                                <span class="sc-row__title">{{ $nombre }}</span>
                            </div>
                        </div>
                        <div class="sc-row__right">
                            @if ($nEsc > 0)
                                <span class="sc-row__stat" title="{{ number_format($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}">
                                    <i class="fa fa-play" style="font-size:.6rem;" aria-hidden="true"></i> {{ number_format($nEsc) }}
                                </span>
                            @endif
                            <div class="sc-row__actions">
                                <button type="button" class="sc-icon-btn" data-radio-queue-add title="Añadir a la cola" aria-label="Añadir {{ $nombre }} a la cola">
                                    <i class="fa fa-plus" aria-hidden="true"></i>
                                </button>
                                @if ($downloadUrl)
                                    <a href="{{ $downloadUrl }}" class="sc-icon-btn" title="Descargar audio" aria-label="Descargar {{ $nombre }}">
                                        <i class="fa fa-download" aria-hidden="true"></i>
                                    </a>
                                @endif
                                @if ($driveUrl)
                                    <a href="{{ $driveUrl }}" target="_blank" rel="noopener" class="sc-icon-btn" title="Abrir en Google Drive" aria-label="Abrir {{ $nombre }} en Google Drive">
                                        <i class="fa fa-external-link-alt" aria-hidden="true"></i>
                                    </a>
                                @endif
                            </div>
                        </div>
                    </article>
                @else
                    <article class="sisi-ult__item sisi-ult__fila">
                        <span class="sisi-ult__icono" aria-hidden="true"><i class="fa {{ $tc['icon'] }}"></i></span>
                        <div class="sisi-ult__cuerpo">
                            <h3 class="sisi-ult__nombre" title="{{ $nombre }}">{{ $nombre }}</h3>
                            <p class="sisi-ult__meta">
                                @if ($registroUrl)
                                    <a href="{{ $registroUrl }}">{{ $cat->display_name }}</a>@if ($padre)<span class="sisi-ult__padre"> · {{ $padre }}</span>@endif
                                @elseif ($item->aportante)
                                    Aporte de {{ $item->aportante }}
                                @endif
                            </p>
                            @if ($nEsc > 0 || $nDes > 0)
                                <p class="sisi-cuenta">
                                    @if ($nEsc > 0)<span><i class="fa fa-headphones" aria-hidden="true"></i> {{ number_format($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}</span>@endif
                                    @if ($nDes > 0)<span><i class="fa fa-download" aria-hidden="true"></i> {{ number_format($nDes) }} {{ $nDes === 1 ? 'descarga' : 'descargas' }}</span>@endif
                                </p>
                            @endif
                        </div>

                        <div class="sisi-ult__acciones">
                            <button type="button" class="btn btn-sm btn-outline-primary sisi-ult__preview"
                                data-tipo="{{ $tipo }}" data-preview="{{ $previewUrl }}" data-nombre="{{ $nombre }}"
                                data-drive="{{ $driveUrl }}" data-download="{{ $downloadUrl }}">
                                <i class="fa {{ $tc['accionIcon'] }}" aria-hidden="true"></i> {{ $tc['accion'] }}
                            </button>
                            <a href="{{ $downloadUrl }}" class="btn btn-sm btn-primary sisi-ult__descargar"
                                aria-label="Descargar {{ $nombre }}" title="Descargar">
                                <i class="fa fa-download" aria-hidden="true"></i>
                            </a>
                        </div>
                    </article>
                @endif
            @endforeach
            @if ($tipo === 'audio')
                </div>
            @endif
        </div>
    </section>

    <script>
        (function () {
            var section = document.currentScript.previousElementSibling;
            if (!section || !section.classList.contains('sisi-ult')) return;

            // Entrada suave al llegar a la sección (el contenido es visible aunque no haya JS).
            if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches && 'IntersectionObserver' in window && typeof gsap !== 'undefined') {
                var items = section.querySelectorAll('.sisi-ult__item');
                var obs = new IntersectionObserver(function (entries, o) {
                    if (entries[0].isIntersecting) {
                        gsap.from(items, { opacity: 0, y: 14, duration: .45, stagger: .05, ease: 'power2.out', clearProps: 'all' });
                        o.disconnect();
                    }
                }, { threshold: .1 });
                obs.observe(section);
            }

            section.querySelectorAll('.sisi-ult__preview').forEach(function (btn) {
                btn.addEventListener('click', function () {
                    var d = this.dataset;
                    if (d.tipo === 'video') {
                        if (window.abrirVistaPreviaVideo) window.abrirVistaPreviaVideo(d.stream, d.nombre, d.drive);
                    } else if (window.sisipediaOpenPreview) {
                        window.sisipediaOpenPreview(d.preview, d.nombre, d.drive, d.download);
                    }
                });
            });
        })();
    </script>
@endif
