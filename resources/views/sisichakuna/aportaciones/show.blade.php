@extends('layouts.padre')
{{--
    Página propia de un aporte: enlace para abrirlo y compartirlo sin perderse en el árbol.
    Estilos: public/css/sisipedia.css (.sisi-apv*, .sisi-ap*) · Script: public/js/aportes.js
    Sin GSAP a propósito: el hero compacto se ve igual sin animación y la página pesa menos.
--}}
@php
    $tituloAporte = $aportacion->titulo_mostrar;
    $resumen = \Illuminate\Support\Str::limit(trim(preg_replace('/\s+/', ' ', html_entity_decode(strip_tags((string) $aportacion->detalle)))), 160);
    // Imagen para WhatsApp/Facebook: una foto o, si no hay, la primera página de un PDF.
    $listos = $aportacion->archivos->whereNotNull('drive_id');
    $imagenOg = $listos->firstWhere('tipo', 'imagen') ?? $listos->firstWhere('tipo', 'pdf');
    // "Ver el tema completo" baja directo a este aporte dentro del tema y lo resalta.
    $urlEnTema = $tema ? route('sisipedia.categories.show', $tema) . '#aporte-' . $aportacion->id : null;
    $urlAportar = $tema
        ? route('sisipedia.categories.show', $tema) . '#sisipedia-aportaciones-section'
        : route('index') . '#home-aporte-standalone';
    $admiteReportes = \App\Models\sisipedia\Aportacion::admiteReportes();
@endphp
@section('titulo', '- ' . $tituloAporte)

@section('meta')
    <meta name="description" content="{{ $resumen ?: 'Aporte de la comunidad en Sisipedia' }}">
    <meta property="og:type" content="article">
    <meta property="og:title" content="{{ $tituloAporte }}">
    <meta property="og:description" content="{{ $resumen ?: 'Aporte de ' . $aportacion->nombre_publico . ' en Sisipedia' }}">
    <meta property="og:url" content="{{ route('sisipedia.aportaciones.show', $aportacion) }}">
    @if ($imagenOg)
        <meta property="og:image" content="{{ \App\Services\GoogleDriveService::getThumbnailUrl($imagenOg->drive_id, 1200) }}">
    @endif
    @unless ($aportacion->is_approved)
        <meta name="robots" content="noindex">
    @endunless
@endsection

