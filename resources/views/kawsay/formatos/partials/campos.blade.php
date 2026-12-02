{{-- Campos del formato de material (crear y editar). $formato: KawsayFormato|null --}}
@php
    $imgActual = $formato?->imagenUrl();
@endphp

<div class="form-row">
    <div class="col-md-5 form-group">
        <label class="bv-form-label" for="nombre">Nombre completo</label>
        <input type="text" name="nombre" id="nombre" class="form-control form-control-sm" maxlength="80" required
            value="{{ old('nombre', $formato->nombre ?? '') }}" placeholder="Ej.: Galería fotográfica">
        @error('nombre')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-4 form-group">
        <label class="bv-form-label" for="nombre_corto">Nombre en la tarjeta</label>
        <input type="text" name="nombre_corto" id="nombre_corto" class="form-control form-control-sm" maxlength="40"
            value="{{ old('nombre_corto', $formato->nombre_corto ?? '') }}" placeholder="Ej.: Galería">
        <small class="form-text text-muted">Si lo dejas vacío se usa el nombre completo.</small>
        @error('nombre_corto')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-2 form-group">
        <label class="bv-form-label" for="orden">Orden</label>
        <input type="number" name="orden" id="orden" class="form-control form-control-sm" min="0" max="999"
            value="{{ old('orden', $formato->orden ?? 0) }}">
        @error('orden')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-1 form-group">
        <label class="bv-form-label" for="color">Color</label>
        <input type="color" name="color" id="color" class="form-control form-control-sm kw-color-input" required
            value="{{ old('color', $formato->color ?? '#6e7d1e') }}">
        @error('color')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
</div>

<div class="form-row">
    @if (! $formato)
        <div class="col-md-4 form-group">
            <label class="bv-form-label" for="slug">Identificador (slug)</label>
            <input type="text" name="slug" id="slug" class="form-control form-control-sm" maxlength="40"
                value="{{ old('slug') }}" placeholder="Ej.: infografia (opcional)">
            <small class="form-text text-muted">Si lo dejas vacío se genera del nombre.</small>
            @error('slug')<div class="text-danger small">{{ $message }}</div>@enderror
        </div>
    @endif

    <div class="{{ $formato ? 'col-md-4' : 'col-md-4' }} form-group">
        <label class="bv-form-label" for="icono_fa">Ícono alternativo (Font Awesome)</label>
        <input type="text" name="icono_fa" id="icono_fa" class="form-control form-control-sm" maxlength="60" required
            value="{{ old('icono_fa', $formato->icono_fa ?? 'fa-file') }}" placeholder="Ej.: fa-play-circle">
        <small class="form-text text-muted">Se usa si no hay imagen subida.</small>
        @error('icono_fa')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>

    <div class="{{ $formato ? 'col-md-8' : 'col-md-4' }} form-group">
        <label class="bv-form-label" for="imagen">Imagen del ícono (PNG, WebP, SVG o JPG)</label>
        <input type="file" name="imagen" id="imagen" class="form-control-file" accept=".png,.webp,.svg,.jpg,.jpeg">
        <small class="form-text text-muted">Recomendado: PNG cuadrado con fondo transparente (máx. 2 MB).</small>
        @error('imagen')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
</div>

@if ($imgActual)
    <div class="d-flex align-items-center p-2 mb-3 rounded" style="background: #f8fafc; border: 1px solid #e2e8f0;">
        <img src="{{ $imgActual }}" alt="{{ $formato->nombre_corto }}" style="width: 48px; height: 48px; object-fit: contain; margin-right: 12px;">
        <div>
            <div class="small font-weight-bold">Ícono actual</div>
            <div class="custom-control custom-checkbox mt-1">
                <input type="checkbox" class="custom-control-input" id="quitar_imagen" name="quitar_imagen" value="1">
                <label class="custom-control-label small text-muted" for="quitar_imagen">Quitar imagen y usar solo el ícono Font Awesome</label>
            </div>
        </div>
    </div>
@endif
