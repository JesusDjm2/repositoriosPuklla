{{-- Script de aportes (formulario, compartir, resaltar, modal de imagen). Un solo
     @once aquí: lo incluyen aporte-form y aportacion-assets y se carga una vez. --}}
@once
    <script src="{{ asset('js/aportes.js') }}?v={{ @filemtime(public_path('js/aportes.js')) }}" defer></script>
@endonce