@section('contenido')
    @include('partials.lib-hero', [
        'heroBg' => asset('img/fondo/Fondo-sisipedia.webp'),
        'heroBgAlt' => 'Fondo Sisipedia',
        'heroEyebrow' => 'Aporte de la comunidad',
        'heroTitle' => $tituloAporte,
        'heroTitleSmall' => true,
        'heroCompact' => true,
    ])

    <div class="container sisi-apv">
        <nav aria-label="Dónde está este aporte" class="sisi-crumbs">
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="{{ route('index') }}"><i class="fa fa-home" aria-hidden="true"></i>Sisipedia</a>
                </li>
                @foreach ($migas as $item)
                    <li class="breadcrumb-item">
                        <a href="{{ route('sisipedia.categories.show', $item) }}">{{ $item->display_name }}</a>
                    </li>
                @endforeach
                <li class="breadcrumb-item active" aria-current="page">Aporte</li>
            </ol>
        </nav>

        @if (session('aporte_publicado'))
            {{-- Recién publicado: el momento ideal para compartirlo (WhatsApp, Facebook…) --}}
            <div class="sisi-aviso sisi-aviso--ok" role="status">
                <span class="sisi-aviso__icono" aria-hidden="true"><i class="fa fa-check"></i></span>
                <div class="sisi-aviso__texto">
                    <p class="sisi-aviso__titulo">¡Listo! Tu aporte ya está publicado.</p>
                    <p class="sisi-aviso__detalle">
                        Gracias por compartir.
                        @if ($aportacion->archivos->contains(fn ($a) => $a->pendiente))
                            Tus archivos se están procesando: en unos minutos se podrán ver y descargar.
                        @endif
                    </p>
                </div>
                <button type="button" class="sisi-btn sisi-btn--ok"
                        data-ap-share="{{ route('sisipedia.aportaciones.show', $aportacion) }}" data-ap-title="{{ $tituloAporte }}">
                    <i class="fa fa-share-alt" aria-hidden="true"></i><span class="sisi-ap__lbl">Compartir enlace</span>
                </button>
            </div>
        @elseif (session('aporte_reportado'))
            <p class="sisi-alerta sisi-alerta--ok" role="status">
                <i class="fa fa-check-circle" aria-hidden="true"></i>Gracias por avisarnos. El equipo de Pukllasunchis revisará este aporte.
            </p>
        @elseif (session('success'))
            <p class="sisi-alerta sisi-alerta--ok" role="status">
                <i class="fa fa-check-circle" aria-hidden="true"></i>{{ session('success') }}
            </p>
        @endif

        @unless ($aportacion->is_approved)
            <p class="sisi-alerta sisi-alerta--aviso" role="status">
                <i class="fa fa-eye-slash" aria-hidden="true"></i>
                <span><strong>Este aporte no es público.</strong> Solo lo ve el equipo.</span>
            </p>
        @endunless

        <div class="sisi-apv__layout">
            <div class="sisi-apv__main sisi-ancla" id="aporte-{{ $aportacion->id }}">
                @include('sisichakuna.partials.aportacion-card', [
                    'aportacion' => $aportacion,
                    'archivos' => $aportacion->archivos,
                    'enPaginaPropia' => true,
                ])
            </div>

            <aside class="sisi-apv__aside">
                <section class="sisi-panel">
                    @if ($tema)
                        <p class="sisi-kicker">Este aporte es parte del tema</p>
                        <p class="sisi-apv__tema"><i class="fa fa-folder-open" aria-hidden="true"></i>{{ $tema->display_name }}</p>
                        <a href="{{ $urlEnTema }}" class="sisi-btn sisi-btn--primario sisi-btn--bloque">
                            Ver el tema completo <i class="fa fa-arrow-right" aria-hidden="true"></i>
                        </a>
                        <p class="sisi-ayuda">Ahí encontrarás más materiales y aportes sobre {{ $tema->display_name }}.</p>
                    @else
                        <p class="sisi-kicker">Aporte general</p>
                        <p class="sisi-ayuda">Se compartió desde la portada y todavía no está dentro de un tema.</p>
                        <a href="{{ route('public.sisi') }}" class="sisi-btn sisi-btn--secundario sisi-btn--bloque">
                            <i class="fa fa-sitemap" aria-hidden="true"></i>Explorar todos los temas
                        </a>
                    @endif
                </section>

                <section class="sisi-panel sisi-panel--suave">
                    <p class="sisi-panel__titulo">¿Tú también sabes algo de esto?</p>
                    <p class="sisi-ayuda">Comparte tus fotos, audios, videos o documentos.</p>
                    <a href="{{ $urlAportar }}" class="sisi-btn sisi-btn--primario sisi-btn--bloque">
                        <i class="fa fa-plus-circle" aria-hidden="true"></i>Quiero aportar
                    </a>
                </section>

                @if ($puedeModerar)
                    {{-- Solo equipo: moderar sin entrar al panel --}}
                    <section class="sisi-panel sisi-panel--equipo" aria-labelledby="sisi-apv-equipo">
                        <p class="sisi-kicker" id="sisi-apv-equipo"><i class="fa fa-user-shield" aria-hidden="true"></i>Solo para el equipo</p>
                        @if ($admiteReportes && $aportacion->reportes > 0)
                            <p class="sisi-alerta sisi-alerta--peligro">
                                <i class="fa fa-flag" aria-hidden="true"></i>
                                Reportado {{ $aportacion->reportes }} {{ $aportacion->reportes === 1 ? 'vez' : 'veces' }}
                                @if ($aportacion->reportado_en)
                                    (último: {{ $aportacion->reportado_en->locale('es')->diffForHumans() }})
                                @endif
                            </p>
                        @endif
                        <form action="{{ route('sisipedia.aportaciones.visibilidad', $aportacion) }}" method="POST"
                              @if ($aportacion->is_approved) data-confirmar="¿Ocultar este aporte? Dejará de verse en el sitio; podrás volver a publicarlo." @endif>
                            @csrf
                            @if ($aportacion->is_approved)
                                <button type="submit" class="sisi-btn sisi-btn--secundario sisi-btn--bloque">
                                    <i class="fa fa-eye-slash" aria-hidden="true"></i>Ocultar del sitio
                                </button>
                            @else
                                <button type="submit" class="sisi-btn sisi-btn--primario sisi-btn--bloque">
                                    <i class="fa fa-eye" aria-hidden="true"></i>Volver a publicar
                                </button>
                            @endif
                        </form>
                        <a href="{{ route('sisipedia.aportaciones.index', ['q' => $aportacion->nombre_ol]) }}" class="sisi-enlace">
                            Editar en el panel <i class="fa fa-arrow-right" aria-hidden="true"></i>
                        </a>
                    </section>
                @elseif ($admiteReportes && $aportacion->is_approved)
                    <form action="{{ route('sisipedia.aportaciones.reportar', $aportacion) }}" method="POST" class="sisi-apv__reportar"
                          data-confirmar="¿Avisar al equipo que este aporte no es adecuado (ofensivo, falso o con datos personales)?">
                        @csrf
                        <button type="submit" class="sisi-enlace sisi-enlace--discreto">
                            <i class="fa fa-flag" aria-hidden="true"></i>Reportar este aporte
                        </button>
                    </form>
                @endif
            </aside>
        </div>

        @if ($relacionados->isNotEmpty())
            <section class="sisi-apv__mas" aria-labelledby="sisi-apv-mas">
                <h2 class="sisi-titulo-seccion" id="sisi-apv-mas">
                    {{ $tema ? 'Más aportes sobre ' . $tema->display_name : 'Otros aportes recientes' }}
                </h2>
                <div class="sisi-grid-tarjetas">
                    @foreach ($relacionados as $uap)
                        @include('partials.aporte-tarjeta', ['uap' => $uap])
                    @endforeach
                </div>
                <a href="{{ route('sisipedia.aportaciones.publico') }}" class="sisi-enlace sisi-apv__todos">
                    Ver todos los aportes <i class="fa fa-arrow-right" aria-hidden="true"></i>
                </a>
            </section>
        @endif
    </div>

    @include('sisichakuna.partials.aportacion-assets')
    @include('partials.home-preview-modal')
@endsection
