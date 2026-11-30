@extends('layouts.padre')
@section('titulo', '- ' . ($category->display_name ?? 'Detalle de registro'))

@section('estilos')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js"></script>
@endsection

@section('contenido')
    @php
        // Ancestros (sin el registro actual) = la "herencia" del registro.
        $ancestros = $breadcrumbs->slice(0, -1);
        $subRegistros = $category->children; // ya filtrados a activos en el controlador
        $aportaciones = $category->aportaciones;

        $tipoMeta = [
            'pdf' => ['label' => 'PDF', 'color' => 'danger', 'icon' => 'fa-file-pdf'],
            'doc' => ['label' => 'Word', 'color' => 'primary', 'icon' => 'fa-file-word'],
            'audio' => ['label' => 'Audio', 'color' => 'success', 'icon' => 'fa-music'],
            'video' => ['label' => 'Video', 'color' => 'warning', 'icon' => 'fa-video'],
            'imagen' => ['label' => 'Imagen', 'color' => 'info', 'icon' => 'fa-image'],
        ];
        $idiomaLabel = $category->idioma ? (\App\Models\sisipedia\Category::IDIOMAS[$category->idioma] ?? ucfirst($category->idioma)) : null;
        // Muchas descripciones solo repiten el nombre con su numeración ("4.1 Vestido"): no aportan nada.
        $descripcion = trim((string) $category->description);
        if ($descripcion !== '' && mb_strtolower(\App\Models\sisipedia\Category::stripLegacyOntologyPrefix($descripcion)) === mb_strtolower($category->display_name)) {
            $descripcion = '';
        }
        $nFiles = $category->files->count();
        $nSubs = $subRegistros->count();
        $nAps = $aportaciones->count();

        // Contadores: solo si la columna ya existe en esta base (en producción, tras el .sql).
        $Contador = \App\Services\ContadorSisipedia::class;
        $hayContadores = array_key_exists('visitas', $category->getAttributes());
        $descargasTotal = (int) $category->files->sum('descargas')
            + (int) $aportaciones->flatMap->archivos->sum('descargas');
    @endphp

    @include('partials.lib-hero', [
        'heroBg' => asset('img/fondo/Fondo-sisipedia.webp'),
        'heroBgAlt' => 'Fondo Sisipedia',
        'heroEyebrow' => 'Sisipedia',
        'heroTitle' => $category->display_name ?? 'Detalle del registro',
        'heroTitleSmall' => true,
        'heroCompact' => true,
        'heroSearchRoute' => route('sisipedia.buscar'),
        'heroSearchName' => 'q',
        'heroSearchPlaceholder' => 'Busca un tema: plantas medicinales, fiestas, tejido…',
    ])

    <div class="container sisi-reg">
        {{-- ── Migas: desplazables en horizontal en celulares, nunca ensanchan la página ── --}}
        <nav aria-label="Ruta del registro" class="sisi-reg__crumbs sisipedia-reveal-onload">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item">
                    <a href="{{ route('public.sisi') }}"><i class="fa fa-home me-1"></i>Registros</a>
                </li>
                @foreach ($breadcrumbs as $item)
                    @if ($loop->last)
                        <li class="breadcrumb-item active" aria-current="page">{{ $item->display_name }}</li>
                    @else
                        <li class="breadcrumb-item">
                            <a href="{{ route('sisipedia.categories.show', $item) }}">{{ $item->display_name }}</a>
                        </li>
                    @endif
                @endforeach
            </ol>
        </nav>

        <div class="row g-3 g-lg-4 align-items-start">
            {{-- ══ Columna principal ══════════════════════════════════════ --}}
            <div class="col-lg-8 sisi-min-0">

                {{-- Cabecera del registro --}}
                <section class="sisi-card sisi-reg__head sisipedia-reveal-onload">
                    @if ($ancestros->isNotEmpty())
                        <p class="sisi-reg__lineage">
                            <i class="fa fa-sitemap" aria-hidden="true"></i>
                            <span class="visually-hidden">Pertenece a:</span>
                            @foreach ($ancestros as $anc)
                                {{-- Sin numeral romano del área y con tildes corregidas, igual que en la búsqueda --}}
                                <a href="{{ route('sisipedia.categories.show', $anc) }}">{{ \App\Http\Controllers\sisipedia\BusquedaController::nombre($anc->name, $anc->parent_id === null) }}</a>
                                @unless ($loop->last)<span aria-hidden="true">›</span>@endunless
                            @endforeach
                        </p>
                    @endif

                    {{-- Título y contadores en una línea (en celular los contadores bajan debajo).
                         Los contadores en 0 no se muestran: "0 descargas" no informa, desanima. --}}
                    @php
                        $nVisitas = $hayContadores ? (int) $category->visitas : 0;
                        $nDescargas = $hayContadores ? $descargasTotal : 0;
                    @endphp
                    <div class="sisi-reg__titlerow">
                        <h1 class="sisi-reg__title">{{ $category->display_name }}</h1>
                        {{-- Contadores públicos, discretos (texto pequeño y gris); en 0 no se muestran. --}}
                        @if ($nVisitas > 0 || $nDescargas > 0)
                            <p class="sisi-reg__stats">
                                @if ($nVisitas > 0)
                                    <span><i class="fa fa-eye" aria-hidden="true"></i>{{ $Contador::formato($nVisitas) }} {{ $nVisitas === 1 ? 'visita' : 'visitas' }}</span>
                                @endif
                                @if ($nDescargas > 0)
                                    <span><i class="fa fa-download" aria-hidden="true"></i>{{ $Contador::formato($nDescargas) }} {{ $nDescargas === 1 ? 'descarga' : 'descargas' }}</span>
                                @endif
                            </p>
                        @endif
                    </div>

                    @if ($descripcion !== '')
                        <p class="sisi-reg__desc">{{ $descripcion }}</p>
                    @endif

                    @if ($category->fecha || $idiomaLabel || $category->localidad)
                        <ul class="sisi-reg__facts">
                            @if ($category->fecha)
                                <li><i class="fa fa-calendar" aria-hidden="true"></i>{{ $category->fecha->format('d/m/Y') }}</li>
                            @endif
                            @if ($idiomaLabel)
                                <li><i class="fa fa-language" aria-hidden="true"></i>{{ $idiomaLabel }}</li>
                            @endif
                            @if ($category->localidad)
                                <li><i class="fa fa-map-marker-alt" aria-hidden="true"></i>{{ $category->localidad }}</li>
                            @endif
                        </ul>
                    @endif

                    {{-- Resumen en palabras simples; cada enlace lleva a su sección. Solo los que tienen algo. --}}
                    @if ($nFiles || $nSubs || $nAps)
                        <nav class="sisi-reg__jump" aria-label="En este registro">
                            @if ($nFiles)
                                <a href="#sisi-files">
                                    <i class="fa fa-paperclip" aria-hidden="true"></i>{{ $nFiles }} {{ $nFiles === 1 ? 'material' : 'materiales' }}
                                </a>
                            @endif
                            @if ($nSubs)
                                <a href="#sisi-subs">
                                    <i class="fa fa-folder" aria-hidden="true"></i>{{ $nSubs }} {{ $nSubs === 1 ? 'subtema' : 'subtemas' }}
                                </a>
                            @endif
                            @if ($nAps)
                                <a href="#sisipedia-aportaciones-section">
                                    <i class="fa fa-comments" aria-hidden="true"></i>{{ $nAps }} {{ $nAps === 1 ? 'aporte' : 'aportes' }}
                                </a>
                            @endif
                        </nav>
                    @endif
                </section>

                {{-- Materiales del registro (curados por el equipo).
                     Lista compacta: una fila por archivo, aunque el registro tenga 20+.
                     El reproductor de audio solo se abre al tocar "Escuchar" (uno a la vez);
                     con muchos archivos aparecen filtros por tipo, buscador y "Mostrar más". --}}
                @if ($category->files->isNotEmpty())
                    @php
                        $filesPorTipo = $category->files->groupBy('tipo');
                        $plural = ['pdf' => 'PDF', 'doc' => 'Word', 'audio' => 'Audios', 'video' => 'Videos', 'imagen' => 'Imágenes'];
                        $mostrarInicial = 8;
                    @endphp
                    <section class="sisi-card sisi-gap sisipedia-reveal-onload" id="sisi-files" aria-labelledby="sisi-files-title"
                             data-sisi-files data-visible="{{ $mostrarInicial }}">
                        <h2 class="sisi-section-title" id="sisi-files-title">
                            <i class="fa fa-paperclip" aria-hidden="true"></i>Materiales
                            <span class="sisi-count">{{ $nFiles }}</span>
                        </h2>
                        <p class="sisi-help">
                            Toca <strong>Escuchar</strong> o <strong>Ver</strong> para abrirlo aquí, o
                            <i class="fa fa-download" aria-hidden="true"></i><span class="visually-hidden">el botón de descarga</span>
                            para guardarlo en tu equipo.
                        </p>

                        @if ($filesPorTipo->count() > 1 || $nFiles > $mostrarInicial)
                            <div class="sisi-files__tools">
                                @if ($filesPorTipo->count() > 1)
                                    <div class="sisi-files__filters" role="group" aria-label="Filtrar por tipo">
                                        <button type="button" class="is-active" data-filter="" aria-pressed="true">
                                            Todos <span>{{ $nFiles }}</span>
                                        </button>
                                        @foreach ($filesPorTipo as $tipo => $grupo)
                                            @php $tm = $tipoMeta[$tipo] ?? ['icon' => 'fa-file', 'color' => 'secondary']; @endphp
                                            <button type="button" data-filter="{{ $tipo }}" aria-pressed="false">
                                                <i class="fa {{ $tm['icon'] }} text-{{ $tm['color'] }}" aria-hidden="true"></i>
                                                {{ $plural[$tipo] ?? ucfirst($tipo) }} <span>{{ $grupo->count() }}</span>
                                            </button>
                                        @endforeach
                                    </div>
                                @endif
                                @if ($nFiles > $mostrarInicial)
                                    <label class="sisi-files__search">
                                        <i class="fa fa-search" aria-hidden="true"></i>
                                        <span class="visually-hidden">Buscar material por nombre</span>
                                        <input type="search" placeholder="Buscar por nombre…" data-search autocomplete="off">
                                    </label>
                                @endif
                            </div>
                        @endif

                        <ul class="sisi-files" data-list>
                            @php $audioIndex = 0; @endphp
                            @foreach ($category->files as $archivo)
                                @php
                                    $m = $tipoMeta[$archivo->tipo] ?? ['label' => ucfirst($archivo->tipo), 'color' => 'secondary', 'icon' => 'fa-file'];
                                    // Nombre para personas (sin "053 - 16NOV16 - MS - NI …"); el original queda en el filtro y al pasar el mouse.
                                    $nombre = $archivo->nombre_legible;
                                    $driveUrl = \App\Services\GoogleDriveService::getUrl($archivo->drive_id);
                                    $downloadUrl = route('sisipedia.descargar.material', $archivo);
                                    $thumb = in_array($archivo->tipo, ['imagen', 'video'], true)
                                        ? \App\Services\GoogleDriveService::getThumbnailUrl($archivo->drive_id, 120)
                                        : null;
                                    $nEsc = (int) ($escuchas[$archivo->id] ?? 0);
                                    $nDes = $hayContadores ? (int) $archivo->descargas : 0;
                                @endphp
                                @if ($archivo->tipo === 'audio')
                                    @php $audioIndex++; @endphp
                                    <li class="sisi-file sisi-file--sc" data-tipo="audio" data-nombre="{{ mb_strtolower(\Illuminate\Support\Str::ascii($nombre . ' ' . $archivo->nombre_original)) }}">
                                        <div class="sc-row"
                                             data-radio-src="{{ route('sisipedia.audio.stream', $archivo) }}"
                                             data-radio-title="{{ $nombre }}"
                                             data-radio-category="{{ $category->display_name }}"
                                             data-radio-category-url="{{ route('sisipedia.categories.show', $category) }}"
                                             data-radio-download="{{ $downloadUrl }}">
                                            <button type="button" class="sc-row__thumb" data-radio-play aria-label="Escuchar {{ $nombre }}">
                                                <i class="fa fa-music sc-row__icon-rest" aria-hidden="true"></i>
                                                <i class="fa fa-play sc-row__icon-play" aria-hidden="true"></i>
                                                <span class="sc-eq" aria-hidden="true"><span></span><span></span><span></span></span>
                                            </button>
                                            <span class="sc-row__num">{{ $audioIndex }}</span>
                                            <div class="sc-row__main">
                                                <div class="sc-row__line" title="{{ $archivo->nombre_original ?: $nombre }}">
                                                    <span class="sc-row__title">{{ $nombre }}</span>
                                                </div>
                                                <div class="sc-row__sub">
                                                    Audio @if ($nEsc > 0)· {{ $Contador::formato($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}@endif @if ($nDes > 0)· {{ $Contador::formato($nDes) }} {{ $nDes === 1 ? 'descarga' : 'descargas' }}@endif
                                                </div>
                                            </div>
                                            <div class="sc-row__right">
                                                @if ($nEsc > 0)
                                                    <span class="sc-row__stat" title="{{ number_format($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}">
                                                        <i class="fa fa-play" style="font-size:.6rem;" aria-hidden="true"></i> {{ $Contador::formato($nEsc) }}
                                                    </span>
                                                @endif
                                                <div class="sc-row__actions">
                                                    <button type="button" class="sc-icon-btn" data-radio-queue-add title="Añadir a la cola" aria-label="Añadir {{ $nombre }} a la cola">
                                                        <i class="fa fa-plus" aria-hidden="true"></i>
                                                    </button>
                                                    <a href="{{ $downloadUrl }}" class="sc-icon-btn" title="Descargar" aria-label="Descargar {{ $nombre }}">
                                                        <i class="fa fa-download" aria-hidden="true"></i>
                                                    </a>
                                                    <a href="{{ $driveUrl }}" target="_blank" rel="noopener" class="sc-icon-btn" title="Abrir en Google Drive" aria-label="Abrir {{ $nombre }} en Google Drive">
                                                        <i class="fa fa-external-link-alt" aria-hidden="true"></i>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </li>
                                @else
                                    <li class="sisi-file" data-tipo="{{ $archivo->tipo }}" data-nombre="{{ mb_strtolower(\Illuminate\Support\Str::ascii($nombre . ' ' . $archivo->nombre_original)) }}">
                                        <div class="sisi-file__row">
                                            <span class="sisi-file__icon bg-{{ $m['color'] }} bg-opacity-10 text-{{ $m['color'] }}" aria-hidden="true">
                                                @if ($thumb)
                                                    <img src="{{ $thumb }}" alt="" loading="lazy" onerror="this.remove()">
                                                @endif
                                                <i class="fa {{ $m['icon'] }}"></i>
                                            </span>
                                            <span class="sisi-file__text">
                                                <span class="sisi-file__name" title="{{ $archivo->nombre_original ?: $nombre }}">{{ $nombre }}</span>
                                                <span class="sisi-file__type">
                                                    {{ $m['label'] }}@if ($nEsc > 0) · {{ $Contador::formato($nEsc) }} {{ $nEsc === 1 ? 'escucha' : 'escuchas' }}@endif @if ($nDes > 0) · {{ $Contador::formato($nDes) }} {{ $nDes === 1 ? 'descarga' : 'descargas' }}@endif
                                                </span>
                                            </span>
                                            <span class="sisi-file__actions">
                                                @if ($archivo->tipo === 'pdf')
                                                    <button type="button" class="btn btn-sm btn-outline-{{ $m['color'] }} sisipedia-open-preview-modal"
                                                            data-preview="{{ \App\Services\GoogleDriveService::getPreviewUrl($archivo->drive_id) }}"
                                                            data-nombre="{{ $nombre }}" data-drive="{{ $driveUrl }}" data-download="{{ $downloadUrl }}"
                                                            aria-label="Ver {{ $nombre }}">
                                                        <i class="fa fa-eye" aria-hidden="true"></i><span class="sisi-file__lbl">Ver</span>
                                                    </button>
                                                @elseif ($archivo->tipo === 'imagen')
                                                    <button type="button" class="btn btn-sm btn-outline-{{ $m['color'] }} sisipedia-img-preview-trigger"
                                                            data-full-url="{{ \App\Services\GoogleDriveService::getThumbnailUrl($archivo->drive_id, 1400) }}"
                                                            data-nombre="{{ $nombre }}" aria-label="Ver {{ $nombre }}">
                                                        <i class="fa fa-eye" aria-hidden="true"></i><span class="sisi-file__lbl">Ver</span>
                                                    </button>
                                                @elseif ($archivo->tipo === 'video')
                                                    <button type="button" class="btn btn-sm btn-outline-{{ $m['color'] }}"
                                                            onclick="abrirVistaPreviaVideo({{ \Illuminate\Support\Js::from(route('sisipedia.video.stream', $archivo)) }}, {{ \Illuminate\Support\Js::from($nombre) }}, {{ \Illuminate\Support\Js::from($driveUrl) }})"
                                                            aria-label="Ver video {{ $nombre }}">
                                                        <i class="fa fa-play" aria-hidden="true"></i><span class="sisi-file__lbl">Ver</span>
                                                    </button>
                                                @else
                                                    <a href="{{ $driveUrl }}" target="_blank" rel="noopener" class="btn btn-sm btn-outline-{{ $m['color'] }}"
                                                       aria-label="Abrir {{ $nombre }}">
                                                        <i class="fa fa-external-link-alt" aria-hidden="true"></i><span class="sisi-file__lbl">Abrir</span>
                                                    </a>
                                                @endif
                                                <a href="{{ $downloadUrl }}" class="btn btn-sm btn-{{ $m['color'] }}"
                                                   title="Descargar" aria-label="Descargar {{ $nombre }}">
                                                    <i class="fa fa-download" aria-hidden="true"></i>
                                                </a>
                                            </span>
                                        </div>
                                    </li>
                                @endif
                            @endforeach
                        </ul>

                        <p class="sisi-files__none" data-none hidden>No hay materiales con ese nombre.</p>
                        @if ($nFiles > $mostrarInicial)
                            <button type="button" class="btn btn-light w-100 sisi-files__more" data-more></button>
                        @endif
                    </section>
                @endif
            </div>

            {{-- ══ Lateral: sub-registros (herencia hacia abajo) ═══════════ --}}
            <aside class="col-lg-4 sisi-min-0 sisi-reg__aside" aria-labelledby="sisi-subs-title">
                <section class="sisi-card sisi-card--flush sisipedia-reveal-onload" id="sisi-subs">
                    <header class="sisi-subs__head">
                        <h2 class="sisi-section-title mb-0" id="sisi-subs-title">
                            <i class="fa fa-folder-open" aria-hidden="true"></i>Subtemas
                        </h2>
                        @if ($subRegistros->isNotEmpty())
                            <span class="sisi-count">{{ $subRegistros->count() }}</span>
                        @endif
                    </header>

                    @if ($subRegistros->isNotEmpty())
                        <ul class="sisi-subs">
                            @foreach ($subRegistros as $child)
                                @php
                                    $tiposHijo = $child->files->pluck('tipo')->unique();
                                    $descHijo = trim((string) $child->description);
                                    if ($descHijo !== '' && mb_strtolower(\App\Models\sisipedia\Category::stripLegacyOntologyPrefix($descHijo)) === mb_strtolower($child->display_name)) {
                                        $descHijo = '';
                                    }
                                @endphp
                                <li>
                                    <a href="{{ route('sisipedia.categories.show', $child) }}" class="sisipedia-child-card">
                                        <span class="sisi-subs__icon" aria-hidden="true"><i class="fa fa-folder"></i></span>
                                        <span class="sisi-min-0 flex-grow-1">
                                            <span class="sisi-subs__name">{{ $child->display_name }}</span>
                                            @if ($descHijo !== '')
                                                <span class="sisi-subs__desc">{{ Str::limit($descHijo, 70) }}</span>
                                            @endif
                                            @if ($tiposHijo->isNotEmpty() || $child->aportaciones_count)
                                                <span class="sisi-subs__tags">
                                                    @foreach ($tiposHijo as $t)
                                                        @php $tm = $tipoMeta[$t] ?? null; @endphp
                                                        @if ($tm)
                                                            <span class="text-{{ $tm['color'] }}" title="{{ $tm['label'] }}"><i class="fa {{ $tm['icon'] }}"></i></span>
                                                        @endif
                                                    @endforeach
                                                    @if ($child->aportaciones_count)
                                                        <span class="sisi-subs__ap" title="Aportaciones">
                                                            <i class="fa fa-comments"></i>{{ $child->aportaciones_count }}
                                                        </span>
                                                    @endif
                                                </span>
                                            @endif
                                        </span>
                                        <i class="fa fa-chevron-right sisi-subs__chev" aria-hidden="true"></i>
                                    </a>
                                </li>
                            @endforeach
                        </ul>
                    @else
                        <p class="sisi-empty sisi-empty--sm">
                            <i class="fa fa-folder-open" aria-hidden="true"></i>
                            Este tema no tiene subtemas.
                        </p>
                    @endif

                    @if ($category->parent)
                        <a href="{{ route('sisipedia.categories.show', $category->parent) }}" class="sisi-subs__up">
                            <i class="fa fa-arrow-up me-1" aria-hidden="true"></i>Volver a {{ $category->parent->display_name }}
                        </a>
                    @endif
                </section>
            </aside>
        </div>

        {{-- ══ Aportaciones de ESTE registro ═════════════════════════════ --}}
        <section class="sisi-card sisi-gap" id="sisipedia-aportaciones-section" aria-labelledby="sisi-ap-title">
            <header class="sisi-ap-head">
                <h2 class="sisi-section-title" id="sisi-ap-title">
                    <i class="fa fa-comments" aria-hidden="true"></i>Aportes de la comunidad
                    @if ($nAps)
                        <span class="sisi-count">{{ $nAps }}</span>
                    @endif
                </h2>
            </header>

            @include('sisichakuna.partials.aporte-form', [
                'action' => route('sisipedia.categories.aportaciones.store', $category),
                'prefijo' => 'ap',
                'titulo' => '¿Sabes algo sobre ' . $category->display_name . '?',
                'ayuda' => 'Compártelo: escribe y sube fotos, audios, videos o documentos.',
            ])

            @if (session('success'))
                <p class="sisi-alerta sisi-alerta--ok" role="status">
                    <i class="fa fa-check-circle" aria-hidden="true"></i>{{ session('success') }}
                </p>
            @endif

            {{-- Lista --}}
            <div class="sisi-ap-list">
                @forelse ($aportaciones as $aportacion)
                    <div class="sisipedia-aportacion-item sisi-ancla" id="aporte-{{ $aportacion->id }}">
                        @include('sisichakuna.partials.aportacion-card', [
                            'aportacion' => $aportacion,
                            'archivos' => $aportacion->archivos,
                        ])
                    </div>
                @empty
                    <div class="sisi-empty">
                        <i class="fa fa-comments" aria-hidden="true"></i>
                        <p class="mb-1 fw-semibold">Todavía nadie ha compartido un aporte aquí.</p>
                        <p class="small mb-0">Puedes ser la primera persona: toca <strong>Quiero aportar</strong>.</p>
                    </div>
                @endforelse
            </div>
        </section>
    </div>

    <script>
        /** Materiales: filtro por tipo, búsqueda, "Mostrar más" y reproductor bajo demanda */
        document.querySelectorAll('[data-sisi-files]').forEach(function (box) {
            var items = Array.from(box.querySelectorAll('.sisi-file'));
            var limit = parseInt(box.getAttribute('data-visible'), 10) || items.length;
            var moreBtn = box.querySelector('[data-more]');
            var none = box.querySelector('[data-none]');
            var search = box.querySelector('[data-search]');
            var state = { tipo: '', q: '', all: false };

            function norm(s) {
                return (s || '').toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
            }

            function render() {
                var matches = items.filter(function (li) {
                    return (!state.tipo || li.dataset.tipo === state.tipo)
                        && (!state.q || li.dataset.nombre.indexOf(state.q) !== -1);
                });
                // Al filtrar o buscar se muestra todo lo que coincide; el recorte solo aplica a "Todos".
                var cap = (state.all || state.tipo || state.q) ? Infinity : limit;
                items.forEach(function (li) { li.hidden = true; });
                matches.forEach(function (li, i) { li.hidden = i >= cap; });
                if (none) none.hidden = matches.length > 0;
                if (moreBtn) {
                    var rest = matches.length - Math.min(cap, matches.length);
                    moreBtn.hidden = rest <= 0;
                    moreBtn.innerHTML = '<i class="fa fa-chevron-down me-1" aria-hidden="true"></i>Mostrar ' +
                        (rest === 1 ? 'el material restante' : 'los ' + rest + ' materiales restantes');
                }
            }

            box.querySelectorAll('[data-filter]').forEach(function (btn) {
                btn.addEventListener('click', function () {
                    state.tipo = btn.dataset.filter;
                    box.querySelectorAll('[data-filter]').forEach(function (b) {
                        b.classList.toggle('is-active', b === btn);
                        b.setAttribute('aria-pressed', b === btn ? 'true' : 'false');
                    });
                    render();
                });
            });
            if (search) {
                search.addEventListener('input', function () { state.q = norm(search.value.trim()); render(); });
            }
            if (moreBtn) {
                moreBtn.addEventListener('click', function () { state.all = true; render(); });
            }

            // "Escuchar": abre el reproductor de esa fila y lo inicia; cierra el que estuviera abierto.
            box.addEventListener('click', function (e) {
                var btn = e.target.closest('[data-play]');
                if (!btn) return;
                var li = btn.closest('.sisi-file');
                var player = li.querySelector('.sisi-file__player');
                var abierto = !player.hidden;
                box.querySelectorAll('.sisi-file__player').forEach(function (p) {
                    if (p === player) return;
                    if (!p.hidden) {
                        var a = p.querySelector('audio');
                        if (a) a.pause();
                        p.hidden = true;
                        var b = p.closest('.sisi-file').querySelector('[data-play]');
                        b.setAttribute('aria-expanded', 'false');
                        b.classList.remove('active');
                    }
                });
                var toggle = player.querySelector('.audio-player-toggle');
                if (abierto) {
                    // Segundo toque: el botón funciona como play/pausa del reproductor abierto.
                    if (toggle) toggle.click();
                    return;
                }
                player.hidden = false;
                btn.setAttribute('aria-expanded', 'true');
                btn.classList.add('active');
                if (toggle) toggle.click();
            });

            render();
        });

    </script>

    {{-- Animaciones GSAP: entrada al cargar + revelado al hacer scroll --}}
    <script>
        (function () {
            var prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

            function ensureGsap(callback) {
                if (typeof gsap !== 'undefined') { callback(); return; }
                var script = document.createElement('script');
                script.src = 'https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js';
                script.onload = callback;
                document.head.appendChild(script);
            }

            if (prefersReducedMotion) return;

            var onloadTargets = document.querySelectorAll('.sisipedia-reveal-onload');
            if (onloadTargets.length) {
                ensureGsap(function () {
                    gsap.from(onloadTargets, { opacity: 0, y: 18, duration: 0.55, stagger: 0.1, ease: 'power2.out', clearProps: 'all' });
                    var cards = document.querySelectorAll('.sisipedia-child-card');
                    if (cards.length) {
                        gsap.from(cards, { opacity: 0, y: 14, duration: 0.4, stagger: 0.05, ease: 'power2.out', delay: 0.25, clearProps: 'all' });
                    }
                });
            }

            var section = document.getElementById('sisipedia-aportaciones-section');
            var items = section ? section.querySelectorAll('.sisipedia-aportacion-item') : [];
            if (!items.length) return;
            var animate = function () {
                gsap.from(items, { opacity: 0, y: 24, duration: 0.5, stagger: 0.08, ease: 'power2.out', clearProps: 'all' });
            };
            if ('IntersectionObserver' in window) {
                new IntersectionObserver(function (entries, obs) {
                    if (entries.some(function (en) { return en.isIntersecting; })) {
                        ensureGsap(animate);
                        obs.disconnect();
                    }
                }, { threshold: 0.12 }).observe(section);
            } else {
                ensureGsap(animate);
            }
        })();
    </script>


    @include('sisichakuna.partials.aportacion-assets')
    @include('partials.home-preview-modal')
@endsection
