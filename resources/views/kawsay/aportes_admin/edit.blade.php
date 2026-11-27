@extends('layouts.app')
@section('titulo', '- Editar aporte Kawsay')

@section('contenido')
    @php
        use App\Models\KawsayAporte;
        use App\Models\KawsayAporteArchivo;
        $tipos = ['imagen' => ['fa-picture-o', 'Foto'], 'pdf' => ['fa-file-pdf-o', 'PDF'], 'doc' => ['fa-file-word-o', 'Word'], 'audio' => ['fa-headphones', 'Audio'], 'video' => ['fa-film', 'Video']];
        $formatos = collect(KawsayAporte::TIPOS)->mapWithKeys(fn ($t) => [$t => \App\Services\KawsayTaxonomia::tipoContenido($t)['label'] ?? ucfirst($t)]);
        $aceptados = collect(KawsayAporteArchivo::MIMES)->flatten()->map(fn ($e) => '.' . $e)->implode(',');
    @endphp

    <x-hero-banner :titulo="$aporte->titulo ?: 'Aporte de ' . $aporte->nombre" :subtitulo="'Enviado ' . $aporte->created_at->copy()->locale('es')->diffForHumans() . ($aporte->tema ? ' en «' . $aporte->tema->titulo . '» · ' . ($formatos[$aporte->tipo_contenido] ?? 'sin formato') : '')"
        icono="fa-users" color="kawsay">
        <x-slot:actions>
            <a href="{{ route('kawsayaportes.index') }}" class="btn btn-sm btn-light"><i class="fa fa-arrow-left"></i> Volver a aportes</a>
            @if ($aporte->tema && $aporte->tipo_contenido && $aporte->is_approved)
                <a href="{{ route('kawsay.contenido', [$aporte->tema->area->slug ?? '-', $aporte->tema->slug, $aporte->tipo_contenido]) }}#aportes" target="_blank" rel="noopener" class="btn btn-sm btn-light"><i class="fa fa-external-link"></i> Ver en el sitio</a>
            @endif
        </x-slot:actions>
    </x-hero-banner>

    <div class="bv-form-card">
        <form action="{{ route('kawsayaportes.update', $aporte) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')

            <div class="bv-form-section-title">Dónde se muestra</div>
            <div class="form-row">
                <div class="col-md-5 form-group">
                    <label class="bv-form-label" for="kawsay_tema_id">Tema</label>
                    <select name="kawsay_tema_id" id="kawsay_tema_id" class="form-control form-control-sm">
                        <option value="">— Sin tema (no se muestra) —</option>
                        @foreach ($temasPorArea as $area)
                            @if ($area->temas->isNotEmpty())
                                <optgroup label="{{ $area->nombre }}">
                                    @foreach ($area->temas as $t)
                                        <option value="{{ $t->id }}" @selected((int) old('kawsay_tema_id', $aporte->kawsay_tema_id) === $t->id)>{{ $t->titulo }}</option>
                                    @endforeach
                                </optgroup>
                            @endif
                        @endforeach
                    </select>
                    <small class="form-text text-muted">Si el visitante lo envió al tema equivocado, cámbialo aquí.</small>
                </div>
                <div class="col-md-3 form-group">
                    <label class="bv-form-label" for="tipo_contenido">Formato</label>
                    <select name="tipo_contenido" id="tipo_contenido" class="form-control form-control-sm">
                        @foreach ($formatos as $t => $label)
                            <option value="{{ $t }}" @selected(old('tipo_contenido', $aporte->tipo_contenido) === $t)>{{ $label }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-4 form-group">
                    <span class="bv-form-label d-block">Estado</span>
                    <input type="hidden" name="is_approved" value="0">
                    <label class="kw-check-chip mb-0">
                        <input type="checkbox" name="is_approved" value="1" @checked(old('is_approved', $aporte->is_approved))>
                        <span><i class="fa fa-check"></i> Publicado en el sitio</span>
                    </label>
                </div>
            </div>

            <div class="bv-form-section-title">Quién lo envió</div>
            <div class="form-row">
                <div class="col-md-4 form-group">
                    <label class="bv-form-label" for="rol_nombre">Rol</label>
                    <select name="rol_nombre" id="rol_nombre" class="form-control form-control-sm" required>
                        @foreach (KawsayAporte::ROLES as $rol)
                            <option value="{{ $rol }}" @selected(old('rol_nombre', $aporte->rol_nombre) === $rol)>{{ KawsayAporte::etiquetaRol($rol) }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-8 form-group">
                    <label class="bv-form-label" for="nombre">Nombre</label>
                    <input type="text" name="nombre" id="nombre" class="form-control form-control-sm" maxlength="255" required value="{{ old('nombre', $aporte->nombre) }}">
                    @error('nombre')<div class="text-danger small">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6 form-group">
                    <label class="bv-form-label" for="institucion">Institución</label>
                    <input type="text" name="institucion" id="institucion" class="form-control form-control-sm" maxlength="255" value="{{ old('institucion', $aporte->institucion) }}">
                </div>
                <div class="col-md-6 form-group">
                    <label class="bv-form-label" for="ubicacion">Lugar</label>
                    <input type="text" name="ubicacion" id="ubicacion" class="form-control form-control-sm" maxlength="255" value="{{ old('ubicacion', $aporte->ubicacion) }}">
                </div>
            </div>

            <div class="bv-form-section-title">El aporte</div>
            <div class="form-group">
                <label class="bv-form-label" for="titulo">Título</label>
                <input type="text" name="titulo" id="titulo" class="form-control form-control-sm" maxlength="255" value="{{ old('titulo', $aporte->titulo) }}">
            </div>
            <div class="form-group">
                <label class="bv-form-label" for="detalle">Detalle</label>
                <textarea name="detalle" id="detalle" rows="5" class="form-control form-control-sm" maxlength="5000">{{ old('detalle', $aporte->detalle) }}</textarea>
            </div>

            <div class="bv-form-section-title">Archivos ({{ $aporte->archivos->count() }})</div>
            @if ($aporte->archivos->isNotEmpty())
                <div class="adm-rows mb-3">
                    @foreach ($aporte->archivos as $archivo)
                        @php [$icono, $etiqueta] = $tipos[$archivo->tipo] ?? ['fa-file-o', ucfirst($archivo->tipo)]; @endphp
                        <div class="adm-row">
                            <div class="adm-row__media adm-row__icon adm-tone--accent" aria-hidden="true"><i class="fa {{ $icono }}"></i></div>
                            <div class="adm-row__main">
                                <h3 class="adm-row__title">{{ $archivo->nombre_original ?: $etiqueta }}</h3>
                                <div class="adm-row__sub">
                                    <span>{{ $etiqueta }}</span>
                                    @if ($archivo->peso_mb)<span>{{ $archivo->peso_mb }} MB</span>@endif
                                    <span>{{ (int) $archivo->descargas }} descargas</span>
                                </div>
                            </div>
                            <div class="adm-row__stats">
                                @if ($archivo->pendiente)
                                    <span class="adm-chip"><i class="fa fa-spinner"></i> Subiéndose a Drive</span>
                                @elseif ($archivo->fallo_en)
                                    <span class="adm-chip adm-tone--danger"><i class="fa fa-exclamation-triangle"></i> No se pudo subir</span>
                                @else
                                    <span class="adm-chip adm-chip--accent"><i class="fa fa-check"></i> En Drive</span>
                                @endif
                            </div>
                            <div class="adm-row__actions">
                                @if ($archivo->drive_id)
                                    <a href="{{ $archivo->getUrl() }}" target="_blank" rel="noopener" class="adm-iconbtn" title="Abrir en Drive" aria-label="Abrir en Drive"><i class="fa fa-external-link"></i></a>
                                @endif
                                <button type="submit" form="borrar-archivo-{{ $archivo->id }}" class="adm-iconbtn adm-iconbtn--danger" title="Quitar archivo" aria-label="Quitar {{ $archivo->nombre_original }}"><i class="fa fa-trash"></i></button>
                            </div>
                        </div>
                    @endforeach
                </div>
            @endif
            <div class="form-group">
                <label class="bv-form-label" for="archivos">Agregar archivos</label>
                <input type="file" name="archivos[]" id="archivos" multiple accept="{{ $aceptados }}" class="form-control-file">
                <small class="form-text text-muted">Se suben a la carpeta de Kawsay en Google Drive. Fotos 10 MB · PDF y Word 100 MB · Audio 150 MB · Video 300 MB.</small>
                @error('archivos.*')<div class="text-danger small">{{ $message }}</div>@enderror
            </div>

            <div class="bv-form-actions">
                <button type="submit" class="btn btn-sm btn-primary"><i class="fa fa-save"></i> Guardar cambios</button>
                <a href="{{ route('kawsayaportes.index') }}" class="btn btn-sm btn-outline-secondary">Volver</a>
                <button type="submit" form="borrar-aporte" class="btn btn-sm btn-outline-danger ml-auto"><i class="fa fa-trash"></i> Eliminar aporte</button>
            </div>
        </form>

        {{-- Formularios de borrado fuera del formulario principal (no se pueden anidar) --}}
        @foreach ($aporte->archivos as $archivo)
            <form id="borrar-archivo-{{ $archivo->id }}" action="{{ route('kawsayaportes.archivo.destroy', $archivo) }}" method="POST" class="d-none"
                data-confirm-delete="¿Quitar &quot;{{ $archivo->nombre_original }}&quot;?" data-confirm-delete-text="Se borrará también de Google Drive.">
                @csrf
                @method('DELETE')
            </form>
        @endforeach
        <form id="borrar-aporte" action="{{ route('kawsayaportes.destroy', $aporte) }}" method="POST" class="d-none"
            data-confirm-delete="¿Eliminar este aporte?" data-confirm-delete-text="Se borrarán también sus {{ $aporte->archivos->count() }} archivos de Google Drive. No se puede deshacer.">
            @csrf
            @method('DELETE')
        </form>
    </div>
@endsection
