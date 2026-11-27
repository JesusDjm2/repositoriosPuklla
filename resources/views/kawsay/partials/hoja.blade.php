{{--
    Hoja decorativa (PNG sin fondo: public/img/kawsay/decoracion/hoja.png).
    Se acomoda a cualquier lado; el contenedor debe tener position:relative.
      $lado:  'der' (arriba a la derecha, por defecto) | 'izq' (arriba a la izquierda, en espejo)
      $ancho: ancho CSS (por defecto clamp(80px, 11vw, 150px))
      $giro:  grados de giro (por defecto 0)
      $clase: clases extra (p. ej. para bajarla: k-hoja--abajo)
    Estilos: public/css/kawsay.css (.k-hoja)
--}}
<img src="{{ asset('img/kawsay/decoracion/hoja.png') }}" alt="" aria-hidden="true" width="574" height="474" loading="lazy" decoding="async"
    class="k-hoja k-hoja--{{ $lado ?? 'der' }} {{ $clase ?? '' }}"
    style="{{ isset($ancho) ? '--hoja-ancho: ' . $ancho . ';' : '' }}{{ isset($giro) ? '--hoja-giro: ' . $giro . 'deg;' : '' }}">
