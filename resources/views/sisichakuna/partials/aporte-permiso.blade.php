{{--
    Casilla obligatoria de permiso en los formularios públicos de aportes.
    Recibe $idPermiso (id único del checkbox en la página).
    El material se publica al instante: la persona confirma que puede compartirlo
    y, si es menor de edad, que un adulto responsable está de acuerdo.
    Estilos: public/css/sisipedia.css (.aporte-permiso)
--}}
<div class="aporte-permiso @error('acepto') is-invalid @enderror">
    <input class="aporte-permiso__check" type="checkbox" name="acepto" value="1" id="{{ $idPermiso }}" required
           @checked(old('acepto'))>
    <label class="aporte-permiso__label" for="{{ $idPermiso }}">
        Tengo permiso para compartir este material y las personas que aparecen están de acuerdo.
        <span class="aporte-permiso__nota">Si soy estudiante, mi familia o mi docente sabe que lo estoy compartiendo.</span>
    </label>
</div>
