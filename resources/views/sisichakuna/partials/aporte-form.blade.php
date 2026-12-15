{{--
    Formulario compacto para compartir un aporte (portada de Sisipedia y página de un tema).
    Un solo formulario para los dos lugares: antes eran dos copias con pasos, tarjetas
    grandes de rol y el editor Summernote (pesado en celulares).

    Recibe:
      $action   URL del POST
      $prefijo  prefijo único para los id de los campos (dos formularios no chocan)
      $titulo   (opcional) texto del encabezado
      $ayuda    (opcional) texto pequeño bajo el título
      $enModal  (opcional) true = dentro del popup de la portada: el formulario se ve completo,
                sin el desplegable (el popup ya es el "abrir").

    - <details> nativo: se abre y cierra sin JavaScript; abierto si hay errores.
    - Sin JS el formulario se envía normal. Con public/js/aportes.js se envía con
      barra de progreso, se listan los archivos con su peso y los errores se muestran
      sin recargar la página.
    Estilos: public/css/sisipedia.css (.apf*)
--}}
@php
    $p = $prefijo;
    $abierto = $errors->any();
    $enModal = $enModal ?? false;
    $Aportacion = \App\Models\sisipedia\Aportacion::class;
@endphp
@if ($enModal)
<div class="apf apf--modal" data-apf>
@else
<details class="apf" data-apf @if ($abierto) open @endif>
    <summary class="apf__summary">
        <span class="apf__summary-icon" aria-hidden="true"><i class="fa fa-plus"></i></span>
        <span class="apf__summary-text">
            <span class="apf__summary-title">{{ $titulo ?? 'Comparte un aporte' }}</span>
            <span class="apf__summary-sub">{{ $ayuda ?? 'Fotos, audios, videos o documentos. Toma un par de minutos.' }}</span>
        </span>
        <span class="apf__summary-cta">
            <span class="apf__summary-cta-abrir">Quiero aportar</span>
            <span class="apf__summary-cta-cerrar">Cerrar</span>
            <i class="fa fa-chevron-down" aria-hidden="true"></i>
        </span>
    </summary>
