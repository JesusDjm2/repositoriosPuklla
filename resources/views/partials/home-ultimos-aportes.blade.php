{{--
    "Últimas aportaciones" de la portada de Sisipedia (welcome → home-aporte-form).
    Recibe $ultimosAportes (con category y archivos:id,aportacion_id,tipo,drive_id).
    Cada tarjeta abre la página propia del aporte. Estilos: public/css/sisipedia.css
--}}
@if (isset($ultimosAportes) && $ultimosAportes->isNotEmpty())
    <div class="sisi-home-ap__ultimos">
        <div class="sisi-cabecera-seccion">
            <h3 class="sisi-titulo-seccion">
                <i class="fa fa-clock" aria-hidden="true"></i>Últimas aportaciones
            </h3>
            <a href="{{ route('sisipedia.aportaciones.publico') }}" class="sisi-btn sisi-btn--secundario">
                Ver todos los aportes <i class="fa fa-arrow-right" aria-hidden="true"></i>
            </a>
        </div>
        <div class="sisi-grid-tarjetas">
            @foreach ($ultimosAportes as $uap)
                @include('partials.aporte-tarjeta', ['uap' => $uap, 'compacta' => true])
            @endforeach
        </div>
    </div>
@endif
