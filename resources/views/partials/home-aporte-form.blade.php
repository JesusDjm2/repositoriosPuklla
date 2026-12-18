{{--
    Bloque "Comparte tu experiencia" de la portada de Sisipedia (welcome).
    - En la página: una franja compacta con el botón "Compartir un aporte" y debajo
      las últimas aportaciones (antes el formulario ocupaba media pantalla).
    - El formulario (sisichakuna.partials.aporte-form, modo enModal) vive en un <dialog>
      nativo: en celular sale desde abajo (bottom sheet), en escritorio centrado.
    - Se abre solo si la URL trae #home-aporte-standalone o #aportar (enlaces desde
      Aportes y desde cada aporte) o si el servidor devolvió errores del formulario.
    Estilos: public/css/sisipedia.css (.sisi-home-ap*, .sisi-dlg*)
--}}
<section id="home-aporte-standalone" class="sisi-home-ap sisi-home-ap--full" aria-labelledby="sisi-home-ap-titulo">
    <div class="sisi-ap-parallax">
        <div class="sisi-ap-parallax__overlay" aria-hidden="true"></div>
        <div class="sisi-ap-parallax__inner">
            <div class="container">
                <div class="sisi-ap-parallax__content">
                    <span class="sisi-ap-parallax__badge">
                        <i class="fa fa-hands-helping" aria-hidden="true"></i> Comunidad Radio Pukllasunchis
                    </span>
                    <h2 class="sisi-ap-parallax__titulo" id="sisi-home-ap-titulo">Comparte tu experiencia</h2>
                    <p class="sisi-ap-parallax__sub">
                        ¿Tienes fotos, audios, videos o documentos de tu comunidad o tu escuela? Súmalos al archivo vivo.
                    </p>
                </div>
            </div>

            <div class="sisi-ap-parallax__action-wrap">
                <button type="button" class="sisi-ap-cta__btn sisi-ap-cta__btn--hero" data-sisi-dlg-abrir="sisi-aportar" aria-haspopup="dialog">
                    <span class="sisi-ap-cta__btn-icon" aria-hidden="true"><i class="fa fa-plus"></i></span>
                    <span class="sisi-ap-cta__btn-text">Compartir un aporte</span>
                    <span class="sisi-ap-cta__btn-arrow" aria-hidden="true"><i class="fa fa-arrow-right"></i></span>
                </button>
            </div>
        </div>
    </div>

    <div class="container">
        @include('partials.home-ultimos-aportes')
    </div>
</section>

<dialog class="sisi-dlg" id="sisi-aportar" aria-labelledby="sisi-aportar-titulo"
    @if ($errors->any()) data-sisi-dlg-auto @endif>
    <div class="sisi-dlg__panel">
        <header class="sisi-dlg__head">
            <div class="sisi-dlg__head-texto">
                <span class="sisi-eyebrow"><i class="fa fa-hands-helping" aria-hidden="true"></i>Comunidad Sisichakunaq</span>
                <h2 class="sisi-dlg__titulo" id="sisi-aportar-titulo">Comparte tu experiencia</h2>
                <p class="sisi-dlg__sub">Fotos, audios, videos o documentos. Toma un par de minutos.</p>
            </div>
            <button type="button" class="sisi-dlg__cerrar" data-sisi-dlg-cerrar aria-label="Cerrar">
                <i class="fa fa-times" aria-hidden="true"></i>
            </button>
        </header>
        <div class="sisi-dlg__cuerpo">
            @include('sisichakuna.partials.aporte-form', [
                'action' => route('sisipedia.aportaciones.general.store'),
                'prefijo' => 'home_ap',
                'enModal' => true,
            ])
        </div>
    </div>
</dialog>

<script>
    /* Popup del formulario de aportes (dialog nativo: Esc cierra, el foco queda dentro). */
    (function () {
        var dlg = document.getElementById('sisi-aportar');
        if (!dlg || typeof dlg.showModal !== 'function') return; // navegador muy viejo: el botón no hace nada grave
        var abrir = function () { if (!dlg.open) { dlg.showModal(); document.documentElement.classList.add('sisi-dlg-abierto'); } };
        var cerrar = function () { dlg.close(); };
        dlg.addEventListener('close', function () { document.documentElement.classList.remove('sisi-dlg-abierto'); });
        document.querySelectorAll('[data-sisi-dlg-abrir="sisi-aportar"]').forEach(function (b) { b.addEventListener('click', abrir); });
        dlg.querySelectorAll('[data-sisi-dlg-cerrar]').forEach(function (b) { b.addEventListener('click', cerrar); });
        // Tocar fuera del panel (en el fondo oscuro) cierra.
        dlg.addEventListener('click', function (e) { if (e.target === dlg) cerrar(); });
        if (dlg.hasAttribute('data-sisi-dlg-auto') || /^#(home-aporte-standalone|aportar)$/.test(location.hash)) abrir();
    })();
</script>
