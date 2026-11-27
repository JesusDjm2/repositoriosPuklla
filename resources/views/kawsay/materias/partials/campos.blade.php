{{-- Campos de la materia (crear y editar). $materia: KawsayMateria|null --}}
<div class="form-row">
    <div class="col-md-6 form-group">
        <label class="bv-form-label" for="nombre">Nombre</label>
        <input type="text" name="nombre" id="nombre" class="form-control form-control-sm" maxlength="80" required
            value="{{ old('nombre', $materia->nombre ?? '') }}" placeholder="Ej.: Ciencia, Tecnología y Ambiente">
        @error('nombre')<div class="text-danger small">{{ $message }}</div>@enderror
        @error('slug')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-4 form-group">
        <label class="bv-form-label" for="etiqueta">Nombre corto</label>
        <input type="text" name="etiqueta" id="etiqueta" class="form-control form-control-sm" maxlength="30"
            value="{{ old('etiqueta', $materia->etiqueta ?? '') }}" placeholder="Ej.: CTA">
        <small class="form-text text-muted">Es el que se ve en los botones de filtro. Si lo dejas vacío se usa el nombre.</small>
        @error('etiqueta')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-2 form-group">
        <label class="bv-form-label" for="color">Color</label>
        <input type="color" name="color" id="color" class="form-control form-control-sm kw-color-input" required
            value="{{ old('color', $materia->color ?? '#2563eb') }}">
        @error('color')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
</div>
<p class="small text-muted mb-0">
    <i class="fa fa-info-circle"></i> El color identifica la materia en la página de Fichas: es el punto que aparece junto a cada ficha y el color de su botón de filtro.
</p>
