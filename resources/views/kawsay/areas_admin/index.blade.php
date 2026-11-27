@extends('layouts.app')
@section('titulo', '- Panel Kawsay')

{{--
    Panel Kawsay (ruta adminKawsay): una pestaña por área, siempre a la vista; se ve un área a la vez
    con sus temas, buscador y filtros. La pestaña activa queda en la URL (#area-ID),
    así se puede enlazar directo a un área y al recargar no se pierde.
    Estilos: resources/sass/admin/modules/_kawsay.scss (.kac-*)
--}}

@section('contenido')

    @php
        $totalTipos = count($tiposContenido);
        $resumenTema = [];
        foreach ($areas as $a) {
            foreach ($a->temas as $t) {
                $porTipo = $conteos[$t->id] ?? [];
                $resumenTema[$t->id] = ['porTipo' => $porTipo, 'total' => array_sum($porTipo), 'cubiertos' => count($porTipo)];
            }
        }
        $resumenArea = [];
        foreach ($areas as $a) {
            $n = $a->temas->count();
            $con = $a->temas->filter(fn ($t) => $resumenTema[$t->id]['total'] > 0)->count();
            $resumenArea[$a->id] = [
                'temas' => $n,
                'con' => $con,
                'sin' => $n - $con,
                'archivos' => $a->temas->sum(fn ($t) => $resumenTema[$t->id]['total']),
                'pct' => $n ? round($con / $n * 100) : 0,
            ];
        }
    @endphp

    @php
        $totalArchivos = array_sum(array_column($resumenArea, 'archivos'));
        $totalTemas = array_sum(array_column($resumenArea, 'temas'));
        $totalSin = array_sum(array_column($resumenArea, 'sin'));
    @endphp
    {{-- Hero compacto: una banda baja; lo importante (las pestañas) queda a la vista sin bajar --}}
    <x-hero-banner titulo="Panel Kawsay" subtitulo="Áreas, temas y contenido del repositorio educativo"
        icono="fa-leaf" color="kawsay" :compacto="true">
        <x-slot:stats>
            <x-hero-stat icono="fa-file" :valor="$totalArchivos" etiqueta="archivos" />
            <x-hero-stat icono="fa-book" :valor="$totalTemas" etiqueta="temas" />
            <x-hero-stat icono="fa-exclamation-circle" :valor="$totalSin" etiqueta="sin contenido" />
        </x-slot:stats>
        <x-slot:actions>
            <a href="{{ route('kawsayareas.create') }}" class="btn btn-sm btn-light">
                <i class="fa fa-plus"></i> Nueva área
            </a>
            <a href="{{ route('kawsay') }}" target="_blank" rel="noopener" class="btn btn-sm btn-outline-light">
                <i class="fa fa-external-link"></i> Portal público
            </a>
        </x-slot:actions>
    </x-hero-banner>

    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    @error('area')
        <div class="alert alert-danger">{{ $message }}</div>
    @enderror

    @if ($areas->isEmpty())
        <div class="bv-crud-table-wrap">
            <div class="bv-empty-state">
                <i class="fa fa-th-large bv-empty-icon"></i>
                Todavía no hay áreas creadas.
            </div>
        </div>
    @else
        {{-- Pestañas: nombre + archivos; punto rojo si el área tiene temas sin contenido --}}
        <div class="kac-tabs" role="tablist" aria-label="Áreas" data-kac-tabs>
            @foreach ($areas as $area)
                @php $ra = $resumenArea[$area->id]; @endphp
                <button type="button" class="kac-tab {{ $loop->first ? 'is-activa' : '' }}" role="tab"
                        id="tab-area-{{ $area->id }}" aria-controls="area-{{ $area->id }}"
                        aria-selected="{{ $loop->first ? 'true' : 'false' }}" tabindex="{{ $loop->first ? '0' : '-1' }}"
                        style="--area-color: {{ $area->color ?: '#6e7d1e' }}">
                    <span class="kac-tab__circulo" aria-hidden="true">
                        @if ($area->imagen)
                            <img src="{{ asset($area->imagen) }}" alt="" loading="lazy">
                        @else
                            <i class="fa {{ \App\Services\KawsayTaxonomia::iconoAdmin($area->icono ?: 'fa-leaf') }}"></i>
                        @endif
                    </span>
                    <span class="kac-tab__nombre">{{ $area->nombre }}</span>
                    <span class="kac-tab__archivos" title="{{ $ra['archivos'] }} archivos">{{ number_format($ra['archivos']) }}</span>
                    @if ($ra['sin'] > 0)
                        <span class="kac-tab__alerta" title="{{ $ra['sin'] }} {{ $ra['sin'] === 1 ? 'tema sin contenido' : 'temas sin contenido' }}">
                            <span class="sr-only">{{ $ra['sin'] }} sin contenido</span>
                        </span>
                    @endif
                </button>
            @endforeach
        </div>

        @foreach ($areas as $area)
            @php
                $temasArea = $area->temas;
                $ra = $resumenArea[$area->id];
            @endphp
            <section class="kac-panel" role="tabpanel" id="area-{{ $area->id }}" aria-labelledby="tab-area-{{ $area->id }}"
                     style="--area-color: {{ $area->color ?: '#6e7d1e' }}" @unless ($loop->first) hidden @endunless>

                {{-- Cabecera del área --}}
                <div class="kac-panel__head">
                    <div class="kac-panel__info">
                        <h2 class="kac-panel__titulo">
                            {{ $area->nombre }}
                            <span class="kac-panel__orden" title="Orden">#{{ $area->orden }}</span>
                        </h2>
                        @if ($area->descripcion)
                            <p class="kac-panel__desc">{{ $area->descripcion }}</p>
                        @endif
                        @if ($ra['temas'])
                            <div class="kac-progreso" title="{{ $ra['con'] }} de {{ $ra['temas'] }} temas tienen contenido">
                                <div class="kac-progreso__barra"><span style="width: {{ $ra['pct'] }}%;"></span></div>
                                <span class="kac-progreso__texto">
                                    <strong>{{ $ra['con'] }}</strong> de {{ $ra['temas'] }} temas con contenido
                                    · <strong>{{ $ra['archivos'] }}</strong> {{ $ra['archivos'] === 1 ? 'archivo' : 'archivos' }}
                                </span>
                            </div>
                        @endif
                    </div>
                    <div class="kac-panel__acciones">
                        <a href="{{ route('kawsaytemas.create', ['area' => $area->id]) }}" class="btn btn-sm btn-primary">
                            <i class="fa fa-plus"></i> Agregar tema
                        </a>
                        <a href="{{ route('kawsay.area', $area->slug) }}" target="_blank" class="btn btn-sm btn-outline-secondary" title="Ver en el sitio">
                            <i class="fa fa-eye"></i>
                        </a>
                        <a href="{{ route('kawsayareas.edit', $area) }}" class="btn btn-sm btn-outline-secondary" title="Editar área">
                            <i class="fa fa-pencil"></i>
                        </a>
                        <form action="{{ route('kawsayareas.destroy', $area) }}" method="POST" class="d-inline"
                            data-confirm-delete="¿Eliminar &quot;{{ $area->nombre }}&quot;?"
                            data-confirm-delete-text="Solo se puede si no tiene temas asociados.">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-outline-danger" title="Eliminar área">
                                <i class="fa fa-trash"></i>
                            </button>
                        </form>
                    </div>
                </div>

                @if ($ra['temas'])
                    {{-- Buscar y filtrar dentro de esta área --}}
                    <div class="kac-toolbar">
                        <div class="kac-buscar">
                            <i class="fa fa-search" aria-hidden="true"></i>
                            <input type="search" class="form-control form-control-sm" placeholder="Buscar un tema…"
                                   aria-label="Buscar un tema en {{ $area->nombre }}" data-kac-buscar autocomplete="off">
                        </div>
                        <div class="kac-filtros" role="group" aria-label="Filtrar temas">
                            <button type="button" class="kac-filtro is-activo" data-filtro="todos" aria-pressed="true">Todos <span>{{ $ra['temas'] }}</span></button>
                            <button type="button" class="kac-filtro" data-filtro="vacio" aria-pressed="false">Sin contenido <span>{{ $ra['sin'] }}</span></button>
                            <button type="button" class="kac-filtro" data-filtro="con" aria-pressed="false">Con contenido <span>{{ $ra['con'] }}</span></button>
                        </div>
                        <span class="kac-leyenda" title="Cada ícono es un tipo de contenido: encendido = tiene archivos (el número es la cantidad); apagado = falta.">
                            <i class="fa fa-circle-info" aria-hidden="true"></i> ¿Qué son los íconos?
                        </span>
                    </div>
                @endif

                <div class="kac-temas">
                    @forelse ($temasArea as $tema)
                        @php
                            $r = $resumenTema[$tema->id];
                            $vacio = $r['total'] === 0;
                            $ratio = $r['cubiertos'] / max($totalTipos, 1);
                            $estado = $vacio ? 'vacio' : ($ratio >= .5 ? 'bueno' : 'parcial');
                        @endphp
                        <div class="kac-tema kac-tema--{{ $estado }}" data-estado="{{ $vacio ? 'vacio' : 'con' }}"
                             data-nombre="{{ mb_strtolower(\Illuminate\Support\Str::ascii($tema->titulo)) }}">
                            <div class="kac-tema__nombre">
                                <a href="{{ route('kawsaytemas.edit', $tema) }}" class="kac-tema__titulo">{{ $tema->titulo }}</a>
                                <span class="kac-tema__flags">
                                    <i class="fa fa-image {{ $tema->imagen ? 'is-on' : '' }}" title="{{ $tema->imagen ? 'Tiene portada' : 'Sin portada' }}"></i>
                                    <i class="fa fa-align-left {{ $tema->descripcion ? 'is-on' : '' }}" title="{{ $tema->descripcion ? 'Tiene descripción' : 'Sin descripción' }}"></i>
                                    <span class="kac-tema__coment {{ $tema->comentarios_count ? 'is-on' : '' }}" title="{{ $tema->comentarios_count }} {{ $tema->comentarios_count === 1 ? 'comentario' : 'comentarios' }}">
                                        <i class="fa fa-comment"></i>{{ $tema->comentarios_count }}
                                    </span>
                                </span>
                            </div>

                            <div class="kac-tipos" role="list" aria-label="Contenido por tipo">
                                @foreach ($tiposContenido as $slug => $tipo)
                                    @php $n = $r['porTipo'][$slug] ?? 0; @endphp
                                    <span class="kac-tipo {{ $n ? 'is-on' : '' }}" role="listitem"
                                        title="{{ $tipo['label'] }}: {{ $n ? $n . ($n === 1 ? ' archivo' : ' archivos') : 'sin archivos' }}">
                                        <i class="fa {{ \App\Services\KawsayTaxonomia::iconoAdmin($tipo['icono']) }}" aria-hidden="true"></i>
                                        @if ($n)<b>{{ $n }}</b>@endif
                                        <span class="sr-only">{{ $tipo['label'] }}: {{ $n }}</span>
                                    </span>
                                @endforeach
                            </div>

                            <div class="kac-tema__estado">
                                @if ($vacio)
                                    <span class="kac-badge kac-badge--vacio"><i class="fa fa-circle-exclamation"></i> Sin contenido</span>
                                @else
                                    <span class="kac-badge kac-badge--{{ $estado }}">
                                        <i class="fa fa-circle-check"></i> {{ $r['total'] }} {{ $r['total'] === 1 ? 'archivo' : 'archivos' }}
                                    </span>
                                    <small>{{ $r['cubiertos'] }} de {{ $totalTipos }} tipos</small>
                                @endif
                            </div>

                            <div class="kac-tema__acciones">
                                <a href="{{ route('kawsaytemas.edit', $tema) }}#contenido"
                                    class="btn btn-sm {{ $vacio ? 'btn-primary' : 'btn-outline-secondary' }}" title="Subir o gestionar contenido">
                                    <i class="fa fa-upload"></i> <span>{{ $vacio ? 'Agregar' : 'Gestionar' }}</span>
                                </a>
                                <a href="{{ route('kawsay.tema', [$area->slug, $tema->slug]) }}" target="_blank" class="btn btn-sm btn-outline-secondary" title="Ver en el sitio">
                                    <i class="fa fa-eye"></i>
                                </a>
                            </div>
                        </div>
                    @empty
                        <p class="kac-vacio">Todavía no tiene temas. Usa <strong>Agregar tema</strong>.</p>
                    @endforelse
                    <p class="kac-vacio" data-kac-sin-resultados hidden>Ningún tema coincide. Prueba con otra palabra o quita el filtro.</p>
                </div>
            </section>
        @endforeach
    @endif

    <script>
        /* Pestañas de áreas (con teclado: ← → Inicio Fin) + buscar/filtrar dentro del área.
           La pestaña activa queda en la URL (#area-ID) para enlazar o recargar sin perderla. */
        (function () {
            var tabs = Array.prototype.slice.call(document.querySelectorAll('.kac-tab'));
            if (!tabs.length) return;

            function activar(tab, enfocar) {
                tabs.forEach(function (t) {
                    var activa = t === tab;
                    t.classList.toggle('is-activa', activa);
                    t.setAttribute('aria-selected', activa ? 'true' : 'false');
                    t.tabIndex = activa ? 0 : -1;
                    document.getElementById(t.getAttribute('aria-controls')).hidden = !activa;
                });
                if (enfocar) tab.focus();
                tab.scrollIntoView({ block: 'nearest', inline: 'nearest' });
                history.replaceState(null, '', '#' + tab.getAttribute('aria-controls'));
            }

            tabs.forEach(function (tab, i) {
                tab.addEventListener('click', function () { activar(tab); });
                tab.addEventListener('keydown', function (e) {
                    var destino = null;
                    if (e.key === 'ArrowRight') destino = tabs[(i + 1) % tabs.length];
                    else if (e.key === 'ArrowLeft') destino = tabs[(i - 1 + tabs.length) % tabs.length];
                    else if (e.key === 'Home') destino = tabs[0];
                    else if (e.key === 'End') destino = tabs[tabs.length - 1];
                    if (destino) { e.preventDefault(); activar(destino, true); }
                });
            });

            var inicial = /^#area-\d+$/.test(location.hash) && document.querySelector('[aria-controls="' + location.hash.slice(1) + '"]');
            if (inicial) activar(inicial);

            function norm(t) { return (t || '').toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, ''); }

            document.querySelectorAll('.kac-panel').forEach(function (panel) {
                var estado = { filtro: 'todos', q: '' };
                var filas = panel.querySelectorAll('.kac-tema');
                var botones = panel.querySelectorAll('.kac-filtro');
                var buscador = panel.querySelector('[data-kac-buscar]');
                var vacio = panel.querySelector('[data-kac-sin-resultados]');

                function aplicar() {
                    var visibles = 0;
                    filas.forEach(function (fila) {
                        var ok = (estado.filtro === 'todos' || fila.getAttribute('data-estado') === estado.filtro)
                            && (estado.q === '' || fila.getAttribute('data-nombre').indexOf(estado.q) !== -1);
                        fila.classList.toggle('is-oculto', !ok);
                        if (ok) visibles++;
                    });
                    if (vacio) vacio.hidden = visibles > 0 || !filas.length;
                }

                botones.forEach(function (btn) {
                    btn.addEventListener('click', function () {
                        estado.filtro = btn.getAttribute('data-filtro');
                        botones.forEach(function (b) {
                            b.classList.toggle('is-activo', b === btn);
                            b.setAttribute('aria-pressed', b === btn ? 'true' : 'false');
                        });
                        aplicar();
                    });
                });
                if (buscador) {
                    var espera;
                    buscador.addEventListener('input', function () {
                        clearTimeout(espera);
                        espera = setTimeout(function () { estado.q = norm(buscador.value.trim()); aplicar(); }, 150);
                    });
                }
            });
        })();
    </script>

@endsection
