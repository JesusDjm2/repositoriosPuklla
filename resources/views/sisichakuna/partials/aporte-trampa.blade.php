{{--
    Campo trampa (honeypot) de los formularios públicos de aportes.
    Las personas no lo ven ni lo alcanzan con el teclado; los robots que llenan
    todos los campos sí lo completan y AportacionController::esBot() descarta el envío.
    Estilos: public/css/sisipedia.css (.aporte-trampa)
--}}
<div class="aporte-trampa" aria-hidden="true">
    <label>Deja este campo vacío
        <input type="text" name="sitio_web" value="" tabindex="-1" autocomplete="off">
    </label>
</div>
