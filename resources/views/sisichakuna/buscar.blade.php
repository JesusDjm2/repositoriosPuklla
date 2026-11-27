@extends('layouts.padre')
@section('titulo', '- ' . ($q !== '' ? 'Resultados para «' . $q . '»' : 'Buscar en Sisipedia'))

@php
    // Helpers estáticos (resaltar/ruta/nombre…); un `use` aquí rompería la vista compilada.
    $Busqueda = \App\Http\Controllers\sisipedia\BusquedaController::class;

    $total = array_sum($totales);
    $tabsMeta = [
        'registros' => ['label' => 'Temas', 'icon' => 'fa-folder-open'],
        'materiales' => ['label' => 'Materiales', 'icon' => 'fa-paperclip'],
        'aportes' => ['label' => 'Aportes', 'icon' => 'fa-comments'],
    ];
    // Formato de los materiales: ícono + palabra; el color lo pone el área, no el formato.
    $tipoMeta = [
        'pdf' => ['label' => 'PDF', 'icon' => 'fa-file-pdf'],
        'doc' => ['label' => 'Word', 'icon' => 'fa-file-word'],
        'audio' => ['label' => 'Audio', 'icon' => 'fa-music'],
        'video' => ['label' => 'Video', 'icon' => 'fa-video'],
        'imagen' => ['label' => 'Imagen', 'icon' => 'fa-image'],
    ];
    $areaActual = $area ? $areasPorId->get($area) : null;
    // Chip de área de un resultado (o null si no tiene, p. ej. un aporte general).
    $areaItem = fn ($id) => ($a = $areaDe[$id] ?? null) ? $areasPorId->get($a) : null;
@endphp

