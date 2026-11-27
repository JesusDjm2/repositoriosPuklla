<?php

namespace Database\Seeders;

use App\Models\KawsayArchivo;
use App\Models\KawsayArea;
use App\Models\KawsayCategoria;
use App\Models\KawsayLibro;
use App\Models\KawsayTema;
use App\Models\KawsayTemaComentario;
use App\Models\KawsayVideo;
use App\Models\KawsayVideoCategoria;
use App\Services\GoogleDriveService;
use App\Services\KawsayTaxonomia;
use Illuminate\Database\Seeder;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;

/**
 * Contenido de PRUEBA para Kawsay con archivos reales (PDF, PPT, fotos, mapas y
 * videos) tomados de una carpeta local y subidos a la carpeta de Kawsay en
 * Drive, igual que lo haría el panel. Cada archivo se usa una sola vez.
 *
 *   php artisan db:seed --class=KawsayDemoSeeder
 *   php artisan tinker --execute="Database\Seeders\KawsayDemoSeeder::limpiar()"       (solo BD, deja Drive)
 *   php artisan tinker --execute="Database\Seeders\KawsayDemoSeeder::limpiar(true)"   (BD + Drive)
 *
 * Los IDs de Drive se guardan en storage/app/kawsay-demo-drive.json, así que
 * volver a correr el seeder no vuelve a subir nada. La carpeta de origen se
 * puede cambiar con KAWSAY_DEMO_DIR en el .env.
 */
class KawsayDemoSeeder extends Seeder
{
    private const ORIGEN = 'D:/Mis Documentos/Documentos/Pukllasunchis';

    private const CACHE = 'kawsay-demo-drive.json';

    private const IMAGENES_TEMAS = 'img/kawsay/temas/demo';

