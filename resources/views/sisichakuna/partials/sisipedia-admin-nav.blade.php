{{--
    Barra de navegación Sisipedia (panel administrativo).
    $active: 'panel' | 'categories' | 'aportaciones' | 'busquedas' | 'recomendados' | 'estadisticas'
    Estilos: resources/sass/admin/modules/_sisipedia.scss (.sisi-admin-nav)
--}}
@php
    $active = $active ?? 'categories';
    // Los aportes se publican al instante: lo útil es saber cuántos llegaron desde la última revisión.
    $nuevosNav = \App\Models\sisipedia\Aportacion::nuevasPara(auth()->user());
@endphp
<div class="card border-0 shadow-sm mb-4 sisipedia-admin-nav">
    <div class="card-body py-2 px-3">
        <nav class="sisi-admin-nav" aria-label="Secciones de Sisipedia">
            <div class="sisi-admin-nav__links">
                <span class="sisi-admin-nav__label">Sisipedia</span>
                <a href="{{ route('adminRadio') }}"
                    class="btn btn-sm {{ $active === 'panel' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'panel') aria-current="page" @endif>
                    <i class="fa fa-th-large mr-1"></i>Panel
                </a>
                <a href="{{ route('sisipedia.categories.index') }}"
                    class="btn btn-sm {{ $active === 'categories' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'categories') aria-current="page" @endif>
                    <i class="fa fa-sitemap mr-1"></i>Registros
                </a>
                <a href="{{ route('sisipedia.aportaciones.index') }}"
                    class="btn btn-sm {{ $active === 'aportaciones' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'aportaciones') aria-current="page" @endif>
                    <i class="fa fa-comments mr-1"></i>Aportaciones
                    @if ($nuevosNav > 0)
                        <span class="badge badge-danger ml-1" title="Aportes que llegaron desde tu última revisión">{{ $nuevosNav }} {{ $nuevosNav === 1 ? 'nuevo' : 'nuevos' }}</span>
                    @endif
                </a>
                <a href="{{ route('sisipedia.busquedas.sin-resultados') }}"
                    class="btn btn-sm {{ $active === 'busquedas' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'busquedas') aria-current="page" @endif>
                    <i class="fa fa-search mr-1"></i>Búsquedas sin resultados
                </a>
                <a href="{{ route('sisipedia.recomendados.index') }}"
                    class="btn btn-sm {{ $active === 'recomendados' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'recomendados') aria-current="page" @endif>
                    <i class="fa fa-star mr-1"></i>Recomendados
                </a>
                <a href="{{ route('sisipedia.estadisticas') }}"
                    class="btn btn-sm {{ $active === 'estadisticas' ? 'btn-primary shadow-sm' : 'btn-outline-secondary' }}"
                    @if ($active === 'estadisticas') aria-current="page" @endif>
                    <i class="fa fa-line-chart mr-1"></i>Estadísticas
                </a>
            </div>
        </nav>
    </div>
</div>
