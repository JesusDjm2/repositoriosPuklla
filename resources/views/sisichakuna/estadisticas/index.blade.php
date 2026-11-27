@extends('layouts.app')
@section('titulo', '- Estadísticas de Radio')

{{--
    Estadísticas de uso público de Radio (EstadisticasController).
    Estilos: resources/sass/admin/modules/_sisipedia.scss (.est-*)
    Gráfico: public/js/estadisticas-admin.js (SVG propio, sin librerías)
--}}
@php
    $fmt = fn ($n) => \App\Services\Contador::formato((int) $n);
    $variacion = function (array $d, string $vacio = 'Sin uso todavía'): array {
        if ($d['variacion'] === null) {
            return ['texto' => $d['actual'] > 0 ? 'Sin datos del período anterior' : $vacio, 'clase' => 'is-neutro', 'icono' => 'fa-minus'];
        }
        if ($d['variacion'] === 0) {
            return ['texto' => 'Igual que los 30 días anteriores', 'clase' => 'is-neutro', 'icono' => 'fa-minus'];
        }
        $sube = $d['variacion'] > 0;
        return [
            'texto' => ($sube ? '+' : '') . $d['variacion'] . ' % vs. 30 días anteriores',
            'clase' => $sube ? 'is-sube' : 'is-baja',
            'icono' => $sube ? 'fa-arrow-up' : 'fa-arrow-down',
        ];
    };
    $consulta = fn (array $cambios) => route('sisipedia.estadisticas', array_merge($filtros, $cambios));
@endphp

