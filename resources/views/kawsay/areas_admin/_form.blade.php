{{--
    Formulario de área (crear y editar). Recibe: $area (KawsayArea o null), $action, $metodo ('POST'|'PUT').
    - Imagen: vista previa inmediata al elegir, "Quitar" se puede deshacer y avisa si pesa más de 2 MB.
    - A la derecha, vista previa en vivo de la pestaña del área en el Panel Kawsay.
    Estilos: resources/sass/admin/modules/_kawsay.scss (.kaf-*)
--}}
@php
    $nombre = old('nombre', $area->nombre ?? '');
    $color = old('color', ($area->color ?? null) ?: '#6e7d1e');
    $imagenActual = $area && $area->imagen ? asset($area->imagen) : null;
    $quitar = (bool) old('remove_imagen');
    // El panel usa Font Awesome 4: los íconos de FA 6 de las áreas se traducen (KawsayTaxonomia::iconoAdmin)
    $icono = \App\Services\KawsayTaxonomia::iconoAdmin(($area->icono ?? null) ?: 'fa-leaf');
@endphp

<form action="{{ $action }}" method="POST" enctype="multipart/form-data" class="kaf" data-kaf
      style="--area-color: {{ $color }}">
    @csrf
    @if ($metodo === 'PUT') @method('PUT') @endif

    @if ($errors->any())
        <div class="alert alert-danger kaf__errores" role="alert">
            <strong>Revisa esto antes de guardar:</strong>
            <ul class="mb-0">@foreach ($errors->all() as $e)<li>{{ $e }}</li>@endforeach</ul>
        </div>
    @endif

    <div class="kaf__grid">
        <div class="kaf__main">
            <section class="kaf__card">
                <h2 class="kaf__titulo">Datos del área</h2>
                <div class="kaf__fila">
                    <div class="form-group kaf__campo">
                        <label class="bv-form-label" for="kaf_nombre">Nombre</label>
                        <input type="text" id="kaf_nombre" name="nombre" class="form-control" required maxlength="255"
                               value="{{ $nombre }}" data-kaf-nombre placeholder="Ej.: Territorio Vivo">
                    </div>
                    <div class="form-group kaf__campo kaf__campo--color">
                        <label class="bv-form-label" for="kaf_color">Color</label>
                        <div class="kaf__color">
                            <input type="color" id="kaf_color" name="color" value="{{ $color }}" data-kaf-color aria-describedby="kaf_color_hex">
                            <code id="kaf_color_hex" data-kaf-color-hex>{{ $color }}</code>
                        </div>
                    </div>
                </div>
                <div class="form-group mb-0">
                    <label class="bv-form-label" for="kaf_desc">Descripción <span class="kaf__opcional">(opcional)</span></label>
                    <textarea id="kaf_desc" name="descripcion" class="form-control" rows="3" maxlength="2000" data-kaf-desc
                              placeholder="Una frase que resume el área. Se ve en la portada de Kawsay y en la cabecera del área.">{{ old('descripcion', $area->descripcion ?? '') }}</textarea>
                    <small class="kaf__contador"><span data-kaf-desc-n>{{ mb_strlen(old('descripcion', $area->descripcion ?? '')) }}</span> / 2000</small>
                </div>
            </section>

            <section class="kaf__card">
                <h2 class="kaf__titulo">Imagen</h2>
                <div class="kaf-img {{ $imagenActual && ! $quitar ? 'tiene-imagen' : '' }}" data-kaf-img
                     data-original="{{ $imagenActual }}">
                    <div class="kaf-img__preview" aria-hidden="true">
                        <img src="{{ $imagenActual && ! $quitar ? $imagenActual : '' }}" alt="" data-kaf-img-preview>
                        <i class="fa {{ $icono }} kaf-img__icono"></i>
                    </div>
                    <div class="kaf-img__texto">
                        <p class="kaf-img__estado" data-kaf-img-estado aria-live="polite">
                            @if ($imagenActual && ! $quitar)
                                Imagen actual
                            @elseif ($quitar)
                                Sin imagen: se mostrará el ícono del área.
                            @else
                                Sin imagen: se muestra el ícono del área.
                            @endif
                        </p>
                        <p class="kaf-img__ayuda">Se ve en la portada de Kawsay, en la cabecera del área y en su pestaña del panel.
                            Mejor cuadrada; JPG, PNG o WEBP de hasta 2 MB.</p>
                        <div class="kaf-img__acciones">
                            <label for="kaf_imagen" class="btn btn-sm btn-primary mb-0">
                                <i class="fa fa-upload"></i> <span data-kaf-img-subir>{{ $imagenActual ? 'Cambiar imagen' : 'Subir imagen' }}</span>
                            </label>
                            <button type="button" class="btn btn-sm btn-outline-danger" data-kaf-img-quitar
                                    @unless ($imagenActual && ! $quitar) hidden @endunless>
                                <i class="fa fa-trash"></i> Quitar imagen
                            </button>
                            <button type="button" class="btn btn-sm btn-link" data-kaf-img-deshacer hidden>
                                <i class="fa fa-undo"></i> Deshacer
                            </button>
                        </div>
                        <p class="kaf-img__error" data-kaf-img-error role="alert" hidden></p>
                    </div>
                    <input type="file" id="kaf_imagen" name="imagen" class="kaf-img__file" accept="image/jpeg,image/png,image/webp" data-kaf-img-file>
                    <input type="hidden" name="remove_imagen" value="{{ $quitar ? 1 : 0 }}" data-kaf-img-remove>
                </div>
            </section>
        </div>

        {{-- Vista previa en vivo de la pestaña --}}
        <aside class="kaf__aside">
            <div class="kaf__card kaf__preview">
                <p class="kaf__preview-label">Así se verá en el panel</p>
                <div class="kaf__tab">
                    <span class="kaf__tab-circulo {{ $imagenActual && ! $quitar ? 'tiene-imagen' : '' }}">
                        <img src="{{ $imagenActual && ! $quitar ? $imagenActual : '' }}" alt="" data-kaf-tab-img>
                        <i class="fa {{ $icono }}"></i>
                    </span>
                    <span class="kaf__tab-nombre" data-kaf-tab-nombre>{{ $nombre ?: 'Nombre del área' }}</span>
                </div>
                <p class="kaf__preview-desc" data-kaf-tab-desc>{{ old('descripcion', $area->descripcion ?? '') ?: 'Aquí aparecerá la descripción.' }}</p>
            </div>
        </aside>
    </div>

    <div class="kaf__acciones">
        <button type="submit" class="btn btn-primary">
            <i class="fa fa-save"></i> {{ $metodo === 'PUT' ? 'Guardar cambios' : 'Crear área' }}
        </button>
        <a href="{{ route('adminKawsay') }}{{ $area ? '#area-' . $area->id : '' }}" class="btn btn-outline-secondary">Cancelar</a>
    </div>
