{{--
    Lista de documentos de un tema: Fichas, Teoría, Presentaciones y Bibliografía
    (/kawsay/{area}/{tema}/{tipo}). Migas "Tema › Formato", ilustración a la izquierda
    (solo PC), hoja decorativa y la lista: ícono, título, formato · peso · nivel, y dos
    acciones con contador: Ver (vista previa, cuenta vistas) y Descargar (cuenta descargas).
    Solo en Fichas: puntos de color de las materias donde se aplica y filtro por materia
    (colores asignados en Kawsay-Materias).
    Recibe: $archivos (fichas con ->materias si existen), $tema, $tipo, $tipoSlug, $areaSlug, $temaSlug.
    Estilos: public/css/kawsay.css (.kfichas*)
--}}
@php
    $textos = [
        'ficha' => ['Fichas', 'Actividades y guías prácticas para aprender haciendo.'],
        'teoria' => ['Teoría', 'Lecturas para entender el tema a fondo.'],
        'presentacion' => ['Presentaciones', 'Diapositivas listas para explicar el tema en clase.'],
        'bibliografia' => ['Bibliografía', 'Libros y documentos para seguir profundizando.'],
    ];
    [$tituloPagina, $subtitulo] = $textos[$tipoSlug] ?? [$tipo['label'], ''];

    $esFicha = $tipoSlug === 'ficha';
    $materias = $esFicha ? \App\Models\KawsayMateria::lista() : collect();
    $conDescargas = \App\Services\Contador::columnaExiste('kawsay_archivos', 'descargas');
    $conteoMateria = $materias->mapWithKeys(fn ($m) => [$m->id => $archivos->filter(fn ($a) => $a->relationLoaded('materias') && $a->materias->contains('id', $m->id))->count()]);
    $n = fn ($v) => \App\Services\Contador::formato((int) $v);

    // Formato e ícono según la extensión del archivo original
    $formatoDe = function ($archivo) {
        $ext = strtolower(pathinfo((string) $archivo->nombre_original, PATHINFO_EXTENSION));
        return match (true) {
            in_array($ext, ['ppt', 'pptx']) => ['PowerPoint', 'fa-file-powerpoint'],
            in_array($ext, ['doc', 'docx']) => ['Word', 'fa-file-word'],
            $archivo->tipo === 'imagen' => ['Imagen', 'fa-file-image'],
            default => ['PDF', 'fa-file-lines'],
        };
    };
@endphp

