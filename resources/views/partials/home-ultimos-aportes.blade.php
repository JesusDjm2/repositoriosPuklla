{{--
    "Últimas aportaciones" de la portada de Sisipedia (welcome → home-aporte-form).
    Carrusel con las últimas 15 (EnlacesController::index) y al final "Ver todas".
    - CSS scroll-snap, sin librerías: en celular se desliza con el dedo; en pantallas
      con mouse aparecen flechas (y con el teclado, Tab recorre las tarjetas).
    Recibe $ultimosAportes (con category y archivos:id,aportacion_id,tipo,drive_id).
    Estilos: public/css/sisipedia.css (.sisi-carrusel*)
--}}
@if (isset($ultimosAportes) && $ultimosAportes->isNotEmpty())
    <div class="sisi-home-ap__ultimos sisi-carrusel" data-sisi-carrusel>
        <div class="sisi-cabecera-seccion">
            <h3 class="sisi-titulo-seccion" id="sisi-ultimos-aportes">
                <i class="fa fa-clock" aria-hidden="true"></i>Últimas aportaciones
            </h3>
            <div class="sisi-carrusel__flechas" aria-hidden="true">
                <button type="button" class="sisi-carrusel__flecha" data-sisi-carrusel-ant tabindex="-1" title="Anteriores">
                    <i class="fa fa-chevron-left"></i>
                </button>
                <button type="button" class="sisi-carrusel__flecha" data-sisi-carrusel-sig tabindex="-1" title="Siguientes">
                    <i class="fa fa-chevron-right"></i>
                </button>
            </div>
        </div>

        <ul class="sisi-carrusel__pista" data-sisi-carrusel-pista aria-labelledby="sisi-ultimos-aportes">
            @foreach ($ultimosAportes as $uap)
                <li class="sisi-carrusel__item">
                    @include('partials.aporte-tarjeta', ['uap' => $uap, 'compacta' => true])
                </li>
            @endforeach
            <li class="sisi-carrusel__item">
                <a href="{{ route('sisipedia.aportaciones.publico') }}" class="sisi-carrusel__todas">
                    <span class="sisi-carrusel__todas-icono" aria-hidden="true"><i class="fa fa-th-large"></i></span>
                    <span class="sisi-carrusel__todas-texto">Ver todas las aportaciones</span>
                    <span class="sisi-carrusel__todas-sub">Fotos, audios, videos y documentos de la comunidad</span>
                    <i class="fa fa-arrow-right sisi-carrusel__todas-flecha" aria-hidden="true"></i>
                </a>
            </li>
        </ul>
    </div>

    <script>
        (function () {
            var raiz = document.currentScript.previousElementSibling;
            if (!raiz || !raiz.matches('[data-sisi-carrusel]')) return;
            var pista = raiz.querySelector('[data-sisi-carrusel-pista]');
            var ant = raiz.querySelector('[data-sisi-carrusel-ant]');
            var sig = raiz.querySelector('[data-sisi-carrusel-sig]');
            var mover = function (dir) {
                var reducido = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
                pista.scrollBy({ left: dir * pista.clientWidth * 0.9, behavior: reducido ? 'auto' : 'smooth' });
            };
            var actualizar = function () {
                var max = pista.scrollWidth - pista.clientWidth - 2;
                ant.disabled = pista.scrollLeft <= 2;
                sig.disabled = pista.scrollLeft >= max;
            };
            ant.addEventListener('click', function () { mover(-1); });
            sig.addEventListener('click', function () { mover(1); });
            pista.addEventListener('scroll', function () { window.requestAnimationFrame(actualizar); }, { passive: true });
            window.addEventListener('resize', actualizar);
            actualizar();
        })();
    </script>
@endif
