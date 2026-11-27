{{--
    Tarjeta de un aporte (portada y listado público de aportes).
    Recibe $uap (Aportacion con category y archivos:id,aportacion_id,tipo,drive_id)
    y $compacta (bool, opcional): versión baja para la portada (sin resumen, imagen más baja).
    Toda la tarjeta abre la página propia del aporte (sisipedia.aportaciones.show).
    Estilos: public/css/sisipedia.css (.hap-card*)
--}}
@php
    $compacta = $compacta ?? false;
    $hapTipo = [
        'imagen' => ['icon' => 'fa-image', 'uno' => 'foto', 'varios' => 'fotos'],
        'video' => ['icon' => 'fa-video', 'uno' => 'video', 'varios' => 'videos'],
        'audio' => ['icon' => 'fa-music', 'uno' => 'audio', 'varios' => 'audios'],
        'pdf' => ['icon' => 'fa-file-pdf', 'uno' => 'PDF', 'varios' => 'PDF'],
        'doc' => ['icon' => 'fa-file-word', 'uno' => 'Word', 'varios' => 'Word'],
    ];
    $uRol = \App\Models\sisipedia\Aportacion::rolMeta($uap->rol_nombre);
    $uCat = $uap->category && $uap->category->is_active ? $uap->category : null;
    // Solo archivos ya subidos a Drive (los demás siguen en cola).
    $uListos = $uap->archivos->whereNotNull('drive_id');
    // Portada: foto, si no video, si no la primera página de un PDF (Drive genera la miniatura).
    $uPortada = $uListos->firstWhere('tipo', 'imagen') ?? $uListos->firstWhere('tipo', 'video') ?? $uListos->firstWhere('tipo', 'pdf');
    $uTipos = $uListos->countBy('tipo');
    $uTipoPrincipal = $uTipos->sortDesc()->keys()->first();
    $uTitulo = $uap->titulo ?: ($uCat ? $uCat->display_name : $uap->titulo_mostrar);
    $uResumen = \Illuminate\Support\Str::limit(trim(preg_replace('/\s+/', ' ', html_entity_decode(strip_tags((string) $uap->detalle)))), 90);
@endphp
<article class="hap-card {{ $compacta ? 'hap-card--compacta' : '' }}" style="--hap-color: {{ $uRol['color'] }};">
    <div class="hap-card__media {{ $uPortada ? 'hap-card__media--' . $uPortada->tipo : 'is-sin-imagen' }}" aria-hidden="true">
        @if ($uPortada)
            <img src="{{ \App\Services\GoogleDriveService::getThumbnailUrl($uPortada->drive_id, 400) }}" alt=""
                 loading="lazy" decoding="async"
                 onerror="this.parentNode.classList.add('is-sin-imagen');this.remove()">
            @if ($uPortada->tipo === 'video')
                <span class="hap-card__play"><i class="fa fa-play"></i></span>
            @elseif ($uPortada->tipo === 'pdf')
                <span class="hap-card__sello"><i class="fa fa-file-pdf"></i>PDF</span>
            @endif
        @endif
        <i class="fa {{ $hapTipo[$uTipoPrincipal]['icon'] ?? 'fa-comment-dots' }} hap-card__media-icon"></i>
    </div>

    <div class="hap-card__body">
        @if ($uCat)
            <span class="hap-card__tema"><i class="fa fa-folder-open" aria-hidden="true"></i>{{ $uCat->display_name }}</span>
        @endif
        <h3 class="hap-card__title">
            {{-- El enlace del título cubre toda la tarjeta (::after): un solo toque abre el aporte --}}
            <a href="{{ route('sisipedia.aportaciones.show', $uap) }}" class="hap-card__link">{{ $uTitulo }}</a>
        </h3>
        @if ($uResumen !== '' && ! $compacta)
            <p class="hap-card__resumen">{{ $uResumen }}</p>
        @endif

        @if ($uTipos->isNotEmpty())
            <ul class="hap-card__tipos" aria-label="Contiene">
                @foreach ($uTipos as $tipo => $n)
                    <li><i class="fa {{ $hapTipo[$tipo]['icon'] ?? 'fa-file' }}" aria-hidden="true"></i>{{ $n }} {{ $n === 1 ? ($hapTipo[$tipo]['uno'] ?? $tipo) : ($hapTipo[$tipo]['varios'] ?? $tipo) }}</li>
                @endforeach
            </ul>
        @endif

        <div class="hap-card__who">
            <span class="hap-card__avatar" aria-hidden="true">{{ $uap->iniciales }}</span>
            <span class="hap-card__who-txt">
                <span class="hap-card__name">{{ $uap->nombre_publico }}</span>
                <span class="hap-card__meta">
                    <i class="fa {{ $uRol['icon'] }}" aria-hidden="true"></i>{{ \App\Models\sisipedia\Aportacion::etiquetaRol($uap->rol_nombre) }}
                    · <time datetime="{{ $uap->created_at->toDateString() }}" title="{{ $uap->created_at->format('d/m/Y') }}">{{ $uap->created_at->locale('es')->diffForHumans() }}</time>
                </span>
            </span>
        </div>
    </div>

    <div class="hap-card__foot" aria-hidden="true">
        Ver aporte <i class="fa fa-arrow-right"></i>
    </div>
</article>
