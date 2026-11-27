{{--
    Bloque "Comparte tu experiencia" de la portada de Sisipedia (welcome).
    Formulario: sisichakuna.partials.aporte-form (el mismo de la página de cada tema).
    Estilos: public/css/sisipedia.css (.sisi-home-ap*)
--}}
<section id="home-aporte-standalone" class="sisi-home-ap" aria-labelledby="sisi-home-ap-titulo">
    <header class="sisi-home-ap__head">
        <span class="sisi-eyebrow"><i class="fa fa-hands-helping" aria-hidden="true"></i>Comunidad Sisichakunaq</span>
        <h2 class="titulosDos sisi-home-ap__titulo" id="sisi-home-ap-titulo">Comparte tu experiencia</h2>
        <p class="sisi-home-ap__intro">
            ¿Tienes fotos, audios, videos o documentos de tu comunidad, tu escuela o tu trabajo con Pukllasunchis?
            Compártelos y ayúdanos a hacer crecer este archivo entre todos.
        </p>
    </header>

    @include('sisichakuna.partials.aporte-form', [
        'action' => route('sisipedia.aportaciones.general.store'),
        'prefijo' => 'home_ap',
    ])

    @include('partials.home-ultimos-aportes')
</section>