@endif

    <form class="apf__form" action="{{ $action }}" method="POST" enctype="multipart/form-data" data-apf-form>
        @csrf
        @include('sisichakuna.partials.aporte-trampa')

        {{-- Errores: del servidor (envío sin JS) o los que pinta aportes.js --}}
        <div class="apf__errores" role="alert" data-apf-errores @unless ($errors->any()) hidden @endunless>
            <p class="apf__errores-titulo"><i class="fa fa-exclamation-circle" aria-hidden="true"></i>Revisa esto antes de enviar:</p>
            <ul data-apf-errores-lista>
                @foreach ($errors->all() as $e)
                    <li>{{ $e }}</li>
                @endforeach
            </ul>
        </div>

        <fieldset class="apf__roles">
            <legend class="apf__label">¿Quién eres? <span class="apf__req" aria-hidden="true">*</span></legend>
            <div class="apf__roles-grid">
                @foreach ($Aportacion::ROL_META as $valor => $meta)
                    <label class="apf-rol" style="--rol-color: {{ $meta['color'] }};">
                        <input type="radio" name="rol_nombre" value="{{ $valor }}" required @checked(old('rol_nombre') === $valor)>
                        <span class="apf-rol__ui">
                            <i class="fa {{ $meta['icon'] }}" aria-hidden="true"></i><span>{!! str_replace('/', '/<wbr>', e($Aportacion::etiquetaRol($valor))) !!}</span>
                        </span>
                    </label>
                @endforeach
            </div>
        </fieldset>

        <div class="apf__grid">
            <div class="apf__campo apf__campo--nombre">
                <label class="apf__label" for="{{ $p }}_nombre">Tu nombre <span class="apf__req" aria-hidden="true">*</span></label>
                <input type="text" id="{{ $p }}_nombre" name="nombre_ol" value="{{ old('nombre_ol') }}" required maxlength="255"
                       autocomplete="name" class="apf__input @error('nombre_ol') is-invalid @enderror">
                <small class="apf__ayuda apf__ayuda--menor">Por ser estudiante, solo se mostrará tu primer nombre y la inicial de tu apellido.</small>
            </div>
            <div class="apf__campo">
                <label class="apf__label" for="{{ $p }}_institucion">Escuela o institución</label>
                <input type="text" id="{{ $p }}_institucion" name="institucion" value="{{ old('institucion') }}" maxlength="255"
                       autocomplete="organization" class="apf__input">
            </div>
            <div class="apf__campo">
                <label class="apf__label" for="{{ $p }}_ubicacion">Comunidad o lugar</label>
                <input type="text" id="{{ $p }}_ubicacion" name="ubicacion" value="{{ old('ubicacion') }}" maxlength="255"
                       class="apf__input">
            </div>
            <div class="apf__campo apf__campo--full">
                <label class="apf__label" for="{{ $p }}_titulo">¿De qué trata tu aporte?</label>
                <input type="text" id="{{ $p }}_titulo" name="titulo" value="{{ old('titulo') }}" maxlength="255"
                       placeholder="Ej.: Plantas medicinales de mi comunidad"
                       class="apf__input @error('titulo') is-invalid @enderror">
            </div>
            <div class="apf__campo apf__campo--full">
                <label class="apf__label" for="{{ $p }}_detalle">Cuéntanos más <span class="apf__opcional">(opcional)</span></label>
                <textarea id="{{ $p }}_detalle" name="detalle" rows="3" maxlength="20000"
                          placeholder="¿Quién lo hizo, dónde, para qué sirve?"
                          class="apf__input apf__input--area @error('detalle') is-invalid @enderror">{{ old('detalle') }}</textarea>
            </div>
        </div>

        <div class="apf__archivos">
            <label class="apf__drop @error('archivos') is-invalid @enderror @error('archivos.*') is-invalid @enderror" for="{{ $p }}_archivos" data-apf-drop>
                <span class="apf__drop-icon" aria-hidden="true"><i class="fa fa-cloud-upload-alt"></i></span>
                <span class="apf__drop-text">
                    <span class="apf__drop-title">Agrega fotos, audios, videos o documentos</span>
                    <span class="apf__drop-sub">Hasta 20 archivos · Foto 10 MB · PDF y Word 100 MB · Audio 150 MB · Video 300 MB</span>
                </span>
                <span class="apf__drop-btn" aria-hidden="true">Elegir</span>
            </label>
            <input type="file" id="{{ $p }}_archivos" name="archivos[]" multiple class="apf__file" data-apf-file
                   accept=".jpg,.jpeg,.png,.webp,.gif,.pdf,.doc,.docx,.mp3,.wav,.ogg,.mp4,.webm,.mov,.m4v">
            <ul class="apf__lista" data-apf-lista hidden></ul>
            <p class="apf__peso" data-apf-peso aria-live="polite" hidden></p>
        </div>

        @include('sisichakuna.partials.aporte-permiso', ['idPermiso' => $p.'_acepto'])

        <div class="apf__progreso" data-apf-progreso hidden>
            <div class="apf__barra" role="progressbar" aria-label="Subiendo tu aporte" aria-valuemin="0" aria-valuemax="100" aria-valuenow="0">
                <span data-apf-barra></span>
            </div>
            <p class="apf__progreso-texto" data-apf-progreso-texto aria-live="polite"></p>
        </div>

        <div class="apf__acciones">
            <button type="submit" class="apf__enviar" data-apf-enviar>
                <i class="fa fa-paper-plane" aria-hidden="true"></i><span data-apf-enviar-texto>Publicar mi aporte</span>
            </button>
            <p class="apf__nota"><i class="fa fa-globe-americas" aria-hidden="true"></i>Se publica al instante para que todos lo vean.</p>
        </div>
    </form>
@if ($enModal)
</div>
@else
</details>
@endif
@include('sisichakuna.partials.aportes-js')