</form>

<script>
    /* Vista previa en vivo + manejo de la imagen (elegir, quitar, deshacer) */
    (function () {
        var form = document.querySelector('[data-kaf]');
        if (!form) return;
        var MAX = 2 * 1024 * 1024;
        var q = function (s) { return form.querySelector(s); };
        var nombre = q('[data-kaf-nombre]'), color = q('[data-kaf-color]'), hex = q('[data-kaf-color-hex]');
        var desc = q('[data-kaf-desc]'), descN = q('[data-kaf-desc-n]');
        var caja = q('[data-kaf-img]'), file = q('[data-kaf-img-file]'), remove = q('[data-kaf-img-remove]');
        var prev = q('[data-kaf-img-preview]'), tabImg = q('[data-kaf-tab-img]');
        var estado = q('[data-kaf-img-estado]'), error = q('[data-kaf-img-error]'), txtSubir = q('[data-kaf-img-subir]');
        var bQuitar = q('[data-kaf-img-quitar]'), bDeshacer = q('[data-kaf-img-deshacer]');
        var original = caja.getAttribute('data-original') || '';
        var urlTemporal = null;

        function mostrar(src, texto) {
            prev.src = src || ''; tabImg.src = src || '';
            caja.classList.toggle('tiene-imagen', !!src);
            form.querySelector('.kaf__tab-circulo').classList.toggle('tiene-imagen', !!src);
            estado.textContent = texto;
        }

        nombre.addEventListener('input', function () { q('[data-kaf-tab-nombre]').textContent = nombre.value.trim() || 'Nombre del área'; });
        color.addEventListener('input', function () { form.style.setProperty('--area-color', color.value); hex.textContent = color.value; });
        desc.addEventListener('input', function () { descN.textContent = desc.value.length; q('[data-kaf-tab-desc]').textContent = desc.value.trim() || 'Aquí aparecerá la descripción.'; });

        file.addEventListener('change', function () {
            error.hidden = true;
            var f = file.files[0];
            if (!f) return;
            if (f.size > MAX) {
                error.textContent = 'Esta imagen pesa ' + (f.size / 1048576).toFixed(1) + ' MB y el máximo es 2 MB. Usa una más liviana (puedes comprimirla en tinypng.com).';
                error.hidden = false;
                file.value = '';
                return;
            }
            if (urlTemporal) URL.revokeObjectURL(urlTemporal);
            urlTemporal = URL.createObjectURL(f);
            remove.value = 0;
            mostrar(urlTemporal, 'Nueva imagen: ' + f.name + ' (se guarda al pulsar "Guardar").');
            txtSubir.textContent = 'Elegir otra';
            bQuitar.hidden = false; bDeshacer.hidden = !original;
        });

        bQuitar.addEventListener('click', function () {
            file.value = '';
            remove.value = original ? 1 : 0;
            mostrar('', 'Sin imagen: se mostrará el ícono del área.');
            txtSubir.textContent = 'Subir imagen';
            bQuitar.hidden = true; bDeshacer.hidden = !original;
        });

        bDeshacer.addEventListener('click', function () {
            file.value = '';
            remove.value = 0;
            mostrar(original, 'Imagen actual');
            txtSubir.textContent = 'Cambiar imagen';
            bQuitar.hidden = false; bDeshacer.hidden = true;
        });
    })();
</script>
