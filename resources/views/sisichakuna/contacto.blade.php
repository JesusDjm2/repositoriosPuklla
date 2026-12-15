@extends('layouts.padre')
@section('titulo', '- Contáctanos')

{{--
    Contacto de Radio Pukllasunchis. Mobile first: cada medio es una tarjeta grande que
    se toca entera y abre la app correspondiente (WhatsApp con mensaje ya escrito,
    correo, mapa). Estilos: public/css/sisipedia.css (.sisi-contacto*)
--}}
@php
    $whatsapp = '51961185453';
    $mensaje = rawurlencode('Hola Radio Pukllasunchis, les escribo desde la web de Sisipedia.');
    $correo = 'radio@pukllavirtual.edu.pe';
    $direccion = 'Calle Siete Diablitos 222, San Blas, Cusco';
    $mapa = 'https://www.google.com/maps/search/?api=1&query=' . rawurlencode($direccion . ', Perú');
    $redes = [
        ['Facebook', 'fa-facebook-f', 'https://www.facebook.com/Sisichakunaq', 'facebook'],
        ['Instagram', 'fa-instagram', 'https://www.instagram.com/sisichakunaq/', 'instagram'],
        ['Spotify', 'fa-spotify', 'https://open.spotify.com/show/21uqGdVqtet2iYx3XkhAVh?si=28d6c5ac81f94329', 'spotify'],
        ['YouTube', 'fa-youtube', 'https://www.youtube.com/@RadioPukllasunchis', 'youtube'],
    ];
@endphp

@section('estilos')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js"></script>
@endsection

@section('contenido')
    @include('partials.lib-hero', [
        'heroBg' => asset('img/fondo/Fondo-sisipedia.webp'),
        'heroBgAlt' => 'Fondo Sisipedia',
        'heroEyebrow' => 'Radio Pukllasunchis',
        'heroTitle' => 'Contáctanos',
        'heroTitleSmall' => true,
        'heroCompact' => true,
    ])

    <section class="sisi-contacto" aria-labelledby="sisi-contacto-titulo">
        <div class="container">
            <header class="sisi-contacto__intro">
                <span class="sisi-eyebrow"><i class="fa fa-comments" aria-hidden="true"></i>Estamos para ayudarte</span>
                <h2 class="sisi-contacto__titulo" id="sisi-contacto-titulo">Hablemos</h2>
                <p class="sisi-contacto__lead">¿Quieres compartir una investigación, invitar a la Radio a tu escuela o tienes una consulta?
                    Escríbenos por el medio que prefieras.</p>
            </header>

            <div class="sisi-contacto__medios">
                <a href="https://wa.me/{{ $whatsapp }}?text={{ $mensaje }}" target="_blank" rel="noopener"
                    class="sisi-medio sisi-medio--whatsapp">
                    <span class="sisi-medio__icono" aria-hidden="true"><i class="fa-brands fa-whatsapp"></i></span>
                    <span class="sisi-medio__texto">
                        <span class="sisi-medio__titulo">WhatsApp</span>
                        <span class="sisi-medio__valor">+51 961 185 453</span>
                        <span class="sisi-medio__ayuda">La forma más rápida de escribirnos</span>
                    </span>
                    <span class="sisi-medio__cta">Escribir <i class="fa fa-arrow-right" aria-hidden="true"></i></span>
                </a>

                <a href="mailto:{{ $correo }}" class="sisi-medio sisi-medio--correo">
                    <span class="sisi-medio__icono" aria-hidden="true"><i class="fa fa-envelope"></i></span>
                    <span class="sisi-medio__texto">
                        <span class="sisi-medio__titulo">Correo</span>
                        <span class="sisi-medio__valor">{{ $correo }}</span>
                        <span class="sisi-medio__ayuda">Para enviar documentos o propuestas</span>
                    </span>
                    <span class="sisi-medio__cta">Enviar <i class="fa fa-arrow-right" aria-hidden="true"></i></span>
                </a>

                <a href="{{ $mapa }}" target="_blank" rel="noopener" class="sisi-medio sisi-medio--visita">
                    <span class="sisi-medio__icono" aria-hidden="true"><i class="fa fa-map-marker-alt"></i></span>
                    <span class="sisi-medio__texto">
                        <span class="sisi-medio__titulo">Visítanos</span>
                        <span class="sisi-medio__valor">{{ $direccion }}</span>
                        <span class="sisi-medio__ayuda">Asociación Pukllasunchis</span>
                    </span>
                    <span class="sisi-medio__cta">Cómo llegar <i class="fa fa-arrow-right" aria-hidden="true"></i></span>
                </a>
            </div>

            <div class="sisi-contacto__redes">
                <h3 class="sisi-contacto__redes-titulo">Escucha y sigue a la Radio</h3>
                <ul class="sisi-redes">
                    @foreach ($redes as [$nombre, $icono, $url, $clave])
                        <li>
                            <a href="{{ $url }}" target="_blank" rel="noopener" class="sisi-red sisi-red--{{ $clave }}">
                                <i class="fa-brands {{ $icono }}" aria-hidden="true"></i>{{ $nombre }}
                            </a>
                        </li>
                    @endforeach
                </ul>
            </div>
        </div>
    </section>
@endsection
