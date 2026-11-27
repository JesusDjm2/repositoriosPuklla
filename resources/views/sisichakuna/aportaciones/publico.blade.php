@extends('layouts.padre')
@section('titulo', '- Aportes de la comunidad')

@section('meta')
    <meta name="description" content="Fotos, audios, videos y documentos compartidos por docentes, líderes, estudiantes y el equipo de Pukllasunchis.">
    @if ($tipo || $rol || $q !== '' || $aportes->currentPage() > 1)
        {{-- Las combinaciones de filtros no necesitan indexarse: solo la lista base --}}
        <link rel="canonical" href="{{ route('sisipedia.aportaciones.publico') }}">
    @endif
@endsection

@section('contenido')
    {{-- Estilos: public/css/sisipedia.css (.sisi-apl*, .hap-card*) --}}
    @php
        $formatos = [
            'imagen' => ['icon' => 'fa-image', 'label' => 'Fotos'],
            'video' => ['icon' => 'fa-video', 'label' => 'Videos'],
            'audio' => ['icon' => 'fa-music', 'label' => 'Audios'],
            'pdf' => ['icon' => 'fa-file-pdf', 'label' => 'PDF'],
            'doc' => ['icon' => 'fa-file-word', 'label' => 'Word'],
        ];
        // URL conservando los demás filtros; null quita ese filtro. Cambiar filtro vuelve a la página 1.
        $urlCon = fn (array $cambios) => route('sisipedia.aportaciones.publico', array_filter(
            array_merge(['tipo' => $tipo, 'rol' => $rol, 'q' => $q !== '' ? $q : null], $cambios),
            fn ($v) => $v !== null && $v !== ''
        ));
        $hayFiltros = $tipo || $rol || $q !== '';
    @endphp

    @include('partials.lib-hero', [
        'heroBg' => asset('img/fondo/Fondo-sisipedia.webp'),
        'heroBgAlt' => 'Fondo Sisipedia',
        'heroEyebrow' => 'Sisipedia',
        'heroTitle' => 'Aportes de la comunidad',
        'heroMeta' => [['icon' => 'fa-comments', 'text' => number_format($total) . ' ' . ($total === 1 ? 'aporte' : 'aportes')]],
        'heroCta' => ['href' => route('index') . '#home-aporte-standalone', 'icon' => 'fa-plus-circle', 'label' => 'Quiero aportar'],
        'heroCompact' => true,
    ])

    <div class="container sisi-apl">
        <nav aria-label="Dónde estás" class="sisi-crumbs">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{{ route('index') }}"><i class="fa fa-home" aria-hidden="true"></i>Sisipedia</a></li>
                <li class="breadcrumb-item active" aria-current="page">Aportes de la comunidad</li>
            </ol>
        </nav>

        {{-- Filtros: enlaces y un formulario GET; funcionan sin JavaScript --}}
        <section class="sisi-apl__filtros" aria-label="Filtrar aportes">
            <form method="GET" action="{{ route('sisipedia.aportaciones.publico') }}" role="search" class="sisi-apl__buscar">
                @if ($tipo)<input type="hidden" name="tipo" value="{{ $tipo }}">@endif
                @if ($rol)<input type="hidden" name="rol" value="{{ $rol }}">@endif
                <label for="apl_q" class="visually-hidden">Buscar en los aportes</label>
                <div class="sisi-buscador">
                    <i class="fa fa-search sisi-buscador__icono" aria-hidden="true"></i>
                    <input type="search" id="apl_q" name="q" value="{{ $q }}" maxlength="120" class="sisi-buscador__input"
                           placeholder="Busca un tema, una escuela o una comunidad…">
                    <button type="submit" class="sisi-btn sisi-btn--primario">Buscar</button>
                </div>
            </form>

            <div class="sisi-apl__grupo">
                <span class="sisi-apl__grupo-label" id="apl-formato">¿Qué buscas?</span>
                <div class="sisi-apl__chips" role="group" aria-labelledby="apl-formato">
                    <a href="{{ $urlCon(['tipo' => null]) }}" class="sisi-apl__chip {{ ! $tipo ? 'is-active' : '' }}" @if (! $tipo) aria-current="true" @endif>Todo</a>
                    @foreach ($formatos as $clave => $f)
                        <a href="{{ $urlCon(['tipo' => $tipo === $clave ? null : $clave]) }}"
                           class="sisi-apl__chip {{ $tipo === $clave ? 'is-active' : '' }}" @if ($tipo === $clave) aria-current="true" @endif>
                            <i class="fa {{ $f['icon'] }}" aria-hidden="true"></i>{{ $f['label'] }}
                        </a>
                    @endforeach
                </div>
            </div>

            <div class="sisi-apl__grupo">
                <span class="sisi-apl__grupo-label" id="apl-rol">¿Quién lo compartió?</span>
                <div class="sisi-apl__chips" role="group" aria-labelledby="apl-rol">
                    <a href="{{ $urlCon(['rol' => null]) }}" class="sisi-apl__chip {{ ! $rol ? 'is-active' : '' }}" @if (! $rol) aria-current="true" @endif>Todos</a>
                    @foreach (\App\Models\sisipedia\Aportacion::ROL_META as $valorRol => $m)
                        <a href="{{ $urlCon(['rol' => $rol === $valorRol ? null : $valorRol]) }}"
                           class="sisi-apl__chip {{ $rol === $valorRol ? 'is-active' : '' }}" style="--chip-color: {{ $m['color'] }};"
                           @if ($rol === $valorRol) aria-current="true" @endif>
                            <i class="fa {{ $m['icon'] }}" aria-hidden="true"></i>{{ \App\Models\sisipedia\Aportacion::etiquetaRol($valorRol) }}
                        </a>
                    @endforeach
                </div>
            </div>
        </section>

        <div class="sisi-apl__resumen">
            <p class="sisi-apl__conteo" role="status">
                @if ($aportes->total() === 0)
                    No encontramos aportes
                @else
                    {{ $aportes->total() }} {{ $aportes->total() === 1 ? 'aporte' : 'aportes' }}{{ $hayFiltros ? ' con estos filtros' : '' }}
                @endif
            </p>
            @if ($hayFiltros)
                <a href="{{ route('sisipedia.aportaciones.publico') }}" class="sisi-btn sisi-btn--fantasma">
                    <i class="fa fa-times" aria-hidden="true"></i>Quitar filtros
                </a>
            @endif
        </div>

        @if ($aportes->isEmpty())
            <div class="sisi-apl__vacio">
                <i class="fa fa-comments" aria-hidden="true"></i>
                <p class="sisi-apl__vacio-titulo">{{ $hayFiltros ? 'Ningún aporte coincide con lo que buscas.' : 'Todavía no hay aportes.' }}</p>
                <p class="sisi-ayuda">{{ $hayFiltros ? 'Prueba con otra palabra o quita los filtros.' : 'Puedes ser la primera persona en compartir.' }}</p>
                <a href="{{ route('index') }}#home-aporte-standalone" class="sisi-btn sisi-btn--primario">
                    <i class="fa fa-plus-circle" aria-hidden="true"></i>Quiero aportar
                </a>
            </div>
        @else
            <div class="sisi-grid-tarjetas">
                @foreach ($aportes as $uap)
                    @include('partials.aporte-tarjeta', ['uap' => $uap])
                @endforeach
            </div>

            @if ($aportes->hasPages())
                <nav class="sisi-paginacion" aria-label="Páginas de aportes">
                    {{ $aportes->onEachSide(1)->links('pagination::bootstrap-5') }}
                </nav>
            @endif
        @endif
    </div>

@endsection