    /** tipo_contenido => [ruta relativa a ORIGEN => título] */
    private const ARCHIVOS = [
        'ficha' => [
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Ficha1-ColegioPukllasunchis.pdf' => 'Ficha 1: Colegio Pukllasunchis',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Ficha2-ColegioKurmiWasi.pdf' => 'Ficha 2: Colegio Kurmi Wasi',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Ficha3-EscuelaApuTuspin.pdf' => 'Ficha 3: Escuela Apu Tuspin',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Ficha4-EscuelaDemocraticaHuamachuco.pdf' => 'Ficha 4: Escuela Democrática de Huamachuco',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Ficha5-EscuelaPublicaAmaraBerri.pdf' => 'Ficha 5: Escuela Pública Amara Berri',
            'Archivos Drive/Curso 5 - Planificacion/Semana 1/GUIA 1.pdf' => 'Guía de trabajo 1: Planificación curricular',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/1ra Sem plantilla Investigacion-I.pdf' => 'Plantilla de investigación – Semana 1 (Primaria)',
            'Archivos Drive/Curso 6 - Inicial Investigacion e Innovación Educativa/1ra Sem plantilla INVESTIGACIÓN-INI.pdf' => 'Plantilla de investigación – Semana 1 (Inicial)',
            'Archivos Drive/Curso 6 - Inicial Investigacion e Innovación Educativa/2nda Sem plantilla INVESTIGACIÓN-INI.pdf' => 'Plantilla de investigación – Semana 2 (Inicial)',
            'Archivos Drive/Curso 2 - Infancia y Familia/1da Sem Plantilla Infancia Concep de infancia.pdf' => 'Plantilla: concepciones de infancia',
            'Silabos/silabo/Guia de investigacion 1.pdf' => 'Guía de investigación 1',
            'Silabos/silabo/Guia-de-Investigacion.pdf' => 'Guía de investigación',
            'Silabos/silabo/Guia-de-redaccion.pdf' => 'Guía de redacción académica',
            'PDF/Guia de investigacion 2.pdf' => 'Guía de investigación 2',
            'PDF/Guia de redaccion 1.pdf' => 'Guía de redacción 1',
            'PDF/Guia-de-Redaccion 2.pdf' => 'Guía de redacción 2',
            'Redes/Ficha de Consulta - Biblioteca.pdf' => 'Ficha de consulta en biblioteca',
            'Feria de Investigaci+on/Fredy/1. Propuesta.docx' => 'Ficha de propuesta de proyecto (editable)',
        ],
        'teoria' => [
            'Archivos Drive/Curso 4 - Inicial Atencion a la diversidad/Inteligencias Múltiples.pdf' => 'Inteligencias múltiples',
            'Archivos Drive/Curso 5 - Planificacion/Semana 1/COMPONENTES CURRICULARES.pdf' => 'Componentes curriculares',
            'Archivos Drive/Curso 5 - Planificacion/Semana 1/Concepciones de Curriculo Nacional PPT.pdf' => 'Concepciones del Currículo Nacional',
            'Archivos Drive/Curso 5 - Planificacion/Semana 2/Enfoques transversales.pdf' => 'Enfoques transversales',
            'Archivos Drive/Curso 5 - Planificacion/Semana 2/EVALUACIÓN FORMTIVA.PDF' => 'Evaluación formativa',
            'Archivos Drive/Curso 5 - Planificacion/Semana 2/Perfil del estudiante.pdf' => 'Perfil de egreso del estudiante',
            'Archivos Drive/Curso 2 - Infancia y Familia/Materiales/Semana 1/Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf' => 'El descubrimiento de la infancia (Ariès)',
            'Archivos Drive/Curso 2 - Infancia y Familia/Material de Clase INFANCIA Links to an external site. - Huchuy-Runa.pdf' => 'Huchuy Runa: la infancia andina',
            'PPD/Files PPD/Lectura Taller Agricultura cosmovisión completo.pdf' => 'Agricultura y cosmovisión andina',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Texto Taller 2 !Sin Barreras!.pdf' => '¡Sin barreras! Atención a la diversidad',
            'Redes/Artículos/Puntualidad en Perú.pdf' => 'La puntualidad en el Perú',
        ],
        'bibliografia' => [
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf' => 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf' => 'Proyectos de aprendizaje intercultural',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/AmaraBerri.BONA.C.2016.pdf' => 'Amara Berri: un sistema educativo',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/AmaraBerri.Resumen-Ashoka.pdf' => 'Amara Berri – resumen Ashoka',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf' => 'Raigambre: educación democrática',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/EDHU.Visita-por-El-Caracol-inquieto.2016.pdf' => 'Visita por El Caracol Inquieto',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/KurmiWasi.Rondas-Asambleas-Idiomas-Padrinazgo.pdf' => 'Kurmi Wasi: rondas, asambleas, idiomas y padrinazgo',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf' => 'Escuela Apu Tuspin – reportaje El Comercio',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/PÁGINAS DE CONSULTA ACADÉMICA (1).pdf' => 'Páginas de consulta académica',
            'Archivos Drive/Curso 7 Bases para una didactica lúdica e intercultural/Sílabo Curso Didáctica.pdf' => 'Sílabo: Bases para una didáctica lúdica e intercultural',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Silabo Curso Investigación I - PRIMARIA.pdf' => 'Sílabo: Investigación I – Primaria',
            'Archivos Drive/Curso 6 - Inicial Investigacion e Innovación Educativa/Silabo Curso Investigación I - INICIAL.pdf' => 'Sílabo: Investigación I – Inicial',
            'Archivos Drive/Curso 5 - Planificacion/Semana 1/Silabo Planificación Curricular y Evaluación formtiva.pdf' => 'Sílabo: Planificación curricular y evaluación formativa',
            'Silabos/silabo/2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf' => 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)',
            'Silabos/2025-I/silabo_practica-e-investigacion-VII primaria.pdf' => 'Sílabo: Práctica e investigación VII',
            'Silabos/2025-I/silabo_practica-e-investigacion-IX primaria.pdf' => 'Sílabo: Práctica e investigación IX',
        ],
        'presentacion' => [
            'PPts de ejemplo/Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx' => 'Proyecto escolar',
            'PPts de ejemplo/Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx' => 'Líneas de tiempo e infografías',
            'PPts de ejemplo/Presentación Porfolio arquitecto elegante minimal azul beige.pptx' => 'Portafolio de trabajos',
            'PPts de ejemplo/Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx' => 'Proyecto productivo comunal',
            'PPts de ejemplo/Propuesta de Proyecto Scribble Azul.pptx' => 'Propuesta de proyecto de aula',
        ],
        'experiencia' => [
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf' => 'Proyecto: la esquila de ovejas',
            'Feria de Investigaci+on/Feria/1.png' => 'Feria de Investigación Yachay Kawsaypaq Raymi',
            'Feria de Investigaci+on/Feria/2.png' => 'Feria de Investigación – proyecto 2',
            'Feria de Investigaci+on/Feria/3.png' => 'Feria de Investigación – proyecto 3',
            'Feria de Investigaci+on/Feria/4.png' => 'Feria de Investigación – proyecto 4',
            'Feria de Investigaci+on/Feria/5.png' => 'Feria de Investigación – proyecto 5',
            'Feria de Investigaci+on/Feria/6.png' => 'Feria de Investigación – proyecto 6',
            'Feria de Investigaci+on/Feria/feria 2/1.png' => 'Segunda feria – presentación',
            'Feria de Investigaci+on/Feria/feria 2/2.png' => 'Segunda feria – experiencia 2',
            'Feria de Investigaci+on/Feria/feria 2/3.png' => 'Segunda feria – experiencia 3',
            'Feria de Investigaci+on/Feria/feria 2/4.png' => 'Segunda feria – experiencia 4',
            'Redes/Visitas/Colombia/Entrevistas/chicas-01.jpg' => 'Visita de estudiantes de Colombia',
            'Redes/Visitas/Colombia/Entrevistas/min-chico.png' => 'Entrevista: intercambio con Colombia',
        ],
        'galeria' => [
            'Redes/Visitas/Colombia/Fotos/visita01.jpg' => 'Visita intercultural 1',
            'Redes/Visitas/Colombia/Fotos/visita03.jpg' => 'Visita intercultural 2',
            'Redes/Visitas/Colombia/Fotos/visita04.jpg' => 'Visita intercultural 3',
            'Redes/Visitas/Colombia/Fotos/visita05.jpg' => 'Visita intercultural 4',
            'Redes/Visitas/Colombia/Fotos/visita06.jpg' => 'Visita intercultural 5',
            'Redes/Visitas/Colombia/Fotos/visita07.jpg' => 'Visita intercultural 6',
            'Redes/Visitas/Colombia/Fotos/visita09.jpg' => 'Visita intercultural 7',
            'Redes/Visitas/Colombia/Fotos/visita10.jpg' => 'Visita intercultural 8',
            'Redes/Visitas/Colombia/Fotos/visita11.jpg' => 'Visita intercultural 9',
            'Redes/Visitas/Colombia/Fotos/visita12.jpg' => 'Visita intercultural 10',
            'Redes/Visitas/Colombia/Fotos/Sin título-1.png' => 'Recorrido por la escuela 1',
            'Redes/Visitas/Colombia/Fotos/Sin título-2.png' => 'Recorrido por la escuela 2',
            'Redes/Visitas/Colombia/Fotos/Sin título-3.png' => 'Recorrido por la escuela 3',
            'Redes/Visitas/Colombia/Fotos/Sin título-4.png' => 'Recorrido por la escuela 4',
            'Redes/Visitas/Colombia/Fotos/Sin título-5.png' => 'Recorrido por la escuela 5',
            'Redes/Visitas/Colombia/Fotos/Sin título-6.png' => 'Recorrido por la escuela 6',
            'Redes/Visitas/Colombia/Fotos/Sin título-7.png' => 'Recorrido por la escuela 7',
            'Redes/Visitas/Colombia/Fotos/Sin título-8.png' => 'Recorrido por la escuela 8',
            'Redes/Visitas/Colombia/Fotos/Sin título-9.png' => 'Recorrido por la escuela 9',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-08 at 11.02.22 AM.jpeg' => 'Danza 2025 – ensayo',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg' => 'Danza 2025 – vestuario',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-09 at 10.17.15 AM.jpeg' => 'Danza 2025 – presentación',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg' => 'Danza 2025 – comparsa',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-09 at 2.32.14 PM.jpeg' => 'Danza 2025 – música',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-09 at 2.32.14 PM (1).jpeg' => 'Danza 2025 – público',
            'Imgs/Danza 2025/WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg' => 'Danza 2025 – inicio',
        ],
        'mapa' => [
            'Mapa Puklla1.png' => 'Mapa del local EESP Pukllasunchis',
            'Mapa-puklla-jornada.jpg' => 'Mapa de la jornada',
            'Imgs/Mapa-jornada-23-jun.jpg' => 'Mapa de la jornada del 23 de junio',
            'Archivos Drive/Curso 4 - Primaria Investigacion e Innovación Educativa/Escenarios-Primaria-mapa.pdf' => 'Mapa de escenarios de práctica – Primaria',
        ],
        'audio' => [
            'Carlos/Danza/Danza 20 de nov 2026.mp3' => 'Música para la danza del 20 de noviembre',
            'Carlos/Danza/Danza-v2.mp3' => 'Danza tradicional – versión 2',
            'Redes/Recursos/Tambores Intro.mp3' => 'Tambores: introducción rítmica',
            'Redes/Visitas/Colombia/Entrevistas/Tambor sonido.mp3' => 'Sonido del tambor',
            'Redes/Visitas/Colombia/Radio/PRINCESA COCORA  Limpio.mp3' => 'Relato: la princesa Cocora',
            'Redes/Visitas/Colombia/Radio/Grabacion de grupo Bogota colombia  Limpio.mp3' => 'Grabación del grupo de Bogotá',
            'Admisión 2026/Spot/Cacnion acompanamiento.mp3' => 'Canción de acompañamiento',
        ],
        'video' => [
            'Redes/Recursos/Intro-animacion.mp4' => 'Animación de introducción',
            'Fredy/CAMBIO CLIMÁTICO/ANIMACION .mp4' => 'Cambio climático explicado',
            'Fredy/CAMBIO CLIMÁTICO/videoplayback (10).mp4' => 'Cambio climático y comunidades',
            'Fredy/ESTACIÓN EXTRACTIVISMO/MINERIA LA PAMPA 1.mp4' => 'Minería en La Pampa – parte 1',
            'Fredy/ESTACIÓN EXTRACTIVISMO/MINERIA LA PAMPA 3.mp4' => 'Minería en La Pampa – parte 3',
            'Imgs/Danza 2025/WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4' => 'Danza 2025 en video',
            'Videos/Spot 2025 redes/Pukllasunchis ｜ EESP.mp4' => 'Spot EESP Pukllasunchis 2025',
        ],
    ];

    /** Temas nuevos por área (Gestión Sostenible ya tiene los suyos reales). */
    private const TEMAS = [
        'territorio-vivo' => [
            'Agua y puquios', 'Suelos vivos', 'Flora nativa', 'Fauna andina',
            'Apus y paisaje sagrado', 'Cuencas y microcuencas', 'Calendario agrícola',
        ],
        'expresion-biocultural' => [
            'Música y danzas tradicionales', 'Textilería andina', 'Gastronomía local',
            'Lengua quechua', 'Fiestas y rituales', 'Medicina tradicional',
            'Cuentos y mitos andinos', 'Cerámica y arte popular',
        ],
        'gestion-sostenible' => [
            'Crianza de animales menores', 'Semillas nativas',
        ],
        'resiliencia-socioecologica' => [
            'Cambio climático y comunidad', 'Gestión de riesgos', 'Ayni y trabajo comunal',
            'Seguridad alimentaria', 'Economía solidaria', 'Juventud y liderazgo',
        ],
    ];

    /** Relleno: cuántos archivos (mín, máx) debe tener cada tema por formato. Fichas con más peso. */
    private const POR_TEMA = [
        'ficha' => [5, 7], 'teoria' => [2, 3], 'video' => [2, 3], 'presentacion' => [1, 2], 'bibliografia' => [2, 3],
        'galeria' => [4, 6], 'audio' => [1, 3], 'experiencia' => [2, 3], 'mapa' => [1, 2],
    ];

    private const FICHAS = [
        'Ficha de observación' => 'Para registrar lo que se ve, se escucha y se siente durante la actividad.',
        'Ficha de salida de campo' => 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.',
        'Ficha de lectura' => 'Preguntas para comprender y conversar sobre el texto en clase.',
        'Ficha de entrevista a sabias y sabios' => 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.',
        'Ficha de actividad' => 'Actividad lista para imprimir y trabajar en grupo.',
        'Ficha de autoevaluación' => 'Para que cada estudiante reflexione sobre lo que aprendió.',
        'Ficha de registro comunal' => 'Tabla para anotar datos recogidos con las familias.',
        'Ficha para dibujar y colorear' => 'Para los más pequeños: expresar lo aprendido con dibujos.',
        'Ficha de investigación' => 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.',
        'Ficha de trabajo con familias' => 'Tarea para hacer en casa junto a la familia.',
    ];

    private const NIVELES = ['Inicial', 'Primaria 1.º y 2.º', 'Primaria 3.º y 4.º', 'Primaria 5.º y 6.º', 'Secundaria', 'Docentes', 'Familias'];

    private const NOMBRES = [
        'Rosa Quispe', 'Juan Mamani', 'Prof. Lucía Huamán', 'Carlos Ccori', 'Marisol Condori',
        'Edwin Puma', 'Sonia Apaza', 'Familia Choque', 'Docente de 4.º grado', 'Wilber Turpo',
        'Nélida Sutta', 'Ana Paucar', 'Grupo de 5.º B', 'Hugo Ttito',
    ];

    private const COMENTARIOS = [
        'Muy buen material, lo usamos en clase y los niños participaron un montón.',
        'Gracias por compartir, me sirvió para preparar mi sesión de la semana.',
        '¿Podrían subir más fichas para primaria? Están muy bonitas.',
        'Excelente iniciativa del colegio, felicitaciones al equipo.',
        'Lo trabajamos con las familias y fue una experiencia linda.',
        'Sería bueno tener este contenido también en quechua.',
        'Las fotos muestran muy bien el proceso, se entiende todo.',
        'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.',
        'Aplicamos la ficha en la salida de campo, funcionó perfecto.',
        'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?',
        'Sulpayki por compartir estos saberes.',
        'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.',
    ];

    /** Libros del catálogo: los PDF de bibliografía ya subidos, con su autor y categorías. */
    private const LIBROS = [
        'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf' => ['Asociación Pukllasunchis', ['Educación intercultural', 'Experiencias educativas']],
        'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf' => ['Costilla, K. – PRATEC', ['Educación intercultural', 'Cultura andina']],
        'AmaraBerri.BONA.C.2016.pdf' => ['Bona, C.', ['Experiencias educativas', 'Pedagogía']],
        'AmaraBerri.Resumen-Ashoka.pdf' => ['Ashoka', ['Experiencias educativas']],
        'EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf' => ['EDHU', ['Pedagogía']],
        'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf' => ['EDHU', ['Experiencias educativas']],
        'KurmiWasi.Rondas-Asambleas-Idiomas-Padrinazgo.pdf' => ['Colegio Kurmi Wasi', ['Educación intercultural', 'Experiencias educativas']],
        'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf' => ['Diario El Comercio', ['Cultura andina']],
        'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf' => ['EESP Pukllasunchis', ['Pedagogía']],
    ];

    private const CATEGORIAS_LIBROS = ['Educación intercultural', 'Experiencias educativas', 'Cultura andina', 'Pedagogía'];

    private const CATEGORIAS_VIDEOS = ['Ambiente y territorio', 'Cultura y arte', 'Institucional'];

    /** Videos del catálogo: archivo de video ya subido => categoría. */
    private const VIDEOS = [
        'ANIMACION .mp4' => 'Ambiente y territorio',
        'videoplayback (10).mp4' => 'Ambiente y territorio',
        'MINERIA LA PAMPA 1.mp4' => 'Ambiente y territorio',
        'MINERIA LA PAMPA 3.mp4' => 'Ambiente y territorio',
        'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4' => 'Cultura y arte',
        'Intro-animacion.mp4' => 'Institucional',
        'Pukllasunchis ｜ EESP.mp4' => 'Institucional',
    ];

    /** @var array<string, array{id:string, bytes:int}> ruta relativa => archivo en Drive */
    private array $drive = [];

    public function run(): void
    {
        self::limpiar();
        mt_srand(2026);

        $origen = rtrim(env('KAWSAY_DEMO_DIR', self::ORIGEN), '/\\');
        $this->drive = self::leerCache();

        $temas = $this->sembrarTemas($origen);

        // Cada tipo arranca en un tema distinto, para que no todos reciban el mismo tipo.
        $desfase = 0;
        foreach (self::ARCHIVOS as $tipo => $archivos) {
            $i = $desfase;
            foreach ($archivos as $ruta => $titulo) {
                $this->sembrarArchivo($origen, $ruta, $titulo, $tipo, $temas[$i++ % $temas->count()]);
            }
            $desfase += 4;
        }

        $this->rellenar($temas);
        $this->materiasYContadores();

        foreach ($temas as $tema) {
            $this->sembrarComentarios($tema);
        }

        $this->sembrarLibros();
        $this->sembrarVideos();
        $this->sembrarAportes();
    }

    /** Quién aporta (por rol): nombre, institución y lugar de ejemplo. */
    private const APORTANTES = [
        'Autoridades' => [
            ['Juez de paz de Ccorao', 'Juzgado de paz de Ccorao', 'San Sebastián, Cusco'],
            ['Teniente gobernador de Taray', 'Gobernación de Taray', 'Taray, Calca'],
            ['Presidenta de Umasbamba', 'Comunidad campesina de Umasbamba', 'Chinchero, Urubamba'],
            ['Regidora de educación', 'Municipalidad de San Jerónimo', 'San Jerónimo, Cusco'],
        ],
        'Comunidades' => [
            ['Comunidad de Tambomachay', 'Comunidad campesina de Tambomachay', 'Cusco'],
            ['Tejedoras de Chinchero', 'Asociación de tejedoras Away Riqchariy', 'Chinchero, Urubamba'],
            ['Ronda campesina de Pisac', null, 'Pisac, Calca'],
            ['Familias de Huayllabamba', 'Comité de padres de familia', 'Huayllabamba, Urubamba'],
        ],
        'Docente' => [
            ['Prof. Ana Huillca', 'I.E. 50001 de Ccorao', 'San Sebastián, Cusco'],
            ['Prof. Wilber Quispe', 'I.E. 50720 de Taray', 'Taray, Calca'],
            ['Prof. Rocío Mamani', 'I.E.I. 245 Sonqo Wasi', 'Wanchaq, Cusco'],
            ['Prof. Edgar Condori', 'I.E. Clorinda Matto de Turner', 'Cusco'],
        ],
        'Niñ@s y adolescentes' => [
            ['Grupo de 5.º B', 'I.E. 50001 de Ccorao', 'San Sebastián, Cusco'],
            ['Brigada ecológica de 3.º', 'I.E. 50720 de Taray', 'Taray, Calca'],
            ['Club de lectura Wawakuna', 'Colegio Pukllasunchis', 'Cusco'],
            ['Estudiantes de 1.º de secundaria', 'I.E. Inca Garcilaso', 'Cusco'],
        ],
    ];

    /** Qué se cuenta en cada formato: [título, detalle]. ":tema" se reemplaza por el tema. */
    private const APORTES_TEXTOS = [
        'ficha' => [
            ['Aplicamos la ficha en clase', 'Usamos la ficha con los estudiantes durante dos sesiones. Funcionó muy bien en grupos pequeños; agregamos dibujos para los más pequeños.'],
            ['Adaptamos la ficha al quechua', 'Tradujimos las preguntas al quechua para que las familias también puedan ayudar en casa. Compartimos la versión que usamos.'],
            ['La ficha en la salida de campo', 'Llevamos la ficha impresa a la salida y cada grupo anotó lo que encontró sobre :tema. Después lo conversamos en asamblea.'],
        ],
        'teoria' => [
            ['Una lectura que nos ayudó', 'Este texto nos sirvió para entender mejor :tema antes de trabajarlo con los niños. Lo leímos en el círculo de docentes.'],
            ['Lo que dicen los abuelos', 'Grabamos lo que cuentan los abuelos sobre :tema; complementa muy bien la teoría que está aquí.'],
        ],
        'presentacion' => [
            ['Nuestras diapositivas sobre :tema', 'Preparamos estas diapositivas para la reunión con padres de familia. Pueden usarlas y cambiarlas.'],
            ['Presentación de la feria escolar', 'Con esta presentación los estudiantes explicaron :tema en la feria de ciencias de la comunidad.'],
        ],
        'bibliografia' => [
            ['Libro recomendado', 'Recomendamos este libro para profundizar en :tema; tiene ejemplos de comunidades andinas.'],
            ['Documento de la comunidad', 'La comunidad tiene este documento sobre su historia y costumbres relacionadas con :tema.'],
        ],
        'experiencia' => [
            ['Así lo vivimos en la comunidad', 'Organizamos una jornada con las familias para trabajar :tema. Participaron niños, abuelos y autoridades.'],
            ['Faena con los estudiantes', 'Los estudiantes participaron en la faena comunal y luego escribieron y dibujaron lo que aprendieron sobre :tema.'],
            ['Visita de los sabios a la escuela', 'Dos sabias de la comunidad visitaron el aula y nos enseñaron sobre :tema con historias y canciones.'],
        ],
    ];

    /** Qué tipos de archivo suele traer un aporte según el formato. */
    private const APORTES_ARCHIVOS = [
        'ficha' => ['pdf', 'imagen'],
        'teoria' => ['pdf', 'audio'],
        'presentacion' => ['pdf', 'imagen'],
        'bibliografia' => ['pdf'],
        'experiencia' => ['imagen', 'imagen', 'video', 'audio'],
    ];

    /**
     * Aportes de la comunidad de ejemplo: de 1 a 3 por tema en cada formato que los
     * admite, con los 4 roles. Cerca de la mitad trae archivos, que reutilizan los ya
     * subidos a Drive (no se sube nada nuevo). Algunos quedan ocultos para ver ese
     * estado en el panel. Se puede correr solo: (new KawsayDemoSeeder)->sembrarAportes()
     */
    public function sembrarAportes(): void
    {
        if (! \App\Models\KawsayAporte::disponible() || ! \App\Services\Contador::columnaExiste('kawsay_aportes', 'tipo_contenido')) {
            return;
        }
        if (! $this->drive) {
            $this->drive = self::leerCache();
        }
        self::limpiarAportes();
        mt_srand(1117);

        // Archivos ya subidos, agrupados por tipo de archivo de aporte
        $pool = ['imagen' => [], 'pdf' => [], 'audio' => [], 'video' => []];
        foreach (self::ARCHIVOS as $tipoContenido => $archivos) {
            foreach (array_keys($archivos) as $ruta) {
                if (! isset($this->drive[$ruta])) {
                    continue;
                }
                $tipo = \App\Models\KawsayAporteArchivo::tipoPorExtension(pathinfo($ruta, PATHINFO_EXTENSION));
                if (isset($pool[$tipo])) {
                    $pool[$tipo][] = $ruta;
                }
            }
        }

        $roles = array_keys(self::APORTANTES);
        $temas = KawsayTema::all();
        foreach ($temas as $tema) {
            foreach (\App\Models\KawsayAporte::TIPOS as $tipo) {
                $textos = self::APORTES_TEXTOS[$tipo];
                shuffle($textos);
                $cantidad = mt_rand(1, min(3, count($textos))); // sin repetir el mismo texto en un formato

                for ($k = 0; $k < $cantidad; $k++) {
                    $rol = $roles[mt_rand(0, count($roles) - 1)];
                    [$nombre, $institucion, $lugar] = self::APORTANTES[$rol][mt_rand(0, 3)];
                    [$titulo, $detalle] = $textos[$k % count($textos)];

                    $aporte = new \App\Models\KawsayAporte([
                        'kawsay_tema_id' => $tema->id,
                        'tipo_contenido' => $tipo,
                        'rol_nombre' => $rol,
                        'nombre' => $nombre,
                        'titulo' => str_replace(':tema', $tema->titulo, $titulo),
                        'institucion' => $institucion,
                        'ubicacion' => $lugar,
                        'detalle' => str_replace(':tema', mb_strtolower($tema->titulo), $detalle),
                        'is_approved' => mt_rand(1, 12) !== 1,
                    ]);
                    $aporte->created_at = $aporte->updated_at = now()->subDays(mt_rand(0, 90))->subMinutes(mt_rand(0, 1440));
                    $aporte->save();

                    if (mt_rand(0, 1)) {
                        $tiposArchivo = self::APORTES_ARCHIVOS[$tipo];
                        $usados = [];
                        for ($f = 0, $n = mt_rand(1, 3); $f < $n; $f++) {
                            $tipoArchivo = $tiposArchivo[mt_rand(0, count($tiposArchivo) - 1)];
                            if (empty($pool[$tipoArchivo])) {
                                continue;
                            }
                            $ruta = $pool[$tipoArchivo][mt_rand(0, count($pool[$tipoArchivo]) - 1)];
                            if (isset($usados[$ruta])) {
                                continue; // el mismo archivo no se repite en un aporte
                            }
                            $usados[$ruta] = true;
                            $archivo = new \App\Models\KawsayAporteArchivo([
                                'kawsay_aporte_id' => $aporte->id,
                                'tipo' => $tipoArchivo,
                                'drive_id' => $this->drive[$ruta]['id'],
                                'nombre_original' => basename($ruta),
                                'peso_mb' => round($this->drive[$ruta]['bytes'] / (1024 * 1024), 2),
                            ]);
                            $archivo->descargas = mt_rand(0, 40);
                            $archivo->save();
                        }
                    }
                }
            }
        }
    }

    /** Quita solo los aportes de ejemplo (por los nombres de APORTANTES); sus archivos se borran en cascada. */
    public static function limpiarAportes(): void
    {
        if (! \App\Models\KawsayAporte::disponible()) {
            return;
        }
        $nombres = collect(self::APORTANTES)->flatten(1)->pluck(0)->all();
        \App\Models\KawsayAporte::whereIn('nombre', $nombres)->delete();
    }

    private function sembrarTemas(string $origen)
    {
        $areas = KawsayArea::pluck('id', 'slug');
        // Fotos de la galería como portada: cada tema nuevo con una distinta, y algunos sin foto.
        $portadas = array_keys(self::ARCHIVOS['galeria']);
        File::ensureDirectoryExists(public_path(self::IMAGENES_TEMAS));

        foreach (self::TEMAS as $areaSlug => $titulos) {
            if (! isset($areas[$areaSlug])) {
                continue;
            }
            $orden = KawsayTema::where('kawsay_area_id', $areas[$areaSlug])->max('orden') ?? -1;

            foreach ($titulos as $titulo) {
                $slug = Str::slug($titulo);
                $imagen = null;
                $portada = mt_rand(1, 5) === 1 ? null : array_shift($portadas);
                if ($portada) {
                    $destino = self::IMAGENES_TEMAS."/{$slug}.".strtolower(pathinfo($portada, PATHINFO_EXTENSION));
                    // Las portadas ya vienen en el repo; la carpeta de origen solo hace falta para regenerarlas.
                    if (! is_file(public_path($destino)) && is_file("{$origen}/{$portada}")) {
                        File::copy("{$origen}/{$portada}", public_path($destino));
                    }
                    $imagen = is_file(public_path($destino)) ? $destino : null;
                }

                KawsayTema::create([
                    'kawsay_area_id' => $areas[$areaSlug],
                    'slug' => $slug,
                    'titulo' => $titulo,
                    'descripcion' => "Contenido de prueba sobre {$titulo}: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.",
                    'imagen' => $imagen,
                    'orden' => ++$orden,
                ]);
            }
        }

        return KawsayTema::orderBy('kawsay_area_id')->orderBy('orden')->get();
    }

    private function sembrarArchivo(string $origen, string $ruta, string $titulo, string $tipo, KawsayTema $tema, array $extra = []): void
    {
        $nombre = basename($ruta);

        if (! isset($this->drive[$ruta])) {
            $completa = "{$origen}/{$ruta}";
            if (! is_file($completa)) {
                $this->command?->warn("No existe, se omite: {$ruta}");

                return;
            }

            $this->command?->line("Subiendo a Drive: {$nombre}");
            $formato = KawsayTaxonomia::formatoPorExtension(pathinfo($nombre, PATHINFO_EXTENSION)) ?? 'pdf';
            $id = app(GoogleDriveService::class)->upload(new UploadedFile($completa, $nombre, null, null, true), $formato, "demo-{$nombre}", 'kawsay');

            $this->drive[$ruta] = ['id' => $id, 'bytes' => filesize($completa)];
            self::guardarCache($this->drive);
        }

        $archivo = new KawsayArchivo([
            'kawsay_tema_id' => $tema->id,
            'tipo_contenido' => $tipo,
            'tipo' => KawsayTaxonomia::formatoPorExtension(pathinfo($nombre, PATHINFO_EXTENSION)) ?? 'pdf',
            'titulo' => $titulo,
            'drive_id' => $this->drive[$ruta]['id'],
            'nombre_original' => $nombre,
            'peso_mb' => round($this->drive[$ruta]['bytes'] / (1024 * 1024), 2),
        ] + $extra);
        $archivo->created_at = $archivo->updated_at = now()->subDays(mt_rand(0, 120))->subMinutes(mt_rand(0, 1440));
        $archivo->save();
    }

    /**
     * Deja cada tema con todos los formatos: completa hasta POR_TEMA reutilizando los
     * archivos ya subidos a Drive (no sube nada nuevo). Las fichas llevan título propio
     * del tema, nivel y "para qué sirve".
     */
    private function rellenar($temas): void
    {
        $conteos = KawsayArchivo::selectRaw('kawsay_tema_id, tipo_contenido, count(*) as total')
            ->groupBy('kawsay_tema_id', 'tipo_contenido')->get()
            ->groupBy('kawsay_tema_id')
            ->map(fn ($filas) => $filas->pluck('total', 'tipo_contenido'));

        foreach ($temas as $tema) {
            $fichas = array_keys(self::FICHAS);
            shuffle($fichas);

            foreach (self::POR_TEMA as $tipo => [$min, $max]) {
                $pool = array_values(array_filter(array_keys(self::ARCHIVOS[$tipo] ?? []), fn ($ruta) => isset($this->drive[$ruta])));
                if (! $pool) {
                    continue;
                }
                shuffle($pool);
                $faltan = mt_rand($min, $max) - (int) ($conteos[$tema->id][$tipo] ?? 0);

                for ($k = 0; $k < $faltan; $k++) {
                    $ruta = $pool[$k % count($pool)];
                    if ($tipo === 'ficha') {
                        $plantilla = $fichas[$k % count($fichas)];
                        $this->sembrarArchivo('', $ruta, "{$plantilla}: {$tema->titulo}", $tipo, $tema, [
                            'descripcion' => self::FICHAS[$plantilla],
                            'nivel' => self::NIVELES[array_rand(self::NIVELES)],
                        ]);
                    } else {
                        $this->sembrarArchivo('', $ruta, self::ARCHIVOS[$tipo][$ruta], $tipo, $tema);
                    }
                }
            }
        }
    }

    /**
     * Fichas: materias donde se aplican (1 o 2: Matemática, CTA, Sociales, Comunicación)
     * y vistas/descargas de ejemplo. Misma regla que database/kawsay_demo_fichas_*.sql.
     */
    private function materiasYContadores(): void
    {
        if (! \App\Models\KawsayMateria::disponible()) {
            return;
        }
        $materias = \App\Models\KawsayMateria::orderBy('orden')->pluck('id')->values();
        $ids = array_column($this->drive, 'id');

        KawsayArchivo::where('tipo_contenido', 'ficha')->whereIn('drive_id', $ids)->get()
            ->each(function (KawsayArchivo $a) use ($materias) {
                $suyas = [$materias[$a->id % $materias->count()]];
                if ($a->id % 3 === 0) {
                    $suyas[] = $materias[($a->id + 1) % $materias->count()];
                }
                $a->materias()->sync($suyas);

                $a->timestamps = false;
                $a->forceFill([
                    'vistas' => ($a->id * 37) % 140 + 3,
                    'descargas' => ($a->id * 17) % 55 + 1,
                ])->save();
            });
    }

    private function sembrarComentarios(KawsayTema $tema): void
    {
        $comentarios = self::COMENTARIOS;
        shuffle($comentarios);

        foreach (array_slice($comentarios, 0, mt_rand(1, 5)) as $texto) {
            $comentario = new KawsayTemaComentario([
                'kawsay_tema_id' => $tema->id,
                'nombre' => self::NOMBRES[array_rand(self::NOMBRES)],
                'comentario' => $texto,
            ]);
            $comentario->created_at = $comentario->updated_at = now()->subDays(mt_rand(0, 60))->subMinutes(mt_rand(0, 1440));
            $comentario->save();
        }
    }

    private function sembrarLibros(): void
    {
        $categorias = collect(self::CATEGORIAS_LIBROS)->mapWithKeys(fn ($nombre) => [$nombre => KawsayCategoria::create([
            'nombre' => $nombre,
            'url' => Str::slug($nombre),
        ])->id]);

        foreach (self::LIBROS as $nombre => [$autor, $cats]) {
            [$ruta, $driveId] = $this->buscarSubido($nombre);
            if (! $driveId) {
                continue;
            }

            KawsayLibro::create([
                'nombre' => self::ARCHIVOS['bibliografia'][$ruta],
                'autor' => $autor,
                'identificador' => $driveId,
                'kawsay_tema_id' => mt_rand(1, 3) === 1 ? null : KawsayTema::inRandomOrder()->value('id'),
            ])->categorias()->attach($categorias->only($cats)->values());
        }
    }

    private function sembrarVideos(): void
    {
        $categorias = collect(self::CATEGORIAS_VIDEOS)->mapWithKeys(fn ($nombre) => [$nombre => KawsayVideoCategoria::create([
            'nombre' => $nombre,
            'url' => Str::slug($nombre),
        ])->id]);

        foreach (self::VIDEOS as $nombre => $categoria) {
            [$ruta, $driveId] = $this->buscarSubido($nombre);
            if (! $driveId) {
                continue;
            }

            KawsayVideo::create([
                'nombre' => self::ARCHIVOS['video'][$ruta],
                'descripcion' => 'Video de prueba del repositorio Kawsay.',
                'drive' => $driveId,
                'categoria_id' => $categorias[$categoria],
                'kawsay_tema_id' => mt_rand(1, 3) === 1 ? null : KawsayTema::inRandomOrder()->value('id'),
            ]);
        }
    }

    /** @return array{0:?string, 1:?string} ruta relativa e ID de Drive del archivo subido con ese nombre */
    private function buscarSubido(string $nombre): array
    {
        foreach ($this->drive as $ruta => $info) {
            if (basename($ruta) === $nombre) {
                return [$ruta, $info['id']];
            }
        }

        return [null, null];
    }

    /** Quita todo lo sembrado por este seeder (deja intacto lo cargado a mano). */
    public static function limpiar(bool $borrarDeDrive = false): void
    {
        $cache = self::leerCache();
        $ids = array_column($cache, 'id');

        KawsayArchivo::whereIn('drive_id', $ids)->delete();
        KawsayTemaComentario::whereIn('comentario', self::COMENTARIOS)->delete();
        self::limpiarAportes();

        $slugs = collect(self::TEMAS)->flatten()->map(fn ($titulo) => Str::slug($titulo));
        KawsayTema::whereIn('slug', $slugs)->get()->each->delete();

        KawsayLibro::whereIn('identificador', $ids)->get()->each(function ($libro) {
            $libro->categorias()->detach();
            $libro->delete();
        });
        KawsayCategoria::whereIn('nombre', self::CATEGORIAS_LIBROS)->delete();

        KawsayVideo::whereIn('drive', $ids)->delete();
        KawsayVideoCategoria::whereIn('nombre', self::CATEGORIAS_VIDEOS)->delete();

        if ($borrarDeDrive) {
            $drive = app(GoogleDriveService::class);
            foreach ($ids as $id) {
                $drive->delete($id);
            }
            File::delete(storage_path('app/'.self::CACHE));
            File::deleteDirectory(public_path(self::IMAGENES_TEMAS));
        }
    }

    private static function leerCache(): array
    {
        $ruta = storage_path('app/'.self::CACHE);

        return is_file($ruta) ? (json_decode(File::get($ruta), true) ?: []) : [];
    }

    private static function guardarCache(array $cache): void
    {
        File::put(storage_path('app/'.self::CACHE), json_encode($cache, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
    }
}
