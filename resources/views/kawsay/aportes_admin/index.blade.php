@extends('layouts.app')
@section('titulo', '- Aportes Kawsay')

@section('contenido')
    @php
        use App\Models\KawsayAporte;
        $filtros = request()->only(['estado', 'tipo', 'rol', 'area', 'q']);
        $formatos = collect(KawsayAporte::TIPOS)->mapWithKeys(fn ($t) => [$t => \App\Services\KawsayTaxonomia::tipoContenido($t)['label'] ?? ucfirst($t)]);
        $hayFiltros = collect($filtros)->filter()->isNotEmpty();
        $tipos = ['imagen' => 'fa-picture-o', 'pdf' => 'fa-file-pdf-o', 'doc' => 'fa-file-word-o', 'audio' => 'fa-headphones', 'video' => 'fa-film'];
    @endphp

    <x-hero-banner titulo="Aportes de la comunidad" subtitulo="Lo que docentes, líderes y estudiantes comparten en las Fichas, Teoría, Presentaciones, Bibliografía y Experiencias de cada tema. Se publica al instante; aquí puedes ocultarlo, editarlo, moverlo de tema o eliminarlo."
        icono="fa-users" color="kawsay">
        <x-slot:stats>
            <x-hero-stat icono="fa-users" :valor="$conteo['total']" etiqueta="Aportes" />
            <x-hero-stat icono="fa-eye" :valor="$conteo['publicados']" etiqueta="Publicados" />
            <x-hero-stat icono="fa-eye-slash" :valor="$conteo['ocultos']" etiqueta="Ocultos" />
            <x-hero-stat icono="fa-paperclip" :valor="$conteo['archivos']" etiqueta="Archivos" />
        </x-slot:stats>
    </x-hero-banner>

    @if ($conteo['fallidos'])
        <div class="adm-callout adm-tone--danger mb-3">
            <span class="adm-callout__icon"><i class="fa fa-exclamation-triangle"></i></span>
            <div class="adm-callout__body">
                <span class="adm-callout__title">{{ $conteo['fallidos'] }} {{ $conteo['fallidos'] === 1 ? 'archivo no se pudo subir' : 'archivos no se pudieron subir' }} a Drive</span>
                Aparecen marcados en cada aporte. Puedes quitarlos y volver a subirlos desde «Editar».
            </div>
        </div>
    @endif

    <section class="adm-panel">
        <form method="GET" class="adm-panel__bar">
            <nav class="adm-seg" aria-label="Estado">
                @foreach (['' => 'Todos', 'publicado' => 'Publicados', 'oculto' => 'Ocultos'] as $valor => $texto)
                    <a href="{{ route('kawsayaportes.index', array_filter(array_merge($filtros, ['estado' => $valor]))) }}"
                        class="adm-seg__item {{ (string) request('estado') === (string) $valor ? 'is-active' : '' }}">{{ $texto }}</a>
                @endforeach
            </nav>
            <select name="tipo" class="form-control form-control-sm" aria-label="Formato" onchange="this.form.submit()">
                <option value="">Todos los formatos</option>
                @foreach ($formatos as $t => $label)
                    <option value="{{ $t }}" @selected(request('tipo') === $t)>{{ $label }}</option>
                @endforeach
            </select>
            <select name="rol" class="form-control form-control-sm" aria-label="Rol" onchange="this.form.submit()">
                <option value="">Todos los roles</option>
                @foreach (KawsayAporte::ROLES as $rol)
                    <option value="{{ $rol }}" @selected(request('rol') === $rol)>{{ KawsayAporte::etiquetaRol($rol) }}</option>
                @endforeach
            </select>
            <select name="area" class="form-control form-control-sm" aria-label="Área" onchange="this.form.submit()">
                <option value="">Todas las áreas</option>
                @foreach ($areas as $a)
                    <option value="{{ $a->id }}" @selected((string) request('area') === (string) $a->id)>{{ $a->nombre }}</option>
                @endforeach
            </select>
            <label class="adm-search adm-panel__grow mb-0">
                <i class="fa fa-search" aria-hidden="true"></i>
                <span class="sr-only">Buscar</span>
                <input type="search" name="q" value="{{ request('q') }}" class="form-control form-control-sm" placeholder="Buscar por nombre, título, institución, lugar o tema…">
            </label>
            @if (request('estado'))<input type="hidden" name="estado" value="{{ request('estado') }}">@endif
            <button class="btn btn-sm btn-primary"><i class="fa fa-search"></i> Buscar</button>
            @if ($hayFiltros)
                <a href="{{ route('kawsayaportes.index') }}" class="btn btn-sm btn-outline-secondary">Limpiar</a>
            @endif
        </form>

        <div class="adm-rows">
            @forelse ($aportes as $aporte)
                @php
                    $r = KawsayAporte::metaRol($aporte->rol_nombre);
                    $porTipo = $aporte->archivos->countBy('tipo');
                    $fallidos = $aporte->archivos->whereNotNull('fallo_en')->count();
                    $pendientes = $aporte->archivos->filter->pendiente->count();
                @endphp
                <article class="adm-row {{ $aporte->is_approved ? '' : 'kw-aporte--oculto' }}">
                    <div class="adm-row__media kw-aporte-avatar" style="--rol: {{ $r['color'] }}; --rol-sobre: {{ $r['sobre'] }}" aria-hidden="true">
                        {{ collect(preg_split('/\s+/', trim($aporte->nombre)))->filter()->take(2)->map(fn ($p) => mb_strtoupper(mb_substr($p, 0, 1)))->implode('') }}
                    </div>

                    <div class="adm-row__main">
                        <h3 class="adm-row__title">
                            <a href="{{ route('kawsayaportes.edit', $aporte) }}">{{ $aporte->titulo ?: 'Aporte de ' . $aporte->nombre }}</a>
                            @unless ($aporte->is_approved)<span class="adm-chip ml-1"><i class="fa fa-eye-slash"></i> Oculto</span>@endunless
                        </h3>
                        <div class="adm-row__sub">
                            <span><strong>{{ $aporte->nombre }}</strong> · <span style="color: {{ $r['texto'] }}">{{ $r['label'] }}</span></span>
                            @if ($aporte->institucion)<span>{{ $aporte->institucion }}</span>@endif
                            @if ($aporte->ubicacion)<span><i class="fa fa-map-marker"></i> {{ $aporte->ubicacion }}</span>@endif
                            <span>{{ $aporte->created_at->copy()->locale('es')->diffForHumans() }}</span>
                        </div>
                        @if ($aporte->tema)
                            <ol class="adm-crumbs mt-1" aria-label="Tema">
                                <li><a href="{{ route('kawsayaportes.index', ['area' => $aporte->tema->kawsay_area_id]) }}">{{ $aporte->tema->area->nombre ?? '—' }}</a></li>
                                <li><a href="{{ route('kawsaytemas.edit', $aporte->tema) }}">{{ $aporte->tema->titulo }}</a></li>
                                <li><a href="{{ route('kawsayaportes.index', ['tipo' => $aporte->tipo_contenido]) }}">{{ $formatos[$aporte->tipo_contenido] ?? 'Sin formato' }}</a></li>
                            </ol>
                        @else
                            <p class="small text-danger mb-0 mt-1"><i class="fa fa-unlink"></i> Sin tema: no se muestra en el sitio. Asígnale uno en «Editar».</p>
                        @endif
                    </div>

                    <div class="adm-row__stats">
                        @foreach ($porTipo as $tipo => $n)
                            <span class="adm-chip" title="{{ $n }} {{ $tipo }}"><i class="fa {{ $tipos[$tipo] ?? 'fa-file-o' }}"></i> {{ $n }}</span>
                        @endforeach
                        @if ($pendientes)<span class="adm-chip" title="Subiéndose a Drive"><i class="fa fa-spinner"></i> {{ $pendientes }}</span>@endif
                        @if ($fallidos)<span class="adm-chip adm-tone--danger" title="No se pudieron subir"><i class="fa fa-exclamation-triangle"></i> {{ $fallidos }}</span>@endif
                    </div>

                    <div class="adm-row__actions">
                        @if ($aporte->tema && $aporte->tipo_contenido && $aporte->is_approved)
                            <a href="{{ route('kawsay.contenido', [$aporte->tema->area->slug ?? '-', $aporte->tema->slug, $aporte->tipo_contenido]) }}#aportes" target="_blank" rel="noopener"
                                class="adm-iconbtn" title="Ver en el sitio" aria-label="Ver en el sitio"><i class="fa fa-external-link"></i></a>
                        @endif
                        <a href="{{ route('kawsayaportes.edit', $aporte) }}" class="adm-iconbtn" title="Editar" aria-label="Editar aporte de {{ $aporte->nombre }}"><i class="fa fa-pencil"></i></a>
                        <form action="{{ route('kawsayaportes.alternar', $aporte) }}" method="POST">
                            @csrf
                            <button class="adm-iconbtn {{ $aporte->is_approved ? '' : 'is-on' }}" title="{{ $aporte->is_approved ? 'Ocultar del sitio' : 'Publicar en el sitio' }}"
                                aria-label="{{ $aporte->is_approved ? 'Ocultar' : 'Publicar' }} aporte de {{ $aporte->nombre }}">
                                <i class="fa {{ $aporte->is_approved ? 'fa-eye-slash' : 'fa-eye' }}"></i>
                            </button>
                        </form>
                        <form action="{{ route('kawsayaportes.destroy', $aporte) }}" method="POST"
                            data-confirm-delete="¿Eliminar el aporte de &quot;{{ $aporte->nombre }}&quot;?"
                            data-confirm-delete-text="Se borrarán también sus {{ $aporte->archivos->count() }} archivos de Google Drive. No se puede deshacer.">
                            @csrf
                            @method('DELETE')
                            <button class="adm-iconbtn adm-iconbtn--danger" title="Eliminar" aria-label="Eliminar aporte de {{ $aporte->nombre }}"><i class="fa fa-trash"></i></button>
                        </form>
                    </div>
                </article>
            @empty
                <div class="adm-empty m-3">
                    <i class="fa fa-users"></i>
                    <strong>{{ $hayFiltros ? 'Ningún aporte coincide con los filtros.' : 'Todavía no hay aportes.' }}</strong>
                    {{ $hayFiltros ? 'Prueba con otros filtros o límpialos.' : 'Aparecerán aquí cuando la comunidad comparta algo desde las Fichas, Teoría, Presentaciones, Bibliografía o Experiencias de un tema.' }}
                </div>
            @endforelse
        </div>

        @if ($aportes->hasPages())
            <div class="p-3">{{ $aportes->links() }}</div>
        @endif
    </section>
@endsection