@section('contenido')
    {{-- Cabecera baja: reusa .lib-hero (el menú transparente la reconoce) sin animación --}}
    <div class="lib-hero sisi-sr-hero">
        <img src="{{ asset('img/fondo/Fondo-sisipedia.webp') }}" srcset="{{ asset('img/fondo/Fondo-sisipedia-960.webp') }} 960w, {{ asset('img/fondo/Fondo-sisipedia.webp') }} 1600w" sizes="100vw" alt="" class="lib-hero__bg" loading="eager" fetchpriority="high" decoding="async">
        <div class="lib-hero__overlay"></div>
        <div class="sisi-sr-hero__content">
            <h1 class="sisi-sr-hero__title">Buscar en Sisipedia</h1>
            <form action="{{ route('sisipedia.buscar') }}" method="GET" role="search" class="sisipedia-hero-search sisi-sr-hero__form">
                <div class="input-group shadow">
                    <span class="input-group-text bg-white"><i class="fa fa-search"></i></span>
                    <input type="search" name="q" class="form-control" value="{{ $q }}" data-sisi-suggest
                           aria-label="Buscar en Sisipedia" placeholder="Busca un tema: plantas medicinales, fiestas, tejido..."
                           minlength="2" maxlength="120" autocomplete="off" required @if ($q === '') autofocus @endif>
                    <button class="btn fw-semibold px-3 px-md-4 text-white" type="submit">Buscar</button>
                </div>
            </form>
        </div>
    </div>

    <div class="container sisi-sr">
        @if ($q === '')
            {{-- Sin término: invitación a buscar + áreas --}}
            <section class="sisi-sr-empty">
                <i class="fa fa-search" aria-hidden="true"></i>
                <h2 class="h5 fw-bold">¿Qué quieres encontrar?</h2>
                <p>Escribe arriba una palabra, por ejemplo <em>agua</em>, <em>fiesta</em> o <em>chakra</em>.</p>
                @include('sisichakuna.partials.buscar-explorar', ['temas' => $temas])
            </section>
        @elseif ($total === 0 && ! $area)
            {{-- Sin resultados: nunca una página vacía --}}
            <section class="sisi-sr-empty">
                <i class="fa fa-binoculars" aria-hidden="true"></i>
                <h2 class="h5 fw-bold">No encontramos «{{ $q }}»</h2>
                <ul class="sisi-sr-tips">
                    <li>Revisa que la palabra esté bien escrita.</li>
                    <li>Prueba con una sola palabra o con una más general (por ejemplo <em>animales</em> en vez de <em>animales del río</em>).</li>
                    <li>También puedes explorar por formato o por área:</li>
                </ul>
                @include('sisichakuna.partials.buscar-explorar', ['temas' => $temas])
            </section>
        @else
            <p class="sisi-sr-count" role="status">
                <strong>{{ $total }}</strong> {{ $total === 1 ? 'resultado' : 'resultados' }} para «{{ $q }}»
                @if ($areaActual)
                    en <span style="--area: {{ $areaActual->color }}" class="sisi-sr-count__area">{{ $areaActual->nombre }}</span>
                @endif
            </p>

            {{-- Pestañas: Temas / Materiales / Aportes (solo las que tienen resultados) --}}
            <nav class="sisi-sr-tabs" aria-label="Tipo de resultado">
                @foreach ($tabsMeta as $key => $meta)
                    @if ($totales[$key] > 0)
                        <a href="{{ route('sisipedia.buscar', array_filter(['q' => $q, 'tab' => $key, 'area' => $area])) }}"
                           class="{{ $tab === $key ? 'is-active' : '' }}" @if ($tab === $key) aria-current="page" @endif>
                            <i class="fa {{ $meta['icon'] }}" aria-hidden="true"></i>{{ $meta['label'] }}
                            <span>{{ $totales[$key] }}</span>
                        </a>
                    @endif
                @endforeach
            </nav>

            {{-- ¿De qué área? Cada área del saber con su color; filtra sin perder la búsqueda --}}
            @if ($areas->count() > 1 || $area)
                <nav class="sisi-sr-areas" aria-label="Filtrar por área">
                    <span class="sisi-sr-areas__label" id="sisiSrAreasLabel">Área:</span>
                    <a href="{{ route('sisipedia.buscar', ['q' => $q, 'tab' => $tab]) }}"
                       class="{{ $area ? '' : 'is-active' }}" @unless ($area) aria-current="true" @endunless>
                        Todas
                    </a>
                    @foreach ($areas as $a)
                        <a href="{{ route('sisipedia.buscar', ['q' => $q, 'tab' => $tab, 'area' => $a->id]) }}"
                           style="--area: {{ $a->color }}" class="{{ $area === $a->id ? 'is-active' : '' }}"
                           @if ($area === $a->id) aria-current="true" @endif>
                            <i aria-hidden="true"></i>{{ $a->nombre }}<span>{{ $a->resultados }}</span>
                        </a>
                    @endforeach
                </nav>
            @endif

            @if ($total === 0)
                <div class="sisi-sr-empty sisi-sr-empty--inline">
                    <p class="mb-2">No hay resultados de «{{ $q }}» en <strong>{{ $areaActual?->nombre }}</strong>.</p>
                    <a href="{{ route('sisipedia.buscar', ['q' => $q]) }}" class="sisi-sr-btn">Ver todas las áreas</a>
                </div>
            @else
                @if ($tab === 'materiales')
                    <p class="sisi-sr-help">
                        Toca <strong>Escuchar</strong> o <strong>Ver</strong> para abrirlo aquí mismo,
                        o <i class="fa fa-download" aria-hidden="true"></i><span class="visually-hidden">Descargar</span> para guardarlo en tu celular.
                    </p>
                @endif

                <ul class="sisi-sr-list" data-sisi-results>
                    @foreach ($resultados as $item)
                        @php $ar = $areaItem($item->id); @endphp
                        @if ($tab === 'registros')
                            @php
                                $tipos = $item->files->pluck('tipo')->unique();
                                $ruta = $Busqueda::rutaSinArea($item->parent);
                            @endphp
                            <li class="sisi-sr-row" @if ($ar) style="--area: {{ $ar->color }}" @endif>
                                <a href="{{ route('sisipedia.categories.show', $item) }}" class="sisi-sr-item">
                                    <span class="sisi-sr-item__body">
                                        <span class="sisi-sr-item__title">{!! $Busqueda::resaltar($Busqueda::nombre($item->name, $item->parent_id === null), $palabras) !!}</span>
                                        <span class="sisi-sr-item__where">
                                            @if ($ar)
                                                <span class="sisi-sr-area">{{ $item->parent_id === null ? 'Área principal' : $ar->nombre }}</span>
                                            @endif
                                            @if ($ruta !== '')
                                                <span class="sisi-sr-item__path">{{ $ruta }}</span>
                                            @endif
                                        </span>
                                        @if ($tipos->isNotEmpty() || $item->children_count || $item->aportaciones_count)
                                            <span class="sisi-sr-item__tags">
                                                @foreach ($tipos as $t)
                                                    @if (isset($tipoMeta[$t]))
                                                        <span><i class="fa {{ $tipoMeta[$t]['icon'] }}" aria-hidden="true"></i>{{ $tipoMeta[$t]['label'] }}</span>
                                                    @endif
                                                @endforeach
                                                @if ($item->children_count)
                                                    <span><i class="fa fa-folder-open" aria-hidden="true"></i>{{ $item->children_count }} {{ $item->children_count === 1 ? 'subtema' : 'subtemas' }}</span>
                                                @endif
                                                @if ($item->aportaciones_count)
                                                    <span><i class="fa fa-comments" aria-hidden="true"></i>{{ $item->aportaciones_count }} {{ $item->aportaciones_count === 1 ? 'aporte' : 'aportes' }}</span>
                                                @endif
                                            </span>
                                        @endif
                                    </span>
                                    <span class="sisi-sr-item__go"><span>Abrir</span><i class="fa fa-chevron-right" aria-hidden="true"></i></span>
                                </a>
                            </li>
                        @elseif ($tab === 'materiales')
                            @php
                                $m = $tipoMeta[$item->tipo] ?? ['label' => ucfirst($item->tipo), 'icon' => 'fa-file'];
                                $nombre = $item->nombre_display;
                                // La extensión sobra: el formato ya se dice en palabras ("Audio", "PDF").
                                $nombreVisible = $item->nombre_legible; // sin extensión ni código de archivo de la Radio
                                $driveUrl = \App\Services\GoogleDriveService::getUrl($item->drive_id);
                                $downloadUrl = route('sisipedia.descargar.material', $item);
                                $ruta = $item->category ? $Busqueda::rutaSinArea($item->category) : '';
                            @endphp
                            <li class="sisi-sr-row sisi-sr-file" @if ($ar) style="--area: {{ $ar->color }}" @endif>
                                <div class="sisi-sr-item sisi-sr-item--static">
                                    <span class="sisi-sr-item__icon" aria-hidden="true"><i class="fa {{ $m['icon'] }}"></i></span>
                                    <span class="sisi-sr-item__body">
                                        <span class="sisi-sr-item__title">{!! $Busqueda::resaltar($nombreVisible, $palabras) !!}</span>
                                        <span class="sisi-sr-item__where">
                                            <span class="sisi-sr-item__format">{{ $m['label'] }}</span>
                                            @if ($item->category)
                                                <a href="{{ route('sisipedia.categories.show', $item->category_id) }}" class="sisi-sr-item__path sisi-sr-item__path--link">
                                                    en {{ $ruta !== '' ? $ruta : $Busqueda::nombre($item->category->name, true) }}
                                                </a>
                                            @endif
                                        </span>
                                    </span>
                                    <span class="sisi-sr-item__actions">
                                        @if ($item->tipo === 'audio')
                                            <button type="button" class="sisi-sr-btn" data-play aria-expanded="false" aria-label="Escuchar {{ $nombre }}">
                                                <i class="fa fa-play" aria-hidden="true"></i><span class="sisi-sr-lbl">Escuchar</span>
                                            </button>
                                        @elseif ($item->tipo === 'pdf')
                                            <button type="button" class="sisi-sr-btn sisipedia-open-preview-modal"
                                                    data-preview="{{ \App\Services\GoogleDriveService::getPreviewUrl($item->drive_id) }}"
                                                    data-nombre="{{ $nombre }}" data-drive="{{ $driveUrl }}" data-download="{{ $downloadUrl }}"
                                                    aria-label="Ver {{ $nombre }}">
                                                <i class="fa fa-eye" aria-hidden="true"></i><span class="sisi-sr-lbl">Ver</span>
                                            </button>
                                        @elseif ($item->tipo === 'imagen')
                                            <button type="button" class="sisi-sr-btn" data-img
                                                    data-full-url="{{ \App\Services\GoogleDriveService::getThumbnailUrl($item->drive_id, 1400) }}"
                                                    data-nombre="{{ $nombre }}" aria-label="Ver {{ $nombre }}">
                                                <i class="fa fa-eye" aria-hidden="true"></i><span class="sisi-sr-lbl">Ver</span>
                                            </button>
                                        @elseif ($item->tipo === 'video')
                                            <button type="button" class="sisi-sr-btn"
                                                    onclick="abrirVistaPreviaVideo({{ \Illuminate\Support\Js::from(route('sisipedia.video.stream', $item)) }}, {{ \Illuminate\Support\Js::from($nombre) }}, {{ \Illuminate\Support\Js::from($driveUrl) }})"
                                                    aria-label="Ver video {{ $nombre }}">
                                                <i class="fa fa-play" aria-hidden="true"></i><span class="sisi-sr-lbl">Ver</span>
                                            </button>
                                        @else
                                            <a href="{{ $driveUrl }}" target="_blank" rel="noopener" class="sisi-sr-btn" aria-label="Abrir {{ $nombre }} en Google Drive">
                                                <i class="fa fa-external-link-alt" aria-hidden="true"></i><span class="sisi-sr-lbl">Abrir</span>
                                            </a>
                                        @endif
                                        <a href="{{ $downloadUrl }}" class="sisi-sr-btn sisi-sr-btn--solid" title="Descargar" aria-label="Descargar {{ $nombre }}">
                                            <i class="fa fa-download" aria-hidden="true"></i>
                                        </a>
                                    </span>
                                </div>
                                @if ($item->tipo === 'audio')
                                    <div class="sisi-sr-player" hidden>
                                        @include('partials.audio-player', [
                                            'src' => route('sisipedia.audio.stream', $item),
                                            'title' => $nombre,
                                            'driveUrl' => $driveUrl,
                                            'downloadUrl' => $downloadUrl,
                                        ])
                                    </div>
                                @endif
                            </li>
                        @else
                            @php
                                $titulo = $item->titulo_mostrar;
                                $tiposAp = $item->archivos->pluck('tipo')->unique();
                                // Directo a la página del aporte (antes: al árbol o a la sección general y se perdía).
                                $destino = route('sisipedia.aportaciones.show', $item);
                                $ruta = $item->category ? $Busqueda::rutaSinArea($item->category) : '';
                            @endphp
                            <li class="sisi-sr-row" @if ($ar) style="--area: {{ $ar->color }}" @endif>
                                <a href="{{ $destino }}" class="sisi-sr-item">
                                    <span class="sisi-sr-item__body">
                                        <span class="sisi-sr-item__title">{!! $Busqueda::resaltar($titulo, $palabras) !!}</span>
                                        <span class="sisi-sr-item__who">
                                            Compartido por {!! $Busqueda::resaltar($item->nombre_publico, $palabras) !!}@if ($item->rol_nombre), {{ mb_strtolower(\App\Models\sisipedia\Aportacion::etiquetaRol($item->rol_nombre)) }}@endif
                                        </span>
                                        <span class="sisi-sr-item__where">
                                            <span class="sisi-sr-area">{{ $ar ? $ar->nombre : 'Aporte general' }}</span>
                                            @if ($ruta !== '')
                                                <span class="sisi-sr-item__path">{{ $ruta }}</span>
                                            @endif
                                        </span>
                                        @if ($item->detalle)
                                            <span class="sisi-sr-item__snippet">{!! $Busqueda::resaltar($Busqueda::fragmento($item->detalle, $palabras), $palabras) !!}</span>
                                        @endif
                                        @if ($tiposAp->isNotEmpty())
                                            <span class="sisi-sr-item__tags">
                                                @foreach ($tiposAp as $t)
                                                    @if (isset($tipoMeta[$t]))
                                                        <span><i class="fa {{ $tipoMeta[$t]['icon'] }}" aria-hidden="true"></i>{{ $tipoMeta[$t]['label'] }}</span>
                                                    @endif
                                                @endforeach
                                            </span>
                                        @endif
                                    </span>
                                    <span class="sisi-sr-item__go"><span>Ver aporte</span><i class="fa fa-chevron-right" aria-hidden="true"></i></span>
                                </a>
                            </li>
                        @endif
                    @endforeach
                </ul>

                @if ($resultados->hasPages())
                    <nav class="sisi-sr-pages" aria-label="Más resultados">
                        @if ($resultados->onFirstPage())
                            <span class="sisi-sr-btn is-disabled" aria-disabled="true"><i class="fa fa-chevron-left" aria-hidden="true"></i>Anteriores</span>
                        @else
                            <a class="sisi-sr-btn" href="{{ $resultados->previousPageUrl() }}"><i class="fa fa-chevron-left" aria-hidden="true"></i>Anteriores</a>
                        @endif
                        <span class="sisi-sr-pages__info">Página {{ $resultados->currentPage() }} de {{ $resultados->lastPage() }}</span>
                        @if ($resultados->hasMorePages())
                            <a class="sisi-sr-btn sisi-sr-btn--solid" href="{{ $resultados->nextPageUrl() }}">Siguientes<i class="fa fa-chevron-right" aria-hidden="true"></i></a>
                        @else
                            <span class="sisi-sr-btn is-disabled" aria-disabled="true">Siguientes<i class="fa fa-chevron-right" aria-hidden="true"></i></span>
                        @endif
                    </nav>
                @endif
            @endif
        @endif
    </div>

    {{-- Modal de imagen (resultados de materiales) --}}
    <div class="modal fade" id="sisiSrImageModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-centered">
            <div class="modal-content border-0 rounded-4 overflow-hidden">
                <div class="modal-header border-0 pb-0">
                    <h6 class="modal-title text-truncate"><i class="fa fa-image me-1"></i><span data-img-name></span></h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body p-0 text-center bg-dark">
                    <img src="" alt="" class="img-fluid" style="max-height:80vh;" data-img-el>
                </div>
            </div>
        </div>
    </div>

    <script>
        (function () {
            var list = document.querySelector('[data-sisi-results]');
            if (!list) return;

            // "Escuchar": abre el reproductor de esa fila (uno a la vez) y lo inicia.
            list.addEventListener('click', function (e) {
                var btn = e.target.closest('[data-play]');
                if (btn) {
                    var li = btn.closest('.sisi-sr-file');
                    var player = li.querySelector('.sisi-sr-player');
                    var toggle = player.querySelector('.audio-player-toggle');
                    if (!player.hidden) { if (toggle) toggle.click(); return; }
                    list.querySelectorAll('.sisi-sr-player:not([hidden])').forEach(function (p) {
                        var a = p.querySelector('audio'); if (a) a.pause();
                        p.hidden = true;
                        var b = p.closest('.sisi-sr-file').querySelector('[data-play]');
                        b.setAttribute('aria-expanded', 'false'); b.classList.remove('is-on');
                    });
                    player.hidden = false;
                    btn.setAttribute('aria-expanded', 'true'); btn.classList.add('is-on');
                    if (toggle) toggle.click();
                    return;
                }
                var img = e.target.closest('[data-img]');
                if (img) {
                    var modal = document.getElementById('sisiSrImageModal');
                    modal.querySelector('[data-img-el]').src = img.dataset.fullUrl;
                    modal.querySelector('[data-img-name]').textContent = img.dataset.nombre || 'Imagen';
                    bootstrap.Modal.getOrCreateInstance(modal).show();
                }
            });
            document.getElementById('sisiSrImageModal').addEventListener('hidden.bs.modal', function () {
                this.querySelector('[data-img-el]').src = '';
            });
        })();
    </script>


    @include('sisichakuna.partials.buscar-sugerencias')
    @include('partials.home-preview-modal')
@endsection
