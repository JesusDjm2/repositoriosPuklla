{{-- Casillas de materias (varias) con su color. $materias: colección · $marcadas: ids · $idBase: prefijo único de ids --}}
<div class="kw-check-chips">
    @foreach ($materias as $m)
        <label class="kw-check-chip kw-check-chip--materia" style="--materia: {{ $m->color }}" title="{{ $m->nombre }}">
            <input type="checkbox" id="{{ $idBase }}-{{ $m->id }}" name="materias[]" value="{{ $m->id }}" @checked(in_array($m->id, $marcadas))>
            <span><i class="kw-materia-dot" aria-hidden="true"></i> {{ $m->etiqueta }}</span>
        </label>
    @endforeach
</div>