<section class="kfichas" aria-labelledby="kfichas-titulo">
    <div class="container">
        <div class="kfichas__card">
            <nav class="kfichas__migas" aria-label="Estás aquí">
                <a href="{{ route('kawsay.tema', [$areaSlug, $temaSlug]) }}">{{ $tema->titulo }}</a>
                <i class="fa fa-chevron-right" aria-hidden="true"></i>
                <span aria-current="page">{{ $tituloPagina }}</span>
            </nav>

            <div class="kfichas__grid">
                <figure class="kfichas__ilustracion" aria-hidden="true">
                    <img src="{{ asset('img/kawsay/fichas/ilustracion-biohuerto.png') }}" alt="" width="440" height="1155" loading="lazy" decoding="async">
                </figure>

                <div class="kfichas__cuerpo">
                    <header class="kfichas__head">
                        <h1 class="kfichas__titulo" id="kfichas-titulo">{{ $tituloPagina }}</h1>
                        @if ($subtitulo)
                            <p class="kfichas__sub">{{ $subtitulo }}</p>
                        @endif
                        @include('kawsay.partials.hoja', ['lado' => 'der', 'clase' => 'kfichas__hoja'])
                    </header>

                    @if ($esFicha && $materias->isNotEmpty() && $archivos->isNotEmpty())
                        {{-- Filtro por materia: también es la leyenda de los colores --}}
                        <div class="kfichas__filtros" role="group" aria-label="Filtrar por materia">
                            <button type="button" class="kfichas__filtro is-activo" data-kfichas-filtro="" aria-pressed="true">
                                Todas <span class="kfichas__filtro-n">{{ $archivos->count() }}</span>
                            </button>
                            @foreach ($materias as $m)
                                <button type="button" class="kfichas__filtro" data-kfichas-filtro="{{ $m->id }}" aria-pressed="false"
                                    title="{{ $m->nombre }}" data-nombre="{{ $m->nombre }}" style="--materia: {{ $m->color }}">
                                    <span class="kfichas__punto" aria-hidden="true"></span> {{ $m->etiqueta }}
                                    <span class="kfichas__filtro-n">{{ $conteoMateria[$m->id] ?? 0 }}</span>
                                </button>
                            @endforeach
                        </div>
                    @endif

                    @if ($archivos->isEmpty())
                        <p class="kfichas__vacio">Todavía no hay {{ mb_strtolower($tituloPagina) }} en este tema. Vuelve pronto.</p>
                    @else
                        <ul class="kfichas__lista {{ $esFicha ? '' : 'kfichas__lista--sin-materias' }}" id="kfichas-lista">
                            @foreach ($archivos as $archivo)
                                @php
                                    [$formato, $icono] = $formatoDe($archivo);
                                    $susMaterias = $esFicha && $archivo->relationLoaded('materias') ? $archivo->materias : collect();
                                    $verJs = 'abrirVistaPreviaLibro(' . \Illuminate\Support\Js::from($archivo->drive_id) . ', ' . \Illuminate\Support\Js::from($archivo->titulo) . ", 'Abrir en nueva ventana')";
                                @endphp
                                <li class="kfichas__item" data-materias=" {{ $susMaterias->pluck('id')->implode(' ') }} ">
                                    @if ($esFicha)
                                        {{-- Puntos de color: en qué materias se puede aplicar esta ficha --}}
                                        <span class="kfichas__puntos" title="{{ $susMaterias->isNotEmpty() ? 'Se aplica en: ' . $susMaterias->pluck('nombre')->implode(', ') : 'Sin materia asignada' }}">
                                            @foreach ($susMaterias as $m)
                                                <span class="kfichas__punto" style="--materia: {{ $m->color }}"></span>
                                            @endforeach
                                            @if ($susMaterias->isNotEmpty())
                                                <span class="sr-only">Se aplica en {{ $susMaterias->pluck('nombre')->implode(', ') }}.</span>
                                            @endif
                                        </span>
                                    @endif
                                    <span class="kfichas__icono" aria-hidden="true"><i class="fa-regular {{ $icono }}"></i></span>
                                    <div class="kfichas__info">
                                        <h2 class="kfichas__nombre">{{ $archivo->titulo }}</h2>
                                        <p class="kfichas__meta">
                                            <span>{{ $formato }}</span>
                                            @if ($archivo->peso_mb)<span>{{ $archivo->peso_mb }} MB</span>@endif
                                            @if ($archivo->nivel)<span>{{ $archivo->nivel }}</span>@endif
                                        </p>
                                        @if ($archivo->descripcion)
                                            <p class="kfichas__desc">{{ $archivo->descripcion }}</p>
                                        @endif
                                    </div>
                                    <div class="kfichas__acciones">
                                        <button type="button" class="kfichas__btn kfichas__btn--ver"
                                            data-kawsay-vista="{{ route('kawsay.archivo.vista', $archivo) }}"
                                            onclick="{{ $verJs }}"
                                            aria-label="Ver {{ $archivo->titulo }} ({{ $n($archivo->vistas) }} vistas)">
                                            <i class="fa fa-eye" aria-hidden="true"></i> <span>Ver</span>
                                            <span class="kfichas__contador" data-kfichas-contador title="Vistas">{{ $n($archivo->vistas) }}</span>
                                        </button>
                                        <a class="kfichas__btn" href="{{ route('kawsay.archivo.descargar', $archivo) }}" rel="nofollow"
                                            aria-label="Descargar {{ $archivo->titulo }}{{ $conDescargas ? ' (' . $n($archivo->descargas) . ' descargas)' : '' }}">
                                            <i class="fa fa-download" aria-hidden="true"></i> <span>Descargar</span>
                                            @if ($conDescargas)
                                                <span class="kfichas__contador" data-kfichas-contador title="Descargas">{{ $n($archivo->descargas) }}</span>
                                            @endif
                                        </a>
                                    </div>
                                </li>
                            @endforeach

                            @if ($esFicha)
                                <li class="kfichas__item kfichas__item--nota" id="kfichas-vacio" hidden>
                                    <span class="kfichas__icono" aria-hidden="true"><i class="fa fa-seedling"></i></span>
                                    <p class="kfichas__nota">Todavía no hay fichas de <strong id="kfichas-vacio-materia"></strong> en este tema. Prueba con otra materia o mira <button type="button" class="kfichas__enlace" data-kfichas-filtro="">todas las fichas</button>.</p>
                                </li>
                            @endif
                        </ul>
                    @endif
                </div>
            </div>
        </div>
    </div>
</section>

<script>
    (function () {
        var lista = document.getElementById('kfichas-lista');
        if (!lista) return;
        var items = lista.querySelectorAll('.kfichas__item[data-materias]');
        var vacio = document.getElementById('kfichas-vacio');
        var vacioMateria = document.getElementById('kfichas-vacio-materia');
        var filtros = document.querySelectorAll('.kfichas__filtro');

        // Filtro por materia (solo fichas), sin recargar. Una ficha puede estar en varias materias.
        if (vacio) {
            document.addEventListener('click', function (e) {
                var b = e.target.closest('[data-kfichas-filtro]');
                if (!b) return;
                var m = b.getAttribute('data-kfichas-filtro');
                var visibles = 0;
                items.forEach(function (it) {
                    var ok = !m || it.getAttribute('data-materias').indexOf(' ' + m + ' ') !== -1;
                    it.hidden = !ok;
                    if (ok) visibles++;
                });
                var activo = null;
                filtros.forEach(function (f) {
                    var es = f.getAttribute('data-kfichas-filtro') === m;
                    f.classList.toggle('is-activo', es);
                    f.setAttribute('aria-pressed', es ? 'true' : 'false');
                    if (es) activo = f;
                });
                vacio.hidden = visibles > 0;
                if (!visibles && activo) vacioMateria.textContent = activo.getAttribute('data-nombre') || '';
            });
        }

        // Al pulsar Ver o Descargar, el número sube en el momento (una vez por página;
        // el servidor cuenta una vez por persona).
        lista.addEventListener('click', function (e) {
            var b = e.target.closest('.kfichas__btn');
            if (!b || b.__contado) return;
            b.__contado = true;
            var c = b.querySelector('[data-kfichas-contador]');
            if (c) c.textContent = (parseInt(c.textContent.replace(/\D/g, ''), 10) + 1).toLocaleString('en-US');
        });
    })();
</script>