@section('contenido')
    <x-hero-banner titulo="Estadísticas de Radio" subtitulo="Cómo usa el público Sisipedia: visitas, descargas y reproducciones"
        icono="fa-line-chart" color="radio" :compacto="true">
        <x-slot:actions>
            <a href="{{ route('public.sisi') }}" target="_blank" rel="noopener" class="btn btn-sm btn-light">
                <i class="fa fa-external-link"></i> Ver Sisipedia
            </a>
        </x-slot:actions>
    </x-hero-banner>

    @include('sisichakuna.partials.sisipedia-admin-nav', ['active' => 'estadisticas'])

    @if (! $disponible)
        <div class="adm-callout adm-tone--warning" role="status">
            <i class="fa fa-database adm-callout__icon" aria-hidden="true"></i>
            <div class="adm-callout__body">
                <strong>Falta crear la tabla de estadísticas en esta base de datos.</strong>
                <p class="mb-0">Ejecuta <code>database/migracion_produccion_estadisticas_20261127.sql</code> en phpMyAdmin.
                    Mientras tanto el sitio funciona igual, pero no guarda el uso por día.</p>
            </div>
        </div>
    @else
        {{-- ── Resumen: últimos 30 días contra los 30 anteriores ── --}}
        <section class="adm-panel" aria-labelledby="est-resumen-titulo">
            <div class="adm-panel__head">
                <span class="adm-panel__eyebrow">Últimos 30 días</span>
                <h2 class="adm-panel__title" id="est-resumen-titulo">Resumen de uso</h2>
                <p class="adm-panel__sub">
                    @if ($desde)
                        Contando por día desde el {{ \Carbon\Carbon::parse($desde)->locale('es')->isoFormat('D [de] MMMM [de] YYYY') }}.
                    @else
                        Todavía no hay datos: se empiezan a contar desde hoy.
                    @endif
                    Una persona cuenta una sola vez por elemento; no se cuentan robots ni se guardan datos personales.
                </p>
            </div>
            <div class="adm-kpis est-kpis">
                @foreach ([
                    'visita' => ['Visitas a temas y aportes', 'fa-eye', 'est-tono--visita'],
                    'descarga' => ['Descargas', 'fa-download', 'est-tono--descarga'],
                    'reproduccion' => ['Reproducciones de audio y video', 'fa-play-circle', 'est-tono--reproduccion'],
                ] as $evento => [$etiqueta, $icono, $tono])
                    @php $v = $variacion($resumen[$evento]); @endphp
                    <div class="adm-kpi est-kpi {{ $tono }}">
                        <span class="adm-kpi__icon"><i class="fa {{ $icono }}" aria-hidden="true"></i></span>
                        <span class="adm-kpi__value">{{ $fmt($resumen[$evento]['actual']) }}</span>
                        <span class="adm-kpi__label">{{ $etiqueta }}</span>
                        <span class="est-kpi__delta {{ $v['clase'] }}"><i class="fa {{ $v['icono'] }}" aria-hidden="true"></i> {{ $v['texto'] }}</span>
                    </div>
                @endforeach
                @php $v = $variacion($aportesNuevos, 'Ninguno en estos 30 días'); @endphp
                <a class="adm-kpi est-kpi adm-tone--accent" href="{{ route('sisipedia.aportaciones.index') }}">
                    <span class="adm-kpi__icon"><i class="fa fa-comments" aria-hidden="true"></i></span>
                    <span class="adm-kpi__value">{{ $fmt($aportesNuevos['actual']) }}</span>
                    <span class="adm-kpi__label">Aportes nuevos</span>
                    <span class="est-kpi__delta {{ $v['clase'] }}"><i class="fa {{ $v['icono'] }}" aria-hidden="true"></i> {{ $v['texto'] }}</span>
                </a>
            </div>
        </section>

        {{-- ── Evolución en el tiempo ── --}}
        <section class="adm-panel" aria-labelledby="est-evolucion-titulo">
            <div class="adm-panel__head est-head">
                <div>
                    <span class="adm-panel__eyebrow">{{ $serie['rango'] === '12m' ? 'Por mes · últimos 12 meses' : 'Por día · últimos 30 días' }}</span>
                    <h2 class="adm-panel__title" id="est-evolucion-titulo">Evolución del uso</h2>
                </div>
                <nav class="adm-seg" aria-label="Rango del gráfico">
                    <a href="{{ $consulta(['rango' => '30d']) }}#est-evolucion-titulo" class="adm-seg__item {{ $serie['rango'] === '30d' ? 'is-active' : '' }}"
                        @if ($serie['rango'] === '30d') aria-current="true" @endif>30 días</a>
                    <a href="{{ $consulta(['rango' => '12m']) }}#est-evolucion-titulo" class="adm-seg__item {{ $serie['rango'] === '12m' ? 'is-active' : '' }}"
                        @if ($serie['rango'] === '12m') aria-current="true" @endif>12 meses</a>
                </nav>
            </div>

            @php
                $seriesInfo = [
                    'visita' => 'Visitas',
                    'descarga' => 'Descargas',
                    'reproduccion' => 'Reproducciones',
                ];
                $hayUso = collect($serie['series'])->flatten()->sum() > 0;
            @endphp

            <div class="est-grafico">
                <ul class="est-leyenda" aria-label="Leyenda">
                    @foreach ($seriesInfo as $clave => $nombre)
                        <li><span class="est-leyenda__marca est-serie--{{ $clave }}" aria-hidden="true"></span>{{ $nombre }}
                            <strong>{{ $fmt(array_sum($serie['series'][$clave])) }}</strong></li>
                    @endforeach
                </ul>

                @if ($hayUso)
                    <div class="est-grafico__lienzo" data-est-grafico
                        data-serie='@json(['etiquetas' => $serie['etiquetas'], 'series' => $serie['series'], 'nombres' => $seriesInfo])'
                        role="img" aria-label="Gráfico de líneas: visitas, descargas y reproducciones {{ $serie['rango'] === '12m' ? 'por mes en los últimos 12 meses' : 'por día en los últimos 30 días' }}. La tabla de abajo tiene los mismos datos.">
                    </div>
                @else
                    <div class="adm-empty est-vacio">
                        <i class="fa fa-line-chart" aria-hidden="true"></i>
                        <p class="mb-0">Aún no hay uso registrado en este rango. El gráfico se irá llenando día a día.</p>
                    </div>
                @endif

                <details class="est-tabla">
                    <summary>Ver los datos en tabla</summary>
                    <div class="table-responsive">
                        <table class="table table-sm mb-0">
                            <thead>
                                <tr>
                                    <th scope="col">{{ $serie['rango'] === '12m' ? 'Mes' : 'Día' }}</th>
                                    @foreach ($seriesInfo as $nombre)<th scope="col" class="text-right">{{ $nombre }}</th>@endforeach
                                </tr>
                            </thead>
                            <tbody>
                                @foreach (array_reverse(array_keys($serie['etiquetas'])) as $i)
                                    <tr>
                                        <th scope="row">{{ $serie['etiquetas'][$i] }}</th>
                                        @foreach (array_keys($seriesInfo) as $clave)<td class="text-right">{{ $fmt($serie['series'][$clave][$i]) }}</td>@endforeach
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </details>
            </div>
        </section>

        {{-- ── Lo más usado ── --}}
        <section class="adm-panel" id="mas-usado" aria-labelledby="est-ranking-titulo">
            <div class="adm-panel__head">
                <span class="adm-panel__eyebrow">{{ $periodos[$filtros['periodo']] === 'Todo' ? 'Desde que se cuenta' : 'Últimos ' . $periodos[$filtros['periodo']] }}</span>
                <h2 class="adm-panel__title" id="est-ranking-titulo">Lo más usado</h2>
                <p class="adm-panel__sub">Un tema suma sus visitas y lo que se descarga y escucha de sus materiales; un aporte, lo mismo con sus archivos.</p>
            </div>

            <form method="GET" action="{{ route('sisipedia.estadisticas') }}#mas-usado" class="adm-panel__bar est-filtros">
                <input type="hidden" name="rango" value="{{ $filtros['rango'] }}">
                <nav class="adm-seg" aria-label="Qué mostrar">
                    @foreach ($tipos as $clave => [$etiqueta, $icono])
                        <a href="{{ $consulta(['tipo' => $clave]) }}#mas-usado" class="adm-seg__item {{ $filtros['tipo'] === $clave ? 'is-active' : '' }}"
                            @if ($filtros['tipo'] === $clave) aria-current="true" @endif>
                            <i class="fa {{ $icono }}" aria-hidden="true"></i> {{ $etiqueta }}
                        </a>
                    @endforeach
                </nav>
                <input type="hidden" name="tipo" value="{{ $filtros['tipo'] }}">
                <label class="sr-only" for="est-periodo">Período</label>
                <select id="est-periodo" name="periodo" class="form-control form-control-sm" data-est-autoenviar>
                    @foreach ($periodos as $clave => $etiqueta)
                        <option value="{{ $clave }}" @selected($filtros['periodo'] === (string) $clave)>{{ $etiqueta }}</option>
                    @endforeach
                </select>
                <label class="sr-only" for="est-orden">Ordenar por</label>
                <select id="est-orden" name="orden" class="form-control form-control-sm" data-est-autoenviar>
                    @foreach ($ordenes as $clave => $etiqueta)
                        <option value="{{ $clave }}" @selected($filtros['orden'] === $clave)>Ordenar: {{ $etiqueta }}</option>
                    @endforeach
                </select>
                <noscript><button type="submit" class="btn btn-sm btn-primary">Aplicar</button></noscript>
                <a href="{{ route('sisipedia.estadisticas.exportar', $filtros) }}" class="btn btn-sm btn-outline-secondary est-filtros__exportar">
                    <i class="fa fa-file-excel-o" aria-hidden="true"></i> Descargar CSV
                </a>
            </form>

            @if ($ranking->isEmpty())
                <div class="adm-empty est-vacio">
                    <i class="fa fa-bar-chart" aria-hidden="true"></i>
                    <p class="mb-0">Todavía no hay uso de {{ mb_strtolower($tipos[$filtros['tipo']][0]) }} en este período.
                        Prueba con un período más largo o vuelve en unos días.</p>
                </div>
            @else
                @php
                    $columna = $filtros['orden'];
                    $maximo = max(1, (int) $ranking->max($columna));
                @endphp
                <div class="table-responsive">
                    <table class="table est-ranking mb-0">
                        <thead>
                            <tr>
                                <th scope="col" class="est-ranking__puesto">#</th>
                                <th scope="col">{{ $tipos[$filtros['tipo']][0] }}</th>
                                <th scope="col" class="text-right {{ $columna === 'visita' ? 'is-orden' : '' }}">Visitas</th>
                                <th scope="col" class="text-right {{ $columna === 'descarga' ? 'is-orden' : '' }}">Descargas</th>
                                <th scope="col" class="text-right {{ $columna === 'reproduccion' ? 'is-orden' : '' }}">Reproducciones</th>
                                <th scope="col" class="text-right {{ $columna === 'uso' ? 'is-orden' : '' }}">Uso total</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($ranking as $fila)
                                <tr>
                                    <td class="est-ranking__puesto">{{ $loop->iteration }}</td>
                                    <td class="est-ranking__nombre">
                                        <span class="est-ranking__icono"><i class="fa {{ $fila['icono'] }}" aria-hidden="true"></i></span>
                                        <span class="est-ranking__texto">
                                            @if ($fila['url'])
                                                <a href="{{ $fila['url'] }}" target="_blank" rel="noopener">{{ $fila['titulo'] }}</a>
                                            @else
                                                {{ $fila['titulo'] }}
                                            @endif
                                            <small>{{ $fila['detalle'] }}</small>
                                            <span class="est-barra" aria-hidden="true"><span style="--est-pct: {{ round($fila[$columna] * 100 / $maximo, 1) }}%"></span></span>
                                        </span>
                                    </td>
                                    <td class="text-right">{{ $fmt($fila['visita']) }}</td>
                                    <td class="text-right">{{ $fmt($fila['descarga']) }}</td>
                                    <td class="text-right">{{ $fmt($fila['reproduccion']) }}</td>
                                    <td class="text-right"><strong>{{ $fmt($fila['uso']) }}</strong></td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
                @if ($rankingTotal > $ranking->count())
                    <p class="est-pie">Se muestran los primeros {{ $ranking->count() }} de {{ $fmt($rankingTotal) }}. El CSV trae la lista completa.</p>
                @endif
            @endif
        </section>
    @endif
@endsection

@push('scripts')
    <script src="{{ asset('js/estadisticas-admin.js') }}?v={{ @filemtime(public_path('js/estadisticas-admin.js')) }}" defer></script>
@endpush
