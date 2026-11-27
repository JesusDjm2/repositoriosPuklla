{{--
    Aportes de la comunidad en un tema (como en Radio): lista de aportes publicados
    y formulario "Compartir un aporte" (quién eres · tu aporte y archivos).
    Va dentro de cada formato del tema (Fichas, Teoría, Presentaciones, Bibliografía, Experiencias).
    Requiere: $aportes (colección), $tema, $tipoSlug, $areaSlug, $temaSlug. Estilos: kawsay.css (.kap*)
--}}
@php
    use App\Models\KawsayAporte;
    use App\Models\KawsayAporteArchivo;
    use App\Services\GoogleDriveService;

    $errores = $errors->getBag('aporte');
    $abierto = $errores->any();
    $total = $aportes->count();
    $visibles = 4;
    $tipos = [
        'imagen' => ['icon' => 'fa-image', 'label' => 'Foto'],
        'pdf' => ['icon' => 'fa-file-pdf', 'label' => 'PDF'],
        'doc' => ['icon' => 'fa-file-word', 'label' => 'Word'],
        'audio' => ['icon' => 'fa-headphones', 'label' => 'Audio'],
        'video' => ['icon' => 'fa-film', 'label' => 'Video'],
    ];
    $aceptados = collect(KawsayAporteArchivo::MIMES)->flatten()->map(fn ($e) => '.' . $e)->implode(',');
@endphp

