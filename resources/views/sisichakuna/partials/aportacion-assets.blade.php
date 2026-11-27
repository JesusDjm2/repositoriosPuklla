{{--
    Modal de imagen y script de las tarjetas de aporte (partials.aportacion-card).
    Lo incluyen la página de un tema (sisichakuna.detalle) y la página de un aporte
    (sisichakuna.aportaciones.show).
    Estilos: public/css/sisipedia.css · Script: public/js/aportes.js
--}}
@once
    <div class="modal fade" id="sisipediaDetalleImageModal" tabindex="-1" aria-hidden="true" aria-labelledby="sisipediaDetalleImageModalName">
        <div class="modal-dialog modal-xl modal-dialog-centered">
            <div class="modal-content sisi-imgmodal">
                <div class="modal-header sisi-imgmodal__head">
                    <h2 class="modal-title sisi-imgmodal__title">
                        <i class="fa fa-image" aria-hidden="true"></i>
                        <span id="sisipediaDetalleImageModalName"></span>
                    </h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body sisi-imgmodal__body">
                    <img id="sisipediaDetalleImageModalImg" src="" alt="" class="sisi-imgmodal__img">
                </div>
            </div>
        </div>
    </div>
@endonce
@include('sisichakuna.partials.aportes-js')
