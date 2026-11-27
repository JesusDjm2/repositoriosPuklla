{{-- Campos de la categoría (crear y editar). $categoria: KawsayCategoria|null --}}
<div class="form-row">
    <div class="col-md-7 form-group">
        <label class="bv-form-label" for="nombre">Nombre</label>
        <input type="text" name="nombre" id="nombre" class="form-control form-control-sm" maxlength="255" required
            value="{{ old('nombre', $categoria->nombre ?? '') }}" placeholder="Ej.: Educación intercultural" data-slug-source>
        @error('nombre')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-5 form-group">
        <label class="bv-form-label" for="url">Dirección (se completa sola)</label>
        <input type="text" name="url" id="url" class="form-control form-control-sm" maxlength="255" required readonly
            value="{{ old('url', $categoria->url ?? '') }}" data-slug-target>
        <small class="form-text text-muted">Es la parte final del enlace de la categoría.</small>
        @error('url')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
</div>