<section id="aportes" class="kap" aria-labelledby="kap-titulo">
    <header class="kap__head">
        <div class="kap__head-texto">
            <h2 class="kap__titulo" id="kap-titulo">¡Agrega tu aporte!</h2>
            <p class="kap__sub">Si deseas colaborar, hazlo en el siguiente formulario, solo toma un par de minutos.</p>
        </div>
        <button type="button" class="kap__cta" data-kap-abrir aria-expanded="{{ $abierto ? 'true' : 'false' }}" aria-controls="kap-form">
            <i class="fa fa-circle-plus" aria-hidden="true"></i> Agregar mi aporte
        </button>
    </header>

    @if (session('aporte_ok'))
        <div class="kap__aviso kap__aviso--ok" role="status"><i class="fa fa-circle-check" aria-hidden="true"></i> {{ session('aporte_ok') }}</div>
    @endif

    {{-- Formulario compacto: quién eres (4 opciones en una fila) y los datos del aporte --}}
    <form id="kap-form" class="kap__form" action="{{ route('kawsay.tema.aportes.store', [$areaSlug, $temaSlug, $tipoSlug]) }}"
        method="POST" enctype="multipart/form-data" @if (! $abierto) hidden @endif>
        @csrf
        {{-- Campo trampa para robots (oculto a las personas) --}}
        <div class="kap__trampa" aria-hidden="true">
            <label>Sitio web <input type="text" name="sitio_web" tabindex="-1" autocomplete="off"></label>
        </div>

        @if ($errores->any())
            <div class="kap__aviso kap__aviso--error" role="alert">
                <i class="fa fa-triangle-exclamation" aria-hidden="true"></i>
                <ul>@foreach ($errores->all() as $e)<li>{{ $e }}</li>@endforeach</ul>
            </div>
        @endif

        <fieldset class="kap__paso">
            <legend class="kap__etiqueta">¿Quién eres? <b aria-hidden="true">*</b></legend>
            <div class="kap__roles">
                @foreach (KawsayAporte::ROLES_META as $valor => $r)
                    <label class="kap__rol" style="--rol: {{ $r['color'] }}; --rol-texto: {{ $r['texto'] }}; --rol-sobre: {{ $r['sobre'] }}">
                        <input type="radio" name="rol_nombre" value="{{ $valor }}" required @checked(old('rol_nombre') === $valor)>
                        <span class="kap__rol-caja"><i class="fa {{ $r['icon'] }}" aria-hidden="true"></i> {{ $r['label'] }}</span>
                    </label>
                @endforeach
            </div>
        </fieldset>

        <div class="kap__campos">
            <label class="kap__campo">
                <span>Tu nombre <b aria-hidden="true">*</b></span>
                <input type="text" name="nombre" maxlength="255" required value="{{ old('nombre') }}" placeholder="Ej.: María Quispe">
            </label>
            <label class="kap__campo">
                <span>Institución</span>
                <input type="text" name="institucion" maxlength="255" value="{{ old('institucion') }}" placeholder="Ej.: I.E. 50001 de Ccorao">
            </label>
            <label class="kap__campo">
                <span>Lugar</span>
                <input type="text" name="ubicacion" maxlength="255" value="{{ old('ubicacion') }}" placeholder="Ej.: San Jerónimo, Cusco">
            </label>
            <label class="kap__campo kap__campo--doble">
                <span>Título</span>
                <input type="text" name="titulo" maxlength="255" value="{{ old('titulo') }}" placeholder="Ej.: Sembramos papa nativa con mis estudiantes">
            </label>
            <label class="kap__campo">
                <span><i class="fa fa-paperclip" aria-hidden="true"></i> Archivos (hasta 10)</span>
                <input type="file" name="archivos[]" multiple accept="{{ $aceptados }}" data-kap-archivos
                    title="Fotos 10 MB · PDF y Word 100 MB · Audio 150 MB · Video 300 MB">
                <ul class="kap__elegidos" data-kap-elegidos hidden></ul>
            </label>
            <label class="kap__campo kap__campo--ancho">
                <span>¿Qué quieres compartir?</span>
                <textarea name="detalle" rows="3" maxlength="5000" placeholder="Cuenta qué hiciste, cómo lo trabajaste y qué aprendieron.">{{ old('detalle') }}</textarea>
            </label>
        </div>

        <div class="kap__acciones">
            <button type="submit" class="kap__enviar"><i class="fa fa-paper-plane" aria-hidden="true"></i> Publicar mi aporte</button>
            <button type="button" class="kap__cancelar" data-kap-abrir>Cancelar</button>
            <small class="kap__nota">Fotos 10 MB · PDF y Word 100 MB · Audio 150 MB · Video 300 MB. Se publica al instante; los archivos tardan unos minutos en aparecer.</small>
        </div>
    </form>

    {{-- Lista de aportes --}}
    @if ($total)
        <h3 class="kap__lista-titulo">Aportes de la comunidad <span class="kap__cuenta">{{ $total }}</span></h3>
        <div class="kap__lista">
            @foreach ($aportes as $i => $aporte)
                @php
                    $r = KawsayAporte::metaRol($aporte->rol_nombre);
                    $iniciales = collect(preg_split('/\s+/', trim($aporte->nombre)))->filter()->take(2)->map(fn ($p) => mb_strtoupper(mb_substr($p, 0, 1)))->implode('');
                @endphp
                <article class="kap-item" style="--rol: {{ $r['color'] }}; --rol-texto: {{ $r['texto'] }}; --rol-sobre: {{ $r['sobre'] }}" @if ($i >= $visibles) hidden data-kap-extra @endif>
                    <header class="kap-item__head">
                        <span class="kap-item__avatar" aria-hidden="true">{{ $iniciales ?: '?' }}</span>
                        <div class="kap-item__quien">
                            <h3 class="kap-item__nombre">{{ $aporte->nombre }}</h3>
                            <p class="kap-item__meta">
                                <span class="kap-item__rol"><i class="fa {{ $r['icon'] }}" aria-hidden="true"></i> {{ $r['label'] }}</span>
                                @if ($aporte->institucion)<span><i class="fa fa-school" aria-hidden="true"></i> {{ $aporte->institucion }}</span>@endif
                                @if ($aporte->ubicacion)<span><i class="fa fa-location-dot" aria-hidden="true"></i> {{ $aporte->ubicacion }}</span>@endif
                                <span><time datetime="{{ $aporte->created_at->toDateString() }}">{{ $aporte->created_at->copy()->locale('es')->diffForHumans() }}</time></span>
                            </p>
                        </div>
                    </header>

                    @if ($aporte->titulo)
                        <h4 class="kap-item__titulo">{{ $aporte->titulo }}</h4>
                    @endif
                    @if ($aporte->detalle)
                        <p class="kap-item__detalle">{!! nl2br(e($aporte->detalle)) !!}</p>
                    @endif

                    @if ($aporte->archivos->isNotEmpty())
                        <ul class="kap-item__archivos">
                            @foreach ($aporte->archivos as $archivo)
                                @php
                                    $t = $tipos[$archivo->tipo] ?? ['icon' => 'fa-file', 'label' => ucfirst($archivo->tipo)];
                                    $nombreArchivo = $archivo->nombre_original ?: $t['label'];
                                    $listo = (bool) $archivo->drive_id;
                                    $verJs = $listo ? 'abrirVistaPreviaLibro(' . \Illuminate\Support\Js::from($archivo->drive_id) . ', ' . \Illuminate\Support\Js::from($nombreArchivo) . ", 'Abrir en nueva ventana')" : '';
                                @endphp
                                <li class="kap-file kap-file--{{ $archivo->tipo }}">
                                    @if ($archivo->pendiente)
                                        <span class="kap-file__estado"><i class="fa fa-spinner fa-spin" aria-hidden="true"></i> Procesando {{ mb_strtolower($t['label']) }}…</span>
                                    @elseif ($archivo->fallo_en)
                                        <span class="kap-file__estado kap-file__estado--error"><i class="fa fa-triangle-exclamation" aria-hidden="true"></i> No se pudo subir {{ $nombreArchivo }}</span>
                                    @elseif ($archivo->tipo === 'imagen' || $archivo->tipo === 'video')
                                        <button type="button" class="kap-file__mini" onclick="{{ $verJs }}" aria-label="{{ $archivo->tipo === 'video' ? 'Ver el video' : 'Ver la foto' }} {{ $nombreArchivo }}">
                                            <img src="{{ GoogleDriveService::getThumbnailUrl($archivo->drive_id, 400) }}" alt="" loading="lazy" onerror="this.style.display='none'">
                                            @if ($archivo->tipo === 'video')<span class="kap-file__play" aria-hidden="true"><i class="fa fa-play"></i></span>@endif
                                        </button>
                                    @elseif ($archivo->tipo === 'audio')
                                        <div class="kap-file__audio">
                                            @include('partials.audio-player', [
                                                'src' => route('kawsay.aporte.stream', $archivo),
                                                'title' => $nombreArchivo,
                                                'downloadUrl' => route('kawsay.aporte.descargar', $archivo),
                                            ])
                                        </div>
                                    @else
                                        <div class="kap-file__doc">
                                            <i class="fa {{ $t['icon'] }}" aria-hidden="true"></i>
                                            <span class="kap-file__nombre" title="{{ $nombreArchivo }}">{{ $nombreArchivo }}</span>
                                            <button type="button" class="kap-file__btn" onclick="{{ $verJs }}"><i class="fa fa-eye" aria-hidden="true"></i> Ver</button>
                                            <a class="kap-file__btn" href="{{ route('kawsay.aporte.descargar', $archivo) }}" rel="nofollow" aria-label="Descargar {{ $nombreArchivo }}"><i class="fa fa-download" aria-hidden="true"></i></a>
                                        </div>
                                    @endif
                                </li>
                            @endforeach
                        </ul>
                    @endif
                </article>
            @endforeach
        </div>
        @if ($total > $visibles)
            <button type="button" class="kap__mas" data-kap-mas>Ver los {{ $total - $visibles }} aportes restantes</button>
        @endif
    @else
        <div class="kap__vacio">
            <i class="fa fa-seedling" aria-hidden="true"></i>
            <p><strong>Todavía nadie ha compartido un aporte aquí.</strong><br>Puedes ser la primera persona: toca <em>Compartir un aporte</em>.</p>
        </div>
    @endif
