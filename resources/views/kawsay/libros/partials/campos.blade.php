{{--
    Campos del libro (crear y editar comparten este formulario).
    $libro: KawsayLibro|null · $categorias · $marcadas: ids de categorías marcadas · $temasPorArea
--}}
@php $marcadas = array_map('intval', (array) old('categorias', $marcadas ?? [])); @endphp

<h2 class="bv-form-section-title">Datos del libro</h2>
<div class="form-row">
    <div class="col-12 form-group">
        <label class="bv-form-label" for="nombre">Título del libro</label>
        <input type="text" name="nombre" id="nombre" class="form-control form-control-sm" maxlength="255" required
            value="{{ old('nombre', $libro->nombre ?? '') }}" placeholder="Ej.: Proyectos de aprendizaje intercultural">
        @error('nombre')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 form-group">
        <label class="bv-form-label" for="autor">Autor o institución</label>
        <input type="text" name="autor" id="autor" class="form-control form-control-sm" maxlength="255" required
            value="{{ old('autor', $libro->autor ?? '') }}" placeholder="Ej.: Asociación Pukllasunchis">
        @error('autor')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 form-group">
        <label class="bv-form-label" for="identificador">Enlace de Google Drive</label>
        <input type="text" name="identificador" id="identificador" class="form-control form-control-sm" required
            value="{{ old('identificador', $libro->identificador ?? '') }}" placeholder="Pega el enlace de compartir del PDF">
        <small class="form-text text-muted">Puedes pegar el enlace completo de Drive: se guarda solo el código del archivo.</small>
        @error('identificador')<div class="text-danger small">{{ $message }}</div>@enderror
    </div>
</div>

<h2 class="bv-form-section-title">Categorías</h2>
@if ($categorias->isEmpty())
    <p class="text-muted small">Todavía no hay categorías. <a href="{{ route('kawsaycategorias.create') }}">Crea una primero</a>.</p>
@else
    <div class="kw-check-chips" role="group" aria-label="Categorías del libro">
        @foreach ($categorias->sortBy('nombre', SORT_NATURAL | SORT_FLAG_CASE) as $categoria)
            <label class="kw-check-chip">
                <input type="checkbox" name="categorias[]" value="{{ $categoria->id }}" @checked(in_array($categoria->id, $marcadas, true))>
                <span><i class="fa fa-check" aria-hidden="true"></i> {{ $categoria->nombre }}</span>
            </label>
        @endforeach
    </div>
    <small class="form-text text-muted mb-3">Marca una o varias.</small>
    @error('categorias')<div class="text-danger small mb-3">{{ $message }}</div>@enderror
@endif

<h2 class="bv-form-section-title">Dónde se muestra</h2>
@include('kawsay.partials.selector-tema', ['temasPorArea' => $temasPorArea, 'seleccionado' => $libro->kawsay_tema_id ?? null])