</section>

<script>
    (function () {
        var form = document.getElementById('kap-form');
        if (!form) return;
        var abridores = document.querySelectorAll('[data-kap-abrir]');

        abridores.forEach(function (b) {
            b.addEventListener('click', function () {
                var abrir = form.hidden;
                form.hidden = !abrir;
                document.querySelector('.kap__cta').setAttribute('aria-expanded', abrir ? 'true' : 'false');
                if (abrir) {
                    form.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    var primero = form.querySelector('input[name="rol_nombre"]');
                    if (primero) setTimeout(function () { primero.focus({ preventScroll: true }); }, 350);
                }
            });
        });

        // Lista de archivos elegidos (nombre y peso), para saber qué se va a subir.
        var input = form.querySelector('[data-kap-archivos]');
        var lista = form.querySelector('[data-kap-elegidos]');
        input.addEventListener('change', function () {
            lista.innerHTML = '';
            Array.prototype.forEach.call(input.files, function (f) {
                var li = document.createElement('li');
                li.textContent = f.name + ' · ' + (f.size / 1048576).toFixed(1) + ' MB';
                lista.appendChild(li);
            });
            lista.hidden = !input.files.length;
        });

        // Botón de envío: evita doble clic mientras se suben los archivos.
        form.addEventListener('submit', function () {
            var b = form.querySelector('.kap__enviar');
            b.disabled = true;
            b.innerHTML = '<i class="fa fa-spinner fa-spin" aria-hidden="true"></i> Enviando…';
        });

        var mas = document.querySelector('[data-kap-mas]');
        if (mas) mas.addEventListener('click', function () {
            document.querySelectorAll('[data-kap-extra]').forEach(function (a) { a.hidden = false; });
            mas.remove();
        });
    })();
</script>
