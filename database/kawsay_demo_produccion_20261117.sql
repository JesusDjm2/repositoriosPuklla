-- ═══════════════════════════════════════════════════════════════════════════
-- Kawsay: DATOS DE PRUEBA (temas, archivos por formato y comentarios)
-- Ejecutar en phpMyAdmin de producción. Requiere las columnas descripcion/nivel de
-- kawsay_archivos (database/migracion_produccion_kawsay_20261111.sql); si sale
-- "Unknown column 'nivel'", ejecutar ese archivo primero y repetir este.
-- Los archivos ya están en Google Drive (carpeta Kawsay): aquí solo van los registros.
-- Para quitarlo todo: kawsay_demo_limpiar_20261117.sql
-- Generado 2026-11-17 desde la base local (KawsayDemoSeeder).
-- Se puede ejecutar más de una vez: no duplica nada.
-- ═══════════════════════════════════════════════════════════════════════════

SET NAMES utf8mb4;

-- 1) Temas de prueba (solo si no existen en esa área)
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'agua-y-puquios', 'Agua y puquios', 'Contenido de prueba sobre Agua y puquios: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', NULL, '0', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'agua-y-puquios');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'suelos-vivos', 'Suelos vivos', 'Contenido de prueba sobre Suelos vivos: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/suelos-vivos.jpg', '1', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'suelos-vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'flora-nativa', 'Flora nativa', 'Contenido de prueba sobre Flora nativa: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/flora-nativa.jpg', '2', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'flora-nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'fauna-andina', 'Fauna andina', 'Contenido de prueba sobre Fauna andina: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/fauna-andina.jpg', '3', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'fauna-andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'apus-y-paisaje-sagrado', 'Apus y paisaje sagrado', 'Contenido de prueba sobre Apus y paisaje sagrado: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/apus-y-paisaje-sagrado.jpg', '4', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'apus-y-paisaje-sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'cuencas-y-microcuencas', 'Cuencas y microcuencas', 'Contenido de prueba sobre Cuencas y microcuencas: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/cuencas-y-microcuencas.jpg', '5', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'cuencas-y-microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'calendario-agricola', 'Calendario agrícola', 'Contenido de prueba sobre Calendario agrícola: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/calendario-agricola.jpg', '6', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'territorio-vivo' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'calendario-agricola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'musica-y-danzas-tradicionales', 'Música y danzas tradicionales', 'Contenido de prueba sobre Música y danzas tradicionales: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', NULL, '0', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'musica-y-danzas-tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'textileria-andina', 'Textilería andina', 'Contenido de prueba sobre Textilería andina: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', NULL, '1', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'textileria-andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'gastronomia-local', 'Gastronomía local', 'Contenido de prueba sobre Gastronomía local: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/gastronomia-local.jpg', '2', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'gastronomia-local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'lengua-quechua', 'Lengua quechua', 'Contenido de prueba sobre Lengua quechua: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/lengua-quechua.jpg', '3', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'lengua-quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'fiestas-y-rituales', 'Fiestas y rituales', 'Contenido de prueba sobre Fiestas y rituales: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/fiestas-y-rituales.jpg', '4', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'fiestas-y-rituales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'medicina-tradicional', 'Medicina tradicional', 'Contenido de prueba sobre Medicina tradicional: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/medicina-tradicional.jpg', '5', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'medicina-tradicional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'cuentos-y-mitos-andinos', 'Cuentos y mitos andinos', 'Contenido de prueba sobre Cuentos y mitos andinos: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/cuentos-y-mitos-andinos.png', '6', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'cuentos-y-mitos-andinos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'ceramica-y-arte-popular', 'Cerámica y arte popular', 'Contenido de prueba sobre Cerámica y arte popular: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/ceramica-y-arte-popular.png', '7', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'expresion-biocultural' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'ceramica-y-arte-popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'crianza-de-animales-menores', 'Crianza de animales menores', 'Contenido de prueba sobre Crianza de animales menores: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/crianza-de-animales-menores.png', '8', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'gestion-sostenible' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'crianza-de-animales-menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'semillas-nativas', 'Semillas nativas', 'Contenido de prueba sobre Semillas nativas: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/semillas-nativas.png', '9', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'gestion-sostenible' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'semillas-nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'cambio-climatico-y-comunidad', 'Cambio climático y comunidad', 'Contenido de prueba sobre Cambio climático y comunidad: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/cambio-climatico-y-comunidad.png', '0', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'cambio-climatico-y-comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'gestion-de-riesgos', 'Gestión de riesgos', 'Contenido de prueba sobre Gestión de riesgos: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/gestion-de-riesgos.png', '1', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'gestion-de-riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'ayni-y-trabajo-comunal', 'Ayni y trabajo comunal', 'Contenido de prueba sobre Ayni y trabajo comunal: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/ayni-y-trabajo-comunal.png', '2', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'ayni-y-trabajo-comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'seguridad-alimentaria', 'Seguridad alimentaria', 'Contenido de prueba sobre Seguridad alimentaria: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/seguridad-alimentaria.png', '3', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'seguridad-alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'economia-solidaria', 'Economía solidaria', 'Contenido de prueba sobre Economía solidaria: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/economia-solidaria.png', '4', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'economia-solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_temas` (`kawsay_area_id`, `slug`, `titulo`, `descripcion`, `imagen`, `orden`, `created_at`, `updated_at`)
SELECT a.id, 'juventud-y-liderazgo', 'Juventud y liderazgo', 'Contenido de prueba sobre Juventud y liderazgo: recursos, experiencias y materiales para trabajar este tema en el aula y con la comunidad.', 'img/kawsay/temas/demo/juventud-y-liderazgo.jpeg', '5', NOW(), NOW() FROM `db2k9t2tr5p3zg`.`kawsay_areas` a
WHERE a.slug = 'resiliencia-socioecologica' AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_temas` x WHERE x.kawsay_area_id = a.id AND x.slug = 'juventud-y-liderazgo');

-- 2) Archivos (cada formato en cada tema; se enlazan por área + slug del tema)
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha 1: Colegio Pukllasunchis', NULL, NULL, '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-10-06 12:25:49', '2026-10-06 12:25:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha 1: Colegio Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha 2: Colegio Kurmi Wasi', NULL, NULL, '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-10-18 17:25:49', '2026-10-18 17:25:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha 2: Colegio Kurmi Wasi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha 3: Escuela Apu Tuspin', NULL, NULL, '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-07-26 16:40:49', '2026-07-26 16:40:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha 3: Escuela Apu Tuspin');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha 4: Escuela Democrática de Huamachuco', NULL, NULL, '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-08-07 02:02:49', '2026-08-07 02:02:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha 4: Escuela Democrática de Huamachuco');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha 5: Escuela Pública Amara Berri', NULL, NULL, '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-08-08 00:31:49', '2026-08-08 00:31:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha 5: Escuela Pública Amara Berri');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de trabajo 1: Planificación curricular', NULL, NULL, '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-11-08 11:51:49', '2026-11-08 11:51:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Guía de trabajo 1: Planificación curricular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Plantilla de investigación – Semana 1 (Primaria)', NULL, NULL, '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-09-01 23:53:49', '2026-09-01 23:53:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Plantilla de investigación – Semana 1 (Primaria)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Plantilla de investigación – Semana 1 (Inicial)', NULL, NULL, '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-09-16 10:35:49', '2026-09-16 10:35:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Plantilla de investigación – Semana 1 (Inicial)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Plantilla de investigación – Semana 2 (Inicial)', NULL, NULL, '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-09-16 18:01:49', '2026-09-16 18:01:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Plantilla de investigación – Semana 2 (Inicial)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Plantilla: concepciones de infancia', NULL, NULL, '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-08-13 06:20:49', '2026-08-13 06:20:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Plantilla: concepciones de infancia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de investigación 1', NULL, NULL, '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-09-29 03:10:49', '2026-09-29 03:10:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Guía de investigación 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de investigación', NULL, NULL, '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-08-12 15:56:49', '2026-08-12 15:56:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Guía de investigación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de redacción académica', NULL, NULL, '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-08 18:59:49', '2026-10-08 18:59:49'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Guía de redacción académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de investigación 2', NULL, NULL, '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-09-20 14:02:56', '2026-09-20 14:02:56'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Guía de investigación 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de redacción 1', NULL, NULL, '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-08-17 06:41:01', '2026-08-17 06:41:01'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Guía de redacción 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Guía de redacción 2', NULL, NULL, '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-10-22 19:38:08', '2026-10-22 19:38:08'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Guía de redacción 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de consulta en biblioteca', NULL, NULL, '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', 'Ficha de Consulta - Biblioteca.pdf', '0.37', '2026-11-02 08:31:14', '2026-11-02 08:31:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR' AND x.titulo = 'Ficha de consulta en biblioteca');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de propuesta de proyecto (editable)', NULL, NULL, '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-10-12 00:00:18', '2026-10-12 00:00:18'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de propuesta de proyecto (editable)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-10-19 13:33:19', '2026-10-19 13:33:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-10-21 23:46:19', '2026-10-21 23:46:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Concepciones del Currículo Nacional', NULL, NULL, '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', 'Concepciones de Curriculo Nacional PPT.pdf', '1.86', '2026-11-13 10:21:19', '2026-11-13 10:21:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk' AND x.titulo = 'Concepciones del Currículo Nacional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Enfoques transversales', NULL, NULL, '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', 'Enfoques transversales.pdf', '1.25', '2026-08-25 02:27:19', '2026-08-25 02:27:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF' AND x.titulo = 'Enfoques transversales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-08-15 09:47:19', '2026-08-15 09:47:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-11-09 23:25:19', '2026-11-09 23:25:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'El descubrimiento de la infancia (Ariès)', NULL, NULL, '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', 'Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf', '0.28', '2026-11-03 23:11:19', '2026-11-03 23:11:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU' AND x.titulo = 'El descubrimiento de la infancia (Ariès)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Huchuy Runa: la infancia andina', NULL, NULL, '143-d_W6W54mFvGD50j-Lng4T52JaHRPN', 'Material de Clase INFANCIA Links to an external site. - Huchuy-Runa.pdf', '4.85', '2026-10-31 05:01:19', '2026-10-31 05:01:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '143-d_W6W54mFvGD50j-Lng4T52JaHRPN' AND x.titulo = 'Huchuy Runa: la infancia andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-09-11 05:26:19', '2026-09-11 05:26:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-09-04 10:50:19', '2026-09-04 10:50:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-11-04 06:44:19', '2026-11-04 06:44:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad', NULL, NULL, '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', 'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf', '25.37', '2026-08-05 09:39:19', '2026-08-05 09:39:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm' AND x.titulo = 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Proyectos de aprendizaje intercultural', NULL, NULL, '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', 'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf', '0.73', '2026-11-01 14:18:19', '2026-11-01 14:18:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4' AND x.titulo = 'Proyectos de aprendizaje intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Amara Berri: un sistema educativo', NULL, NULL, '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5', 'AmaraBerri.BONA.C.2016.pdf', '1.28', '2026-09-02 03:15:19', '2026-09-02 03:15:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5' AND x.titulo = 'Amara Berri: un sistema educativo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Amara Berri – resumen Ashoka', NULL, NULL, '1FjjB5f9_h4lClbZhIR6FzWgLw1FqRK9r', 'AmaraBerri.Resumen-Ashoka.pdf', '0.19', '2026-11-14 21:11:19', '2026-11-14 21:11:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FjjB5f9_h4lClbZhIR6FzWgLw1FqRK9r' AND x.titulo = 'Amara Berri – resumen Ashoka');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Raigambre: educación democrática', NULL, NULL, '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1', 'EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf', '0.62', '2026-09-05 11:42:19', '2026-09-05 11:42:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1' AND x.titulo = 'Raigambre: educación democrática');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-09-09 03:44:19', '2026-09-09 03:44:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Kurmi Wasi: rondas, asambleas, idiomas y padrinazgo', NULL, NULL, '1s2wcl0pZLg3D1Mwd-xCZTB-dndvn-ctS', 'KurmiWasi.Rondas-Asambleas-Idiomas-Padrinazgo.pdf', '1.84', '2026-10-19 20:43:19', '2026-10-19 20:43:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1s2wcl0pZLg3D1Mwd-xCZTB-dndvn-ctS' AND x.titulo = 'Kurmi Wasi: rondas, asambleas, idiomas y padrinazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Escuela Apu Tuspin – reportaje El Comercio', NULL, NULL, '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', 'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf', '0.94', '2026-07-24 22:32:19', '2026-07-24 22:32:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W' AND x.titulo = 'Escuela Apu Tuspin – reportaje El Comercio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Páginas de consulta académica', NULL, NULL, '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', 'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf', '0.18', '2026-10-05 08:13:19', '2026-10-05 08:13:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV' AND x.titulo = 'Páginas de consulta académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Bases para una didáctica lúdica e intercultural', NULL, NULL, '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', 'Sílabo Curso Didáctica.pdf', '0.23', '2026-08-19 12:39:19', '2026-08-19 12:39:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ' AND x.titulo = 'Sílabo: Bases para una didáctica lúdica e intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-10-20 19:10:19', '2026-10-20 19:10:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-07-25 22:10:19', '2026-07-25 22:10:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Planificación curricular y evaluación formativa', NULL, NULL, '1LdagQSpP3nJ13K91I0xrrHZzwIUkxVOZ', 'Silabo Planificación Curricular y Evaluación formtiva.pdf', '1.14', '2026-10-19 12:01:19', '2026-10-19 12:01:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LdagQSpP3nJ13K91I0xrrHZzwIUkxVOZ' AND x.titulo = 'Sílabo: Planificación curricular y evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)', NULL, NULL, '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf', '0.21', '2026-07-21 01:33:19', '2026-07-21 01:33:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2' AND x.titulo = 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-11-11 21:56:19', '2026-11-11 21:56:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación IX', NULL, NULL, '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy', 'silabo_practica-e-investigacion-IX primaria.pdf', '0.25', '2026-08-24 11:40:19', '2026-08-24 11:40:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy' AND x.titulo = 'Sílabo: Práctica e investigación IX');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-08-11 19:23:19', '2026-08-11 19:23:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-19 07:58:19', '2026-09-19 07:58:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-11-05 00:00:19', '2026-11-05 00:00:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-09-21 11:11:19', '2026-09-21 11:11:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-09-28 08:35:19', '2026-09-28 08:35:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-10-22 12:51:19', '2026-10-22 12:51:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-10-19 06:18:19', '2026-10-19 06:18:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 2', NULL, NULL, '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o', '2.png', '1.05', '2026-08-23 11:17:19', '2026-08-23 11:17:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o' AND x.titulo = 'Feria de Investigación – proyecto 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-07-28 08:59:19', '2026-07-28 08:59:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 4', NULL, NULL, '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '4.png', '1.04', '2026-08-05 02:19:19', '2026-08-05 02:19:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO' AND x.titulo = 'Feria de Investigación – proyecto 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-11-13 08:29:19', '2026-11-13 08:29:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 6', NULL, NULL, '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu', '6.png', '1.12', '2026-09-09 18:45:19', '2026-09-09 18:45:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu' AND x.titulo = 'Feria de Investigación – proyecto 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-09-02 02:51:19', '2026-09-02 02:51:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 2', NULL, NULL, '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '2.png', '0.38', '2026-09-05 07:53:19', '2026-09-05 07:53:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA' AND x.titulo = 'Segunda feria – experiencia 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 3', NULL, NULL, '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '3.png', '0.38', '2026-09-29 00:56:19', '2026-09-29 00:56:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2' AND x.titulo = 'Segunda feria – experiencia 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 4', NULL, NULL, '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-', '4.png', '0.40', '2026-08-11 08:32:19', '2026-08-11 08:32:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-' AND x.titulo = 'Segunda feria – experiencia 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-11-15 16:21:19', '2026-11-15 16:21:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Entrevista: intercambio con Colombia', NULL, NULL, '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE', 'min-chico.png', '1.00', '2026-08-17 01:27:19', '2026-08-17 01:27:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE' AND x.titulo = 'Entrevista: intercambio con Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 1', NULL, NULL, '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP', 'visita01.jpg', '0.89', '2026-08-03 17:17:19', '2026-08-03 17:17:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP' AND x.titulo = 'Visita intercultural 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-09-12 17:08:19', '2026-09-12 17:08:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-08-03 00:12:19', '2026-08-03 00:12:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-10-08 07:43:19', '2026-10-08 07:43:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 5', NULL, NULL, '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', 'visita06.jpg', '0.79', '2026-09-16 01:26:19', '2026-09-16 01:26:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB' AND x.titulo = 'Visita intercultural 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-08-03 09:56:19', '2026-08-03 09:56:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-10-09 21:08:19', '2026-10-09 21:08:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-10-27 11:44:19', '2026-10-27 11:44:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 9', NULL, NULL, '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', 'visita11.jpg', '0.81', '2026-08-10 21:57:19', '2026-08-10 21:57:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU' AND x.titulo = 'Visita intercultural 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 10', NULL, NULL, '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C', 'visita12.jpg', '0.92', '2026-09-16 13:40:19', '2026-09-16 13:40:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C' AND x.titulo = 'Visita intercultural 10');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-09-12 09:22:19', '2026-09-12 09:22:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-08-19 15:43:19', '2026-08-19 15:43:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-07-25 23:38:19', '2026-07-25 23:38:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-10-12 06:13:19', '2026-10-12 06:13:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-08-08 14:05:19', '2026-08-08 14:05:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 6', NULL, NULL, '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g', 'Sin título-6.png', '1.04', '2026-11-15 04:25:19', '2026-11-15 04:25:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g' AND x.titulo = 'Recorrido por la escuela 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-08-16 03:44:19', '2026-08-16 03:44:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-08-06 10:25:19', '2026-08-06 10:25:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 9', NULL, NULL, '1-qH4vZUxOkhlUZOOpn23DdLGV5el-Fyt', 'Sin título-9.png', '0.76', '2026-11-02 19:46:19', '2026-11-02 19:46:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-qH4vZUxOkhlUZOOpn23DdLGV5el-Fyt' AND x.titulo = 'Recorrido por la escuela 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – ensayo', NULL, NULL, '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op', 'WhatsApp Image 2025-06-08 at 11.02.22 AM.jpeg', '0.19', '2026-08-19 21:48:19', '2026-08-19 21:48:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op' AND x.titulo = 'Danza 2025 – ensayo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-08-28 09:02:19', '2026-08-28 09:02:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – presentación', NULL, NULL, '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq', 'WhatsApp Image 2025-06-09 at 10.17.15 AM.jpeg', '0.23', '2026-10-01 15:38:19', '2026-10-01 15:38:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq' AND x.titulo = 'Danza 2025 – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-08-08 09:54:19', '2026-08-08 09:54:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – música', NULL, NULL, '1IfZWAHK2EMbYibxpJNNAPV_aFSDsgNIz', 'WhatsApp Image 2025-06-09 at 2.32.14 PM.jpeg', '0.24', '2026-09-25 06:44:19', '2026-09-25 06:44:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1IfZWAHK2EMbYibxpJNNAPV_aFSDsgNIz' AND x.titulo = 'Danza 2025 – música');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – público', NULL, NULL, '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd', 'WhatsApp Image 2025-06-09 at 2.32.14 PM (1).jpeg', '0.23', '2026-08-27 19:33:19', '2026-08-27 19:33:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd' AND x.titulo = 'Danza 2025 – público');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-11-16 19:35:19', '2026-11-16 19:35:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-10-17 11:13:19', '2026-10-17 11:13:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-30 19:39:19', '2026-09-30 19:39:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-03 15:01:19', '2026-10-03 15:01:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-09-11 12:57:19', '2026-09-11 12:57:19'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-07-28 10:47:27', '2026-07-28 10:47:27'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-11-10 05:30:34', '2026-11-10 05:30:34'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-07-20 18:01:42', '2026-07-20 18:01:42'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-10-20 21:48:47', '2026-10-20 21:48:47'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-08-20 22:55:55', '2026-08-20 22:55:55'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-07-28 23:17:04', '2026-07-28 23:17:04'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-10-28 02:48:11', '2026-10-28 02:48:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-10-21 10:55:11', '2026-10-21 10:55:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-08-20 13:37:11', '2026-08-20 13:37:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-08 08:58:11', '2026-10-08 08:58:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-09-03 03:41:11', '2026-09-03 03:41:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-08-26 04:10:11', '2026-08-26 04:10:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-14 05:34:11', '2026-08-14 05:34:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-08-27 14:34:11', '2026-08-27 14:34:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Agua y puquios', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Familias', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-10-06 06:20:11', '2026-10-06 06:20:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de investigación: Agua y puquios');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Agua y puquios', 'Tarea para hacer en casa junto a la familia.', 'Inicial', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-08-13 13:23:11', '2026-08-13 13:23:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de trabajo con familias: Agua y puquios');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Agua y puquios', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 5.º y 6.º', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-10-02 22:05:11', '2026-10-02 22:05:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Agua y puquios');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Agua y puquios', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 1.º y 2.º', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-08-27 09:51:11', '2026-08-27 09:51:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de observación: Agua y puquios');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-10-30 16:03:11', '2026-10-30 16:03:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-09-25 18:21:11', '2026-09-25 18:21:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-07-20 04:17:11', '2026-07-20 04:17:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-09-19 18:53:11', '2026-09-19 18:53:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-07-26 06:02:11', '2026-07-26 06:02:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-10-16 09:26:11', '2026-10-16 09:26:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-10-16 10:34:11', '2026-10-16 10:34:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad', NULL, NULL, '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', 'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf', '25.37', '2026-09-04 21:44:11', '2026-09-04 21:44:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm' AND x.titulo = 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Proyectos de aprendizaje intercultural', NULL, NULL, '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', 'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf', '0.73', '2026-08-28 14:48:11', '2026-08-28 14:48:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4' AND x.titulo = 'Proyectos de aprendizaje intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Páginas de consulta académica', NULL, NULL, '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', 'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf', '0.18', '2026-08-10 23:09:11', '2026-08-10 23:09:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV' AND x.titulo = 'Páginas de consulta académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-07-25 08:11:11', '2026-07-25 08:11:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-08-15 15:43:11', '2026-08-15 15:43:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-10-22 02:36:11', '2026-10-22 02:36:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-09-01 08:19:11', '2026-09-01 08:19:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-08-13 08:02:11', '2026-08-13 08:02:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-07-24 07:21:11', '2026-07-24 07:21:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 3', NULL, NULL, '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '3.png', '0.38', '2026-10-12 03:27:11', '2026-10-12 03:27:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2' AND x.titulo = 'Segunda feria – experiencia 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-09-17 07:57:11', '2026-09-17 07:57:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-05 11:57:11', '2026-09-05 11:57:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Suelos vivos', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Docentes', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-08-04 09:08:11', '2026-08-04 09:08:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de observación: Suelos vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Suelos vivos', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 1.º y 2.º', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-11-11 00:52:11', '2026-11-11 00:52:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de investigación: Suelos vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Suelos vivos', 'Tabla para anotar datos recogidos con las familias.', 'Primaria 3.º y 4.º', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-10-21 00:41:11', '2026-10-21 00:41:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de registro comunal: Suelos vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Suelos vivos', 'Actividad lista para imprimir y trabajar en grupo.', 'Secundaria', '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', 'Ficha de Consulta - Biblioteca.pdf', '0.37', '2026-10-27 20:25:11', '2026-10-27 20:25:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR' AND x.titulo = 'Ficha de actividad: Suelos vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Suelos vivos', 'Tarea para hacer en casa junto a la familia.', 'Inicial', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-22 09:12:11', '2026-10-22 09:12:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de trabajo con familias: Suelos vivos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-08-27 05:18:11', '2026-08-27 05:18:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-10-19 11:54:11', '2026-10-19 11:54:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-08-20 09:09:11', '2026-08-20 09:09:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-11-14 13:57:11', '2026-11-14 13:57:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-30 07:59:11', '2026-09-30 07:59:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-08-27 18:51:11', '2026-08-27 18:51:11'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Bases para una didáctica lúdica e intercultural', NULL, NULL, '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', 'Sílabo Curso Didáctica.pdf', '0.23', '2026-08-12 12:15:12', '2026-08-12 12:15:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ' AND x.titulo = 'Sílabo: Bases para una didáctica lúdica e intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-11-16 15:33:12', '2026-11-16 15:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Raigambre: educación democrática', NULL, NULL, '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1', 'EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf', '0.62', '2026-10-04 17:06:12', '2026-10-04 17:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1' AND x.titulo = 'Raigambre: educación democrática');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-10-28 01:48:12', '2026-10-28 01:48:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-11-15 04:51:12', '2026-11-15 04:51:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-11-11 10:24:12', '2026-11-11 10:24:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-10-30 01:23:12', '2026-10-30 01:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-07-27 04:56:12', '2026-07-27 04:56:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-08-10 03:19:12', '2026-08-10 03:19:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-08-21 20:14:12', '2026-08-21 20:14:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-10-12 12:23:12', '2026-10-12 12:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 4', NULL, NULL, '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-', '4.png', '0.40', '2026-09-28 02:22:12', '2026-09-28 02:22:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-' AND x.titulo = 'Segunda feria – experiencia 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-10-10 16:09:12', '2026-10-10 16:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-09-21 17:35:12', '2026-09-21 17:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de trabajo con familias: Flora nativa', 'Tarea para hacer en casa junto a la familia.', 'Docentes', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-22 12:23:12', '2026-08-22 12:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de trabajo con familias: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Flora nativa', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Primaria 5.º y 6.º', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-08-02 23:06:12', '2026-08-02 23:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de salida de campo: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Flora nativa', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 1.º y 2.º', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-09-22 09:23:12', '2026-09-22 09:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de autoevaluación: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Flora nativa', 'Actividad lista para imprimir y trabajar en grupo.', 'Familias', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-07-31 20:11:12', '2026-07-31 20:11:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de actividad: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Flora nativa', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Docentes', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-19 10:54:12', '2026-10-19 10:54:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de lectura: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Flora nativa', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Secundaria', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-09-24 03:15:12', '2026-09-24 03:15:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Flora nativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-08-19 03:55:12', '2026-08-19 03:55:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-09-18 05:28:12', '2026-09-18 05:28:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-09-20 06:40:12', '2026-09-20 06:40:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-08-09 19:46:12', '2026-08-09 19:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-09-23 17:25:12', '2026-09-23 17:25:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-09-21 04:35:12', '2026-09-21 04:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)', NULL, NULL, '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf', '0.21', '2026-09-19 08:58:12', '2026-09-19 08:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2' AND x.titulo = 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-08-19 13:30:12', '2026-08-19 13:30:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-08-24 23:48:12', '2026-08-24 23:48:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-08-01 00:29:12', '2026-08-01 00:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-10-05 12:14:12', '2026-10-05 12:14:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-09-17 06:33:12', '2026-09-17 06:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-11-07 01:56:12', '2026-11-07 01:56:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-10-01 21:03:12', '2026-10-01 21:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 6', NULL, NULL, '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu', '6.png', '1.12', '2026-09-22 06:48:12', '2026-09-22 06:48:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu' AND x.titulo = 'Feria de Investigación – proyecto 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 2', NULL, NULL, '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '2.png', '0.38', '2026-11-12 04:43:12', '2026-11-12 04:43:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA' AND x.titulo = 'Segunda feria – experiencia 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-08-23 11:27:12', '2026-08-23 11:27:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-08-15 09:40:12', '2026-08-15 09:40:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Fauna andina', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 1.º y 2.º', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-08-11 00:59:12', '2026-08-11 00:59:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Fauna andina', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Docentes', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-10-29 05:58:12', '2026-10-29 05:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de investigación: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Fauna andina', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 5.º y 6.º', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-09-01 10:57:12', '2026-09-01 10:57:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha de observación: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Fauna andina', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Docentes', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-08-04 21:28:12', '2026-08-04 21:28:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha para dibujar y colorear: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Fauna andina', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Inicial', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-10-18 04:26:12', '2026-10-18 04:26:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de lectura: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Fauna andina', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 5.º y 6.º', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-09-04 01:38:12', '2026-09-04 01:38:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de actividad: Fauna andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Enfoques transversales', NULL, NULL, '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', 'Enfoques transversales.pdf', '1.25', '2026-08-10 14:33:12', '2026-08-10 14:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF' AND x.titulo = 'Enfoques transversales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-09-10 08:12:12', '2026-09-10 08:12:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-08-20 11:57:12', '2026-08-20 11:57:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-10-01 15:20:12', '2026-10-01 15:20:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-09-01 22:46:12', '2026-09-01 22:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-08-02 00:07:12', '2026-08-02 00:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-07-24 03:01:12', '2026-07-24 03:01:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Amara Berri: un sistema educativo', NULL, NULL, '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5', 'AmaraBerri.BONA.C.2016.pdf', '1.28', '2026-10-27 02:32:12', '2026-10-27 02:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5' AND x.titulo = 'Amara Berri: un sistema educativo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 5', NULL, NULL, '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', 'visita06.jpg', '0.79', '2026-08-23 13:49:12', '2026-08-23 13:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB' AND x.titulo = 'Visita intercultural 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-10-13 10:49:12', '2026-10-13 10:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 10', NULL, NULL, '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C', 'visita12.jpg', '0.92', '2026-10-09 02:45:12', '2026-10-09 02:45:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C' AND x.titulo = 'Visita intercultural 10');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 3', NULL, NULL, '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '3.png', '0.38', '2026-10-02 11:35:12', '2026-10-02 11:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2' AND x.titulo = 'Segunda feria – experiencia 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-09-25 07:07:12', '2026-09-25 07:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-06 04:19:12', '2026-10-06 04:19:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Apus y paisaje sagrado', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Secundaria', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-09-01 11:49:12', '2026-09-01 11:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Apus y paisaje sagrado', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Primaria 5.º y 6.º', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-10-02 01:23:12', '2026-10-02 01:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de salida de campo: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Apus y paisaje sagrado', 'Actividad lista para imprimir y trabajar en grupo.', 'Inicial', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-11-01 18:05:12', '2026-11-01 18:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de actividad: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Apus y paisaje sagrado', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Docentes', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-09-05 10:07:12', '2026-09-05 10:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de autoevaluación: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Apus y paisaje sagrado', 'Tarea para hacer en casa junto a la familia.', 'Secundaria', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-09-27 19:25:12', '2026-09-27 19:25:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de trabajo con familias: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Apus y paisaje sagrado', 'Tabla para anotar datos recogidos con las familias.', 'Primaria 3.º y 4.º', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-10-14 17:18:12', '2026-10-14 17:18:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha de registro comunal: Apus y paisaje sagrado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Enfoques transversales', NULL, NULL, '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', 'Enfoques transversales.pdf', '1.25', '2026-08-29 23:18:12', '2026-08-29 23:18:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF' AND x.titulo = 'Enfoques transversales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-08-28 09:49:12', '2026-08-28 09:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-07-29 07:09:12', '2026-07-29 07:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-10-28 03:09:12', '2026-10-28 03:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-10-08 03:03:12', '2026-10-08 03:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-10-24 10:32:12', '2026-10-24 10:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Escuela Apu Tuspin – reportaje El Comercio', NULL, NULL, '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', 'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf', '0.94', '2026-09-08 19:30:12', '2026-09-08 19:30:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W' AND x.titulo = 'Escuela Apu Tuspin – reportaje El Comercio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-07-29 01:49:12', '2026-07-29 01:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-09-17 22:42:12', '2026-09-17 22:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 9', NULL, NULL, '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', 'visita11.jpg', '0.81', '2026-08-19 06:59:12', '2026-08-19 06:59:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU' AND x.titulo = 'Visita intercultural 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-11-05 02:08:12', '2026-11-05 02:08:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-08-12 03:32:12', '2026-08-12 03:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-10-15 01:58:12', '2026-10-15 01:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 3', NULL, NULL, '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '3.png', '0.38', '2026-10-02 15:47:12', '2026-10-02 15:47:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2' AND x.titulo = 'Segunda feria – experiencia 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-10-21 21:29:12', '2026-10-21 21:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-10-10 00:45:12', '2026-10-10 00:45:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de autoevaluación: Cuencas y microcuencas', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 3.º y 4.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-30 05:04:12', '2026-08-30 05:04:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de autoevaluación: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Cuencas y microcuencas', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 5.º y 6.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-08-17 10:22:12', '2026-08-17 10:22:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de actividad: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Cuencas y microcuencas', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 5.º y 6.º', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-09-01 02:13:12', '2026-09-01 02:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha para dibujar y colorear: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Cuencas y microcuencas', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Inicial', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-09-14 23:42:12', '2026-09-14 23:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de salida de campo: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Cuencas y microcuencas', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 5.º y 6.º', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-11-12 22:58:12', '2026-11-12 22:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Cuencas y microcuencas', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Docentes', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-10-01 22:11:12', '2026-10-01 22:11:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de observación: Cuencas y microcuencas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-10-16 19:00:12', '2026-10-16 19:00:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-08-01 01:28:12', '2026-08-01 01:28:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-10-05 15:02:12', '2026-10-05 15:02:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-10 03:07:12', '2026-08-10 03:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-08-14 03:48:12', '2026-08-14 03:48:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-11-15 00:04:12', '2026-11-15 00:04:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Raigambre: educación democrática', NULL, NULL, '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1', 'EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf', '0.62', '2026-11-14 13:51:12', '2026-11-14 13:51:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1' AND x.titulo = 'Raigambre: educación democrática');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Bases para una didáctica lúdica e intercultural', NULL, NULL, '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', 'Sílabo Curso Didáctica.pdf', '0.23', '2026-08-17 06:40:12', '2026-08-17 06:40:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ' AND x.titulo = 'Sílabo: Bases para una didáctica lúdica e intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-11-03 00:40:12', '2026-11-03 00:40:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 1', NULL, NULL, '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP', 'visita01.jpg', '0.89', '2026-09-20 16:45:12', '2026-09-20 16:45:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP' AND x.titulo = 'Visita intercultural 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-11-11 04:04:12', '2026-11-11 04:04:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-08-11 14:06:12', '2026-08-11 14:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-09-14 23:59:12', '2026-09-14 23:59:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-07-20 04:51:12', '2026-07-20 04:51:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-09-05 18:37:12', '2026-09-05 18:37:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-08-18 23:18:12', '2026-08-18 23:18:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Calendario agrícola', 'Tabla para anotar datos recogidos con las familias.', 'Secundaria', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-08-16 09:13:12', '2026-08-16 09:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de registro comunal: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Calendario agrícola', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Secundaria', '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', 'Ficha de Consulta - Biblioteca.pdf', '0.37', '2026-08-06 20:06:12', '2026-08-06 20:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR' AND x.titulo = 'Ficha de salida de campo: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Calendario agrícola', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Secundaria', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-30 00:07:12', '2026-10-30 00:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha para dibujar y colorear: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Calendario agrícola', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Inicial', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-09-10 04:27:12', '2026-09-10 04:27:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de investigación: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Calendario agrícola', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 3.º y 4.º', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-11-17 08:35:12', '2026-11-17 08:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Calendario agrícola', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Familias', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-11-04 23:13:12', '2026-11-04 23:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de lectura: Calendario agrícola');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Concepciones del Currículo Nacional', NULL, NULL, '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', 'Concepciones de Curriculo Nacional PPT.pdf', '1.86', '2026-08-11 19:46:12', '2026-08-11 19:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk' AND x.titulo = 'Concepciones del Currículo Nacional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-09-06 02:46:12', '2026-09-06 02:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-07-29 03:24:12', '2026-07-29 03:24:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-08-27 02:03:12', '2026-08-27 02:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-08-16 01:02:12', '2026-08-16 01:02:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Amara Berri: un sistema educativo', NULL, NULL, '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5', 'AmaraBerri.BONA.C.2016.pdf', '1.28', '2026-10-04 10:47:12', '2026-10-04 10:47:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5' AND x.titulo = 'Amara Berri: un sistema educativo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-08-26 19:09:12', '2026-08-26 19:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-09-16 13:38:12', '2026-09-16 13:38:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-11-10 23:05:12', '2026-11-10 23:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-08-31 23:13:12', '2026-08-31 23:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-08-12 14:26:12', '2026-08-12 14:26:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-08-25 07:19:12', '2026-08-25 07:19:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-10-07 18:02:12', '2026-10-07 18:02:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-11-10 21:34:12', '2026-11-10 21:34:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-07-27 03:35:12', '2026-07-27 03:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 4', NULL, NULL, '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-', '4.png', '0.40', '2026-10-06 05:03:12', '2026-10-06 05:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-' AND x.titulo = 'Segunda feria – experiencia 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-07-29 08:49:12', '2026-07-29 08:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-11-10 21:05:12', '2026-11-10 21:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Música y danzas tradicionales', 'Tabla para anotar datos recogidos con las familias.', 'Inicial', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-10-25 22:46:12', '2026-10-25 22:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de registro comunal: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Música y danzas tradicionales', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Familias', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-07-30 12:45:12', '2026-07-30 12:45:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de observación: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Música y danzas tradicionales', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 3.º y 4.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-09-29 15:50:12', '2026-09-29 15:50:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de investigación: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Música y danzas tradicionales', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Inicial', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-11-11 06:13:12', '2026-11-11 06:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha para dibujar y colorear: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Música y danzas tradicionales', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Docentes', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-08-13 19:13:12', '2026-08-13 19:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de lectura: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Música y danzas tradicionales', 'Tarea para hacer en casa junto a la familia.', 'Familias', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-11-02 01:03:12', '2026-11-02 01:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de trabajo con familias: Música y danzas tradicionales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-10-17 00:05:12', '2026-10-17 00:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-10-28 19:41:12', '2026-10-28 19:41:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-10-09 03:56:12', '2026-10-09 03:56:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-10-15 13:33:12', '2026-10-15 13:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-09-09 23:31:12', '2026-09-09 23:31:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-09-02 09:54:12', '2026-09-02 09:54:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad', NULL, NULL, '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', 'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf', '25.37', '2026-10-03 19:42:12', '2026-10-03 19:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm' AND x.titulo = 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-10-04 17:07:12', '2026-10-04 17:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 5', NULL, NULL, '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', 'visita06.jpg', '0.79', '2026-08-27 10:16:12', '2026-08-27 10:16:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB' AND x.titulo = 'Visita intercultural 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – público', NULL, NULL, '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd', 'WhatsApp Image 2025-06-09 at 2.32.14 PM (1).jpeg', '0.23', '2026-10-12 02:55:12', '2026-10-12 02:55:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd' AND x.titulo = 'Danza 2025 – público');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-10-28 15:27:12', '2026-10-28 15:27:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 9', NULL, NULL, '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', 'visita11.jpg', '0.81', '2026-10-02 10:06:12', '2026-10-02 10:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU' AND x.titulo = 'Visita intercultural 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-09-22 18:38:12', '2026-09-22 18:38:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-10-10 20:03:12', '2026-10-10 20:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-09-17 19:05:12', '2026-09-17 19:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-10-16 21:04:12', '2026-10-16 21:04:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-08-01 17:34:12', '2026-08-01 17:34:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-08-01 03:27:12', '2026-08-01 03:27:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Textilería andina', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 5.º y 6.º', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-11-05 23:33:12', '2026-11-05 23:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de actividad: Textilería andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Textilería andina', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 5.º y 6.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-11-01 20:18:12', '2026-11-01 20:18:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de autoevaluación: Textilería andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Textilería andina', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Primaria 5.º y 6.º', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-09-24 14:07:12', '2026-09-24 14:07:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de salida de campo: Textilería andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Textilería andina', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 3.º y 4.º', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-08-25 16:17:12', '2026-08-25 16:17:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Textilería andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-09-11 16:19:12', '2026-09-11 16:19:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-08-14 18:29:12', '2026-08-14 18:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-09-17 05:12:12', '2026-09-17 05:12:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-10-31 00:35:12', '2026-10-31 00:35:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Escuela Apu Tuspin – reportaje El Comercio', NULL, NULL, '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', 'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf', '0.94', '2026-09-12 00:59:12', '2026-09-12 00:59:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W' AND x.titulo = 'Escuela Apu Tuspin – reportaje El Comercio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-09-23 04:58:12', '2026-09-23 04:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-08-01 10:57:12', '2026-08-01 10:57:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 6', NULL, NULL, '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g', 'Sin título-6.png', '1.04', '2026-08-20 22:44:12', '2026-08-20 22:44:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g' AND x.titulo = 'Recorrido por la escuela 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-10-21 07:50:12', '2026-10-21 07:50:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-08-28 12:09:12', '2026-08-28 12:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-10-12 14:32:12', '2026-10-12 14:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-07-21 02:41:12', '2026-07-21 02:41:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Entrevista: intercambio con Colombia', NULL, NULL, '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE', 'min-chico.png', '1.00', '2026-08-23 21:39:12', '2026-08-23 21:39:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE' AND x.titulo = 'Entrevista: intercambio con Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-09-27 20:06:12', '2026-09-27 20:06:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-08-12 14:47:12', '2026-08-12 14:47:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Gastronomía local', 'Tarea para hacer en casa junto a la familia.', 'Docentes', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-11-11 07:02:12', '2026-11-11 07:02:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de trabajo con familias: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Gastronomía local', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Docentes', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-10-11 15:39:12', '2026-10-11 15:39:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de autoevaluación: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Gastronomía local', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Docentes', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-08-30 12:20:12', '2026-08-30 12:20:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de investigación: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Gastronomía local', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 3.º y 4.º', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-07-28 01:19:12', '2026-07-28 01:19:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de observación: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Gastronomía local', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 3.º y 4.º', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-09 07:41:12', '2026-10-09 07:41:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de actividad: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Gastronomía local', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Docentes', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-08-27 14:34:12', '2026-08-27 14:34:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Gastronomía local');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Concepciones del Currículo Nacional', NULL, NULL, '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', 'Concepciones de Curriculo Nacional PPT.pdf', '1.86', '2026-09-16 19:57:12', '2026-09-16 19:57:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk' AND x.titulo = 'Concepciones del Currículo Nacional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-09-21 09:03:12', '2026-09-21 09:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-25 18:02:12', '2026-08-25 18:02:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-10-15 19:13:12', '2026-10-15 19:13:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-08-25 16:05:12', '2026-08-25 16:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-17 16:37:12', '2026-09-17 16:37:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-10-18 08:59:12', '2026-10-18 08:59:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-08-05 02:48:12', '2026-08-05 02:48:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-10-31 23:32:12', '2026-10-31 23:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-08-15 15:53:12', '2026-08-15 15:53:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-10-30 16:50:12', '2026-10-30 16:50:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-10-12 10:37:12', '2026-10-12 10:37:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 2', NULL, NULL, '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '2.png', '0.38', '2026-09-06 02:51:12', '2026-09-06 02:51:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA' AND x.titulo = 'Segunda feria – experiencia 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 2', NULL, NULL, '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o', '2.png', '1.05', '2026-11-03 14:32:12', '2026-11-03 14:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o' AND x.titulo = 'Feria de Investigación – proyecto 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-11-12 15:38:12', '2026-11-12 15:38:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-07-21 13:43:12', '2026-07-21 13:43:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Lengua quechua', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 3.º y 4.º', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-09-13 12:09:12', '2026-09-13 12:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de actividad: Lengua quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Lengua quechua', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Inicial', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-11-02 18:36:12', '2026-11-02 18:36:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de salida de campo: Lengua quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de investigación: Lengua quechua', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Inicial', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-23 16:41:12', '2026-08-23 16:41:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de investigación: Lengua quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Lengua quechua', 'Tarea para hacer en casa junto a la familia.', 'Primaria 5.º y 6.º', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-10-12 03:09:12', '2026-10-12 03:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de trabajo con familias: Lengua quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Lengua quechua', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Secundaria', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-08-26 23:29:12', '2026-08-26 23:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de observación: Lengua quechua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-09-29 03:12:12', '2026-09-29 03:12:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-10-11 09:28:12', '2026-10-11 09:28:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-10-12 21:23:12', '2026-10-12 21:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-09-11 08:34:12', '2026-09-11 08:34:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-07-27 14:20:12', '2026-07-27 14:20:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-07-24 15:50:12', '2026-07-24 15:50:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación IX', NULL, NULL, '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy', 'silabo_practica-e-investigacion-IX primaria.pdf', '0.25', '2026-09-12 20:33:12', '2026-09-12 20:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy' AND x.titulo = 'Sílabo: Práctica e investigación IX');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-08-21 19:46:12', '2026-08-21 19:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – presentación', NULL, NULL, '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq', 'WhatsApp Image 2025-06-09 at 10.17.15 AM.jpeg', '0.23', '2026-07-23 19:26:12', '2026-07-23 19:26:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq' AND x.titulo = 'Danza 2025 – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – público', NULL, NULL, '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd', 'WhatsApp Image 2025-06-09 at 2.32.14 PM (1).jpeg', '0.23', '2026-08-07 19:57:12', '2026-08-07 19:57:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd' AND x.titulo = 'Danza 2025 – público');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-08-23 02:10:12', '2026-08-23 02:10:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-08-01 15:15:12', '2026-08-01 15:15:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-11-17 06:39:12', '2026-11-17 06:39:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-07-25 05:24:12', '2026-07-25 05:24:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-09-27 11:55:12', '2026-09-27 11:55:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-10-31 20:23:12', '2026-10-31 20:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Fiestas y rituales', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 5.º y 6.º', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-08-14 08:30:12', '2026-08-14 08:30:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de actividad: Fiestas y rituales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Fiestas y rituales', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Secundaria', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-11-11 13:58:12', '2026-11-11 13:58:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de salida de campo: Fiestas y rituales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Fiestas y rituales', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Familias', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-09-14 07:41:12', '2026-09-14 07:41:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha de observación: Fiestas y rituales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Fiestas y rituales', 'Tarea para hacer en casa junto a la familia.', 'Primaria 1.º y 2.º', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-10-19 02:16:12', '2026-10-19 02:16:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de trabajo con familias: Fiestas y rituales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-11-03 14:29:12', '2026-11-03 14:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Huchuy Runa: la infancia andina', NULL, NULL, '143-d_W6W54mFvGD50j-Lng4T52JaHRPN', 'Material de Clase INFANCIA Links to an external site. - Huchuy-Runa.pdf', '4.85', '2026-10-16 18:53:12', '2026-10-16 18:53:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '143-d_W6W54mFvGD50j-Lng4T52JaHRPN' AND x.titulo = 'Huchuy Runa: la infancia andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-10-09 02:09:12', '2026-10-09 02:09:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-07-23 08:23:12', '2026-07-23 08:23:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-09-17 18:26:12', '2026-09-17 18:26:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Amara Berri – resumen Ashoka', NULL, NULL, '1FjjB5f9_h4lClbZhIR6FzWgLw1FqRK9r', 'AmaraBerri.Resumen-Ashoka.pdf', '0.19', '2026-07-27 18:22:12', '2026-07-27 18:22:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FjjB5f9_h4lClbZhIR6FzWgLw1FqRK9r' AND x.titulo = 'Amara Berri – resumen Ashoka');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-08-19 17:49:12', '2026-08-19 17:49:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-08-13 02:47:12', '2026-08-13 02:47:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-08-06 21:05:12', '2026-08-06 21:05:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-08-01 21:28:12', '2026-08-01 21:28:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-10-27 13:29:12', '2026-10-27 13:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-09-14 02:42:12', '2026-09-14 02:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Entrevista: intercambio con Colombia', NULL, NULL, '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE', 'min-chico.png', '1.00', '2026-11-16 05:39:12', '2026-11-16 05:39:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE' AND x.titulo = 'Entrevista: intercambio con Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 4', NULL, NULL, '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '4.png', '1.04', '2026-07-25 04:03:12', '2026-07-25 04:03:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO' AND x.titulo = 'Feria de Investigación – proyecto 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-10-03 03:32:12', '2026-10-03 03:32:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-09-17 04:33:12', '2026-09-17 04:33:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de trabajo con familias: Medicina tradicional', 'Tarea para hacer en casa junto a la familia.', 'Primaria 5.º y 6.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-09-29 11:31:12', '2026-09-29 11:31:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de trabajo con familias: Medicina tradicional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Medicina tradicional', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Inicial', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-11-12 05:01:12', '2026-11-12 05:01:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Medicina tradicional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Medicina tradicional', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Familias', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-10-24 11:01:12', '2026-10-24 11:01:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de observación: Medicina tradicional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Medicina tradicional', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Familias', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-11-01 07:52:12', '2026-11-01 07:52:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de investigación: Medicina tradicional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-11-13 09:17:12', '2026-11-13 09:17:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-10-30 01:46:12', '2026-10-30 01:46:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-01 06:42:12', '2026-10-01 06:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-08 08:55:12', '2026-08-08 08:55:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-10-25 01:34:12', '2026-10-25 01:34:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-07-23 17:40:12', '2026-07-23 17:40:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-09-17 18:42:12', '2026-09-17 18:42:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-07-20 14:29:12', '2026-07-20 14:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-09-20 06:16:12', '2026-09-20 06:16:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-10-11 22:29:12', '2026-10-11 22:29:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-09-21 12:30:12', '2026-09-21 12:30:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-09-25 09:50:12', '2026-09-25 09:50:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 3', NULL, NULL, '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '3.png', '0.38', '2026-11-08 01:24:12', '2026-11-08 01:24:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2' AND x.titulo = 'Segunda feria – experiencia 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-08-11 04:30:12', '2026-08-11 04:30:12'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-07-31 01:57:13', '2026-07-31 01:57:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Cuentos y mitos andinos', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 5.º y 6.º', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-08-21 03:38:13', '2026-08-21 03:38:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Cuentos y mitos andinos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Cuentos y mitos andinos', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 5.º y 6.º', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-11-01 23:34:13', '2026-11-01 23:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha para dibujar y colorear: Cuentos y mitos andinos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Cuentos y mitos andinos', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Primaria 1.º y 2.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-08-25 04:15:13', '2026-08-25 04:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de salida de campo: Cuentos y mitos andinos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Cuentos y mitos andinos', 'Tabla para anotar datos recogidos con las familias.', 'Secundaria', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-09-26 01:10:13', '2026-09-26 01:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de registro comunal: Cuentos y mitos andinos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-09-17 15:11:13', '2026-09-17 15:11:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-11-17 19:15:13', '2026-11-17 19:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-11-17 00:02:13', '2026-11-17 00:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-07-25 23:39:13', '2026-07-25 23:39:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Proyectos de aprendizaje intercultural', NULL, NULL, '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', 'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf', '0.73', '2026-07-27 23:35:13', '2026-07-27 23:35:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4' AND x.titulo = 'Proyectos de aprendizaje intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-11-14 08:56:13', '2026-11-14 08:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-07-27 21:23:13', '2026-07-27 21:23:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-11-10 09:05:13', '2026-11-10 09:05:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 5', NULL, NULL, '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', 'visita06.jpg', '0.79', '2026-10-10 01:34:13', '2026-10-10 01:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB' AND x.titulo = 'Visita intercultural 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-10-12 01:18:13', '2026-10-12 01:18:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-07-23 14:43:13', '2026-07-23 14:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-10-02 05:52:13', '2026-10-02 05:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 2', NULL, NULL, '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o', '2.png', '1.05', '2026-08-09 19:48:13', '2026-08-09 19:48:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o' AND x.titulo = 'Feria de Investigación – proyecto 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-10-15 15:02:13', '2026-10-15 15:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-08-29 15:55:13', '2026-08-29 15:55:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Cerámica y arte popular', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Docentes', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-10-31 08:17:13', '2026-10-31 08:17:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Ficha para dibujar y colorear: Cerámica y arte popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Cerámica y arte popular', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Inicial', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-10-11 21:24:13', '2026-10-11 21:24:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha de salida de campo: Cerámica y arte popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Cerámica y arte popular', 'Actividad lista para imprimir y trabajar en grupo.', 'Familias', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-07-31 07:25:13', '2026-07-31 07:25:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de actividad: Cerámica y arte popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Cerámica y arte popular', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 1.º y 2.º', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-10-08 16:50:13', '2026-10-08 16:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de autoevaluación: Cerámica y arte popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Cerámica y arte popular', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Secundaria', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-28 06:19:13', '2026-10-28 06:19:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Cerámica y arte popular');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Huchuy Runa: la infancia andina', NULL, NULL, '143-d_W6W54mFvGD50j-Lng4T52JaHRPN', 'Material de Clase INFANCIA Links to an external site. - Huchuy-Runa.pdf', '4.85', '2026-09-28 20:41:13', '2026-09-28 20:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '143-d_W6W54mFvGD50j-Lng4T52JaHRPN' AND x.titulo = 'Huchuy Runa: la infancia andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-11-06 06:07:13', '2026-11-06 06:07:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-09-17 09:41:13', '2026-09-17 09:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-30 05:32:13', '2026-09-30 05:32:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)', NULL, NULL, '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf', '0.21', '2026-11-04 13:14:13', '2026-11-04 13:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2' AND x.titulo = 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-10-05 15:52:13', '2026-10-05 15:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-10-20 02:10:13', '2026-10-20 02:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-09-22 01:40:13', '2026-09-22 01:40:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 6', NULL, NULL, '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g', 'Sin título-6.png', '1.04', '2026-09-29 11:24:13', '2026-09-29 11:24:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g' AND x.titulo = 'Recorrido por la escuela 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-08-06 17:54:13', '2026-08-06 17:54:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-11-10 10:24:13', '2026-11-10 10:24:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-11-10 15:56:13', '2026-11-10 15:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 4', NULL, NULL, '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-', '4.png', '0.40', '2026-08-17 00:41:13', '2026-08-17 00:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-' AND x.titulo = 'Segunda feria – experiencia 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-09-04 09:31:13', '2026-09-04 09:31:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-10-05 03:45:13', '2026-10-05 03:45:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-16 11:14:13', '2026-09-16 11:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-11 14:53:13', '2026-10-11 14:53:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Biohuertos', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Docentes', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-10-27 11:33:13', '2026-10-27 11:33:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de observación: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Biohuertos', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Familias', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-09-25 02:30:13', '2026-09-25 02:30:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha de lectura: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Biohuertos', 'Tabla para anotar datos recogidos con las familias.', 'Familias', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-08-26 22:32:13', '2026-08-26 22:32:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de registro comunal: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Biohuertos', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Docentes', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-08-18 19:15:13', '2026-08-18 19:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de investigación: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Biohuertos', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Familias', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-10-12 20:02:13', '2026-10-12 20:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de autoevaluación: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Biohuertos', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Familias', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-09-24 16:27:13', '2026-09-24 16:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de salida de campo: Biohuertos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'El descubrimiento de la infancia (Ariès)', NULL, NULL, '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', 'Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf', '0.28', '2026-09-07 02:04:13', '2026-09-07 02:04:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU' AND x.titulo = 'El descubrimiento de la infancia (Ariès)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-09-20 14:13:13', '2026-09-20 14:13:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-14 05:21:13', '2026-10-14 05:21:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-10-20 23:10:13', '2026-10-20 23:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-10-18 13:04:13', '2026-10-18 13:04:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-10-06 11:50:13', '2026-10-06 11:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-10-22 03:47:13', '2026-10-22 03:47:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 10', NULL, NULL, '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C', 'visita12.jpg', '0.92', '2026-10-10 21:27:13', '2026-10-10 21:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C' AND x.titulo = 'Visita intercultural 10');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – público', NULL, NULL, '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd', 'WhatsApp Image 2025-06-09 at 2.32.14 PM (1).jpeg', '0.23', '2026-07-21 12:27:13', '2026-07-21 12:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd' AND x.titulo = 'Danza 2025 – público');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-08-06 15:02:13', '2026-08-06 15:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-09-25 11:31:13', '2026-09-25 11:31:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-10-23 23:24:13', '2026-10-23 23:24:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-08-06 00:23:13', '2026-08-06 00:23:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-10-15 00:51:13', '2026-10-15 00:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-10-09 18:49:13', '2026-10-09 18:49:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 4', NULL, NULL, '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '4.png', '1.04', '2026-09-29 02:11:13', '2026-09-29 02:11:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO' AND x.titulo = 'Feria de Investigación – proyecto 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-09-19 03:08:13', '2026-09-19 03:08:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 2', NULL, NULL, '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '2.png', '0.38', '2026-08-30 13:52:13', '2026-08-30 13:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA' AND x.titulo = 'Segunda feria – experiencia 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-21 09:07:13', '2026-10-21 09:07:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Residuos sólidos y segregación', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Inicial', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-08-01 20:42:13', '2026-08-01 20:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha para dibujar y colorear: Residuos sólidos y segregación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de actividad: Residuos sólidos y segregación', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 1.º y 2.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-07-25 18:40:13', '2026-07-25 18:40:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de actividad: Residuos sólidos y segregación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Residuos sólidos y segregación', 'Tarea para hacer en casa junto a la familia.', 'Docentes', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-11-10 01:37:13', '2026-11-10 01:37:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de trabajo con familias: Residuos sólidos y segregación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Residuos sólidos y segregación', 'Tabla para anotar datos recogidos con las familias.', 'Primaria 3.º y 4.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-11-09 02:41:13', '2026-11-09 02:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de registro comunal: Residuos sólidos y segregación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-10-14 19:19:13', '2026-10-14 19:19:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Concepciones del Currículo Nacional', NULL, NULL, '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', 'Concepciones de Curriculo Nacional PPT.pdf', '1.86', '2026-09-29 12:38:13', '2026-09-29 12:38:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk' AND x.titulo = 'Concepciones del Currículo Nacional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-08-07 16:14:13', '2026-08-07 16:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-10-01 06:36:13', '2026-10-01 06:36:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-09-18 13:33:13', '2026-09-18 13:33:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-10-17 17:06:13', '2026-10-17 17:06:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)', NULL, NULL, '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf', '0.21', '2026-10-29 13:00:13', '2026-10-29 13:00:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2' AND x.titulo = 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad', NULL, NULL, '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', 'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf', '25.37', '2026-10-09 20:22:13', '2026-10-09 20:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm' AND x.titulo = 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-09-03 21:42:13', '2026-09-03 21:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-09-03 04:42:13', '2026-09-03 04:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 9', NULL, NULL, '1-qH4vZUxOkhlUZOOpn23DdLGV5el-Fyt', 'Sin título-9.png', '0.76', '2026-11-09 01:11:13', '2026-11-09 01:11:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-qH4vZUxOkhlUZOOpn23DdLGV5el-Fyt' AND x.titulo = 'Recorrido por la escuela 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 9', NULL, NULL, '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', 'visita11.jpg', '0.81', '2026-07-22 19:34:13', '2026-07-22 19:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU' AND x.titulo = 'Visita intercultural 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-07-21 20:47:13', '2026-07-21 20:47:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-08-15 12:55:13', '2026-08-15 12:55:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-11-09 23:56:13', '2026-11-09 23:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Compostaje y bocashi', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Docentes', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-08-02 23:10:13', '2026-08-02 23:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha para dibujar y colorear: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Compostaje y bocashi', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Secundaria', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-01 12:30:13', '2026-10-01 12:30:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de observación: Compostaje y bocashi', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 3.º y 4.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-09-23 04:17:13', '2026-09-23 04:17:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de observación: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Compostaje y bocashi', 'Tarea para hacer en casa junto a la familia.', 'Primaria 5.º y 6.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-09-18 00:34:13', '2026-09-18 00:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de trabajo con familias: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Compostaje y bocashi', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Secundaria', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-11-08 13:10:13', '2026-11-08 13:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha de investigación: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Compostaje y bocashi', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 5.º y 6.º', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-09-06 10:54:13', '2026-09-06 10:54:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de autoevaluación: Compostaje y bocashi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-08-18 23:16:13', '2026-08-18 23:16:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-10-15 06:30:13', '2026-10-15 06:30:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-09-22 02:27:13', '2026-09-22 02:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-08-02 00:52:13', '2026-08-02 00:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-07-27 21:25:13', '2026-07-27 21:25:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-07-24 09:38:13', '2026-07-24 09:38:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)', NULL, NULL, '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '2024-II-VIII EIB Silabus Electivo VI Enfoques educativos y aprendizaje intercultural.pdf', '0.21', '2026-09-24 22:47:13', '2026-09-24 22:47:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2' AND x.titulo = 'Sílabo: Enfoques educativos y aprendizaje intercultural (EIB)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-09-30 19:15:13', '2026-09-30 19:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-11-08 23:52:13', '2026-11-08 23:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-11-12 11:30:13', '2026-11-12 11:30:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-11-14 08:45:13', '2026-11-14 08:45:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-09-23 14:39:13', '2026-09-23 14:39:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-08-21 16:39:13', '2026-08-21 16:39:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-08-27 07:43:13', '2026-08-27 07:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-07-24 17:23:13', '2026-07-24 17:23:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-07-22 19:03:13', '2026-07-22 19:03:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-08-07 14:02:13', '2026-08-07 14:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Energías sostenibles', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Docentes', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-10-11 19:46:13', '2026-10-11 19:46:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de investigación: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Energías sostenibles', 'Tabla para anotar datos recogidos con las familias.', 'Docentes', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-10-29 15:18:13', '2026-10-29 15:18:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de registro comunal: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Energías sostenibles', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 1.º y 2.º', '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', 'Ficha de Consulta - Biblioteca.pdf', '0.37', '2026-10-06 10:59:13', '2026-10-06 10:59:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR' AND x.titulo = 'Ficha de observación: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Energías sostenibles', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Familias', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-07-22 18:20:13', '2026-07-22 18:20:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de salida de campo: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Energías sostenibles', 'Tarea para hacer en casa junto a la familia.', 'Secundaria', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-10-27 19:46:13', '2026-10-27 19:46:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de trabajo con familias: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Energías sostenibles', 'Actividad lista para imprimir y trabajar en grupo.', 'Secundaria', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-07 15:43:13', '2026-10-07 15:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de actividad: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Energías sostenibles', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Inicial', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-09-09 15:38:13', '2026-09-09 15:38:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Energías sostenibles');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-10-26 04:13:13', '2026-10-26 04:13:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-09-18 06:43:13', '2026-09-18 06:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-10-24 04:04:13', '2026-10-24 04:04:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-08-15 03:08:13', '2026-08-15 03:08:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-11-04 17:51:13', '2026-11-04 17:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-10-06 00:09:13', '2026-10-06 00:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Páginas de consulta académica', NULL, NULL, '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', 'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf', '0.18', '2026-09-28 21:14:13', '2026-09-28 21:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV' AND x.titulo = 'Páginas de consulta académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 7', NULL, NULL, '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', 'Sin título-7.png', '1.13', '2026-10-06 21:18:13', '2026-10-06 21:18:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry' AND x.titulo = 'Recorrido por la escuela 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-09-30 02:56:13', '2026-09-30 02:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-08-14 06:45:13', '2026-08-14 06:45:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-08-03 04:25:13', '2026-08-03 04:25:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-08-28 19:57:13', '2026-08-28 19:57:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-10-21 20:54:13', '2026-10-21 20:54:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-10-04 18:49:13', '2026-10-04 18:49:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-08-13 05:51:13', '2026-08-13 05:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-11-07 10:09:13', '2026-11-07 10:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 6', NULL, NULL, '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu', '6.png', '1.12', '2026-10-02 06:15:13', '2026-10-02 06:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu' AND x.titulo = 'Feria de Investigación – proyecto 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-11-01 14:39:13', '2026-11-01 14:39:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Microorganismos eficaces', 'Tabla para anotar datos recogidos con las familias.', 'Inicial', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-08-23 21:59:13', '2026-08-23 21:59:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de registro comunal: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Microorganismos eficaces', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 5.º y 6.º', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-11-12 16:01:13', '2026-11-12 16:01:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de autoevaluación: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Microorganismos eficaces', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 5.º y 6.º', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-10-25 04:50:13', '2026-10-25 04:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de actividad: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Microorganismos eficaces', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 1.º y 2.º', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-10-07 09:09:13', '2026-10-07 09:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de observación: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Microorganismos eficaces', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Primaria 1.º y 2.º', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-08-29 04:05:13', '2026-08-29 04:05:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de salida de campo: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Microorganismos eficaces', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Inicial', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-09-18 10:22:13', '2026-09-18 10:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de lectura: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Microorganismos eficaces', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Secundaria', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-11-02 21:09:13', '2026-11-02 21:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha de investigación: Microorganismos eficaces');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Enfoques transversales', NULL, NULL, '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', 'Enfoques transversales.pdf', '1.25', '2026-09-28 17:27:13', '2026-09-28 17:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF' AND x.titulo = 'Enfoques transversales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-10-20 14:22:13', '2026-10-20 14:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-09-14 23:08:13', '2026-09-14 23:08:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-09-21 17:43:13', '2026-09-21 17:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-07-29 04:29:13', '2026-07-29 04:29:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-08-11 00:53:13', '2026-08-11 00:53:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-11-17 04:38:13', '2026-11-17 04:38:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 1', NULL, NULL, '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP', 'visita01.jpg', '0.89', '2026-08-25 06:40:13', '2026-08-25 06:40:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP' AND x.titulo = 'Visita intercultural 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-10-15 21:40:13', '2026-10-15 21:40:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-09-05 21:51:13', '2026-09-05 21:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-10-19 06:27:13', '2026-10-19 06:27:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-08-18 07:43:13', '2026-08-18 07:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-09-28 21:11:13', '2026-09-28 21:11:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-10-04 04:26:13', '2026-10-04 04:26:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 6', NULL, NULL, '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu', '6.png', '1.12', '2026-09-05 15:05:13', '2026-09-05 15:05:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu' AND x.titulo = 'Feria de Investigación – proyecto 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-10 07:51:13', '2026-09-10 07:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Captación y uso de agua', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Docentes', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-08-03 07:09:13', '2026-08-03 07:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de lectura: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Captación y uso de agua', 'Tabla para anotar datos recogidos con las familias.', 'Familias', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-08-03 01:28:13', '2026-08-03 01:28:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de registro comunal: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Captación y uso de agua', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 5.º y 6.º', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', 'GUIA 1.pdf', '0.58', '2026-10-23 14:39:13', '2026-10-23 14:39:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha para dibujar y colorear: Captación y uso de agua', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Inicial', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-09-16 12:08:13', '2026-09-16 12:08:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha para dibujar y colorear: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Captación y uso de agua', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 1.º y 2.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-10-10 12:31:13', '2026-10-10 12:31:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de investigación: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Captación y uso de agua', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Secundaria', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-09-19 13:24:13', '2026-09-19 13:24:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de observación: Captación y uso de agua');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-09-20 22:26:13', '2026-09-20 22:26:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-10-22 14:20:13', '2026-10-22 14:20:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-10-13 14:41:13', '2026-10-13 14:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-08-12 00:50:13', '2026-08-12 00:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-30 22:35:13', '2026-10-30 22:35:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-26 19:16:13', '2026-09-26 19:16:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación IX', NULL, NULL, '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy', 'silabo_practica-e-investigacion-IX primaria.pdf', '0.25', '2026-08-30 10:34:13', '2026-08-30 10:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy' AND x.titulo = 'Sílabo: Práctica e investigación IX');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Kurmi Wasi: rondas, asambleas, idiomas y padrinazgo', NULL, NULL, '1s2wcl0pZLg3D1Mwd-xCZTB-dndvn-ctS', 'KurmiWasi.Rondas-Asambleas-Idiomas-Padrinazgo.pdf', '1.84', '2026-08-02 16:07:13', '2026-08-02 16:07:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1s2wcl0pZLg3D1Mwd-xCZTB-dndvn-ctS' AND x.titulo = 'Kurmi Wasi: rondas, asambleas, idiomas y padrinazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-08-30 11:49:13', '2026-08-30 11:49:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 9', NULL, NULL, '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', 'visita11.jpg', '0.81', '2026-10-07 06:36:13', '2026-10-07 06:36:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU' AND x.titulo = 'Visita intercultural 9');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-08-12 23:09:13', '2026-08-12 23:09:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-10-13 12:32:13', '2026-10-13 12:32:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-09-20 09:52:13', '2026-09-20 09:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-09-07 18:57:13', '2026-09-07 18:57:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-04 18:02:13', '2026-10-04 18:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de autoevaluación: Restauración y reforestación', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Familias', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-01 16:49:13', '2026-08-01 16:49:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de autoevaluación: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Restauración y reforestación', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Familias', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-08-02 00:18:13', '2026-08-02 00:18:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de lectura: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Restauración y reforestación', 'Tarea para hacer en casa junto a la familia.', 'Primaria 3.º y 4.º', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', 'Guia de redaccion 1.pdf', '0.18', '2026-11-14 00:29:13', '2026-11-14 00:29:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2' AND x.titulo = 'Ficha de trabajo con familias: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Restauración y reforestación', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Familias', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-09-03 15:10:13', '2026-09-03 15:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha de salida de campo: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Restauración y reforestación', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 5.º y 6.º', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-08 03:22:13', '2026-10-08 03:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de observación: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Restauración y reforestación', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 1.º y 2.º', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-09-01 19:22:13', '2026-09-01 19:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de investigación: Restauración y reforestación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-07-31 15:21:13', '2026-07-31 15:21:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-07-26 17:15:13', '2026-07-26 17:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-10-10 11:26:13', '2026-10-10 11:26:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-09-03 02:30:13', '2026-09-03 02:30:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-09-11 06:35:13', '2026-09-11 06:35:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-08-17 06:44:13', '2026-08-17 06:44:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Páginas de consulta académica', NULL, NULL, '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', 'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf', '0.18', '2026-08-26 13:25:13', '2026-08-26 13:25:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV' AND x.titulo = 'Páginas de consulta académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – presentación', NULL, NULL, '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq', 'WhatsApp Image 2025-06-09 at 10.17.15 AM.jpeg', '0.23', '2026-11-04 05:01:13', '2026-11-04 05:01:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq' AND x.titulo = 'Danza 2025 – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 5', NULL, NULL, '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', 'visita06.jpg', '0.79', '2026-11-02 19:22:13', '2026-11-02 19:22:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB' AND x.titulo = 'Visita intercultural 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-10-15 04:33:13', '2026-10-15 04:33:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-08-24 22:36:13', '2026-08-24 22:36:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-10-23 10:06:13', '2026-10-23 10:06:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-08-28 14:42:13', '2026-08-28 14:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-11-02 10:42:13', '2026-11-02 10:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-08-01 22:31:13', '2026-08-01 22:31:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Tecnologías apropiadas', 'Tarea para hacer en casa junto a la familia.', 'Docentes', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-10-26 22:06:13', '2026-10-26 22:06:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de trabajo con familias: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Tecnologías apropiadas', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 3.º y 4.º', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-09-21 13:52:13', '2026-09-21 13:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de actividad: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Tecnologías apropiadas', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Secundaria', '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', 'Ficha de Consulta - Biblioteca.pdf', '0.37', '2026-11-06 22:52:13', '2026-11-06 22:52:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR' AND x.titulo = 'Ficha de observación: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Tecnologías apropiadas', 'Tabla para anotar datos recogidos con las familias.', 'Primaria 5.º y 6.º', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-11-09 13:19:13', '2026-11-09 13:19:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de registro comunal: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Tecnologías apropiadas', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Familias', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-10-23 00:54:13', '2026-10-23 00:54:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de investigación: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de entrevista a sabias y sabios: Tecnologías apropiadas', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 3.º y 4.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-10-14 00:40:13', '2026-10-14 00:40:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Tecnologías apropiadas', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Primaria 5.º y 6.º', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-09-04 07:05:13', '2026-09-04 07:05:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de lectura: Tecnologías apropiadas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-08-08 13:56:13', '2026-08-08 13:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'El descubrimiento de la infancia (Ariès)', NULL, NULL, '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', 'Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf', '0.28', '2026-10-16 21:14:13', '2026-10-16 21:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU' AND x.titulo = 'El descubrimiento de la infancia (Ariès)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-10-14 20:41:13', '2026-10-14 20:41:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-08-31 17:00:13', '2026-08-31 17:00:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-09-28 08:59:13', '2026-09-28 08:59:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-03 16:57:13', '2026-09-03 16:57:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-08-18 18:35:13', '2026-08-18 18:35:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Raigambre: educación democrática', NULL, NULL, '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1', 'EDHU.Raigambre.EducacionDemocratica.intro.2019.pdf', '0.62', '2026-10-17 18:03:13', '2026-10-17 18:03:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1' AND x.titulo = 'Raigambre: educación democrática');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-08-03 08:44:13', '2026-08-03 08:44:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 6', NULL, NULL, '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', 'visita07.jpg', '0.78', '2026-07-31 08:10:13', '2026-07-31 08:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA' AND x.titulo = 'Visita intercultural 6');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-08-19 21:50:13', '2026-08-19 21:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – ensayo', NULL, NULL, '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op', 'WhatsApp Image 2025-06-08 at 11.02.22 AM.jpeg', '0.19', '2026-08-21 14:05:13', '2026-08-21 14:05:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op' AND x.titulo = 'Danza 2025 – ensayo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-07-22 16:26:13', '2026-07-22 16:26:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Tambores: introducción rítmica', NULL, NULL, '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', 'Tambores Intro.mp3', '0.11', '2026-10-30 19:10:13', '2026-10-30 19:10:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve' AND x.titulo = 'Tambores: introducción rítmica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – experiencia 2', NULL, NULL, '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '2.png', '0.38', '2026-09-04 01:04:13', '2026-09-04 01:04:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA' AND x.titulo = 'Segunda feria – experiencia 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-10-16 10:20:13', '2026-10-16 10:20:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-08-05 10:06:13', '2026-08-05 10:06:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-11-02 12:14:13', '2026-11-02 12:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Crianza de animales menores', 'Tabla para anotar datos recogidos con las familias.', 'Familias', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-09-17 21:43:13', '2026-09-17 21:43:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de registro comunal: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Crianza de animales menores', 'Actividad lista para imprimir y trabajar en grupo.', 'Secundaria', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', 'Ficha3-EscuelaApuTuspin.pdf', '0.15', '2026-11-16 22:14:13', '2026-11-16 22:14:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT' AND x.titulo = 'Ficha de actividad: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Crianza de animales menores', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 5.º y 6.º', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-10-29 12:11:13', '2026-10-29 12:11:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de investigación: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Crianza de animales menores', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 1.º y 2.º', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-08-19 09:33:13', '2026-08-19 09:33:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha para dibujar y colorear: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Crianza de animales menores', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Inicial', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-07-26 22:29:13', '2026-07-26 22:29:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Crianza de animales menores', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 3.º y 4.º', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-08-05 17:12:13', '2026-08-05 17:12:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de autoevaluación: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Crianza de animales menores', 'Tarea para hacer en casa junto a la familia.', 'Primaria 3.º y 4.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-10-18 04:34:13', '2026-10-18 04:34:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha de trabajo con familias: Crianza de animales menores');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-11-02 00:18:13', '2026-11-02 00:18:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-11-01 03:54:13', '2026-11-01 03:54:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-10-24 00:44:13', '2026-10-24 00:44:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-30 08:59:13', '2026-10-30 08:59:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-21 08:59:13', '2026-08-21 08:59:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-10-07 17:15:13', '2026-10-07 17:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-11-14 23:07:13', '2026-11-14 23:07:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-10-25 03:42:13', '2026-10-25 03:42:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Planificación curricular y evaluación formativa', NULL, NULL, '1LdagQSpP3nJ13K91I0xrrHZzwIUkxVOZ', 'Silabo Planificación Curricular y Evaluación formtiva.pdf', '1.14', '2026-09-12 09:35:13', '2026-09-12 09:35:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LdagQSpP3nJ13K91I0xrrHZzwIUkxVOZ' AND x.titulo = 'Sílabo: Planificación curricular y evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – música', NULL, NULL, '1IfZWAHK2EMbYibxpJNNAPV_aFSDsgNIz', 'WhatsApp Image 2025-06-09 at 2.32.14 PM.jpeg', '0.24', '2026-09-25 17:02:13', '2026-09-25 17:02:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1IfZWAHK2EMbYibxpJNNAPV_aFSDsgNIz' AND x.titulo = 'Danza 2025 – música');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-08-15 21:55:13', '2026-08-15 21:55:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-10-16 23:37:13', '2026-10-16 23:37:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-09-18 00:46:13', '2026-09-18 00:46:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 4', NULL, NULL, '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '4.png', '1.04', '2026-08-08 11:37:13', '2026-08-08 11:37:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO' AND x.titulo = 'Feria de Investigación – proyecto 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-10-14 21:25:13', '2026-10-14 21:25:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-11-17 11:56:13', '2026-11-17 11:56:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Semillas nativas', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Inicial', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-11 04:15:13', '2026-10-11 04:15:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de lectura: Semillas nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Semillas nativas', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 5.º y 6.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-08-09 18:51:13', '2026-08-09 18:51:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de investigación: Semillas nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Semillas nativas', 'Tabla para anotar datos recogidos con las familias.', 'Secundaria', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-10-02 21:16:13', '2026-10-02 21:16:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de registro comunal: Semillas nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de trabajo con familias: Semillas nativas', 'Tarea para hacer en casa junto a la familia.', 'Primaria 1.º y 2.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-07-26 23:50:13', '2026-07-26 23:50:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de trabajo con familias: Semillas nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Semillas nativas', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Familias', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-08-19 19:12:13', '2026-08-19 19:12:13'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Semillas nativas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Enfoques transversales', NULL, NULL, '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', 'Enfoques transversales.pdf', '1.25', '2026-10-10 23:32:14', '2026-10-10 23:32:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF' AND x.titulo = 'Enfoques transversales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-07-21 00:22:14', '2026-07-21 00:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'La puntualidad en el Perú', NULL, NULL, '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', 'Puntualidad en Perú.pdf', '0.16', '2026-08-08 11:24:14', '2026-08-08 11:24:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO' AND x.titulo = 'La puntualidad en el Perú');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-09-10 05:02:14', '2026-09-10 05:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-09-24 03:24:14', '2026-09-24 03:24:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-09-02 22:36:14', '2026-09-02 22:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-10-04 08:20:14', '2026-10-04 08:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-10-22 21:44:14', '2026-10-22 21:44:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Bases para una didáctica lúdica e intercultural', NULL, NULL, '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', 'Sílabo Curso Didáctica.pdf', '0.23', '2026-09-06 16:34:14', '2026-09-06 16:34:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ' AND x.titulo = 'Sílabo: Bases para una didáctica lúdica e intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-10-07 09:12:14', '2026-10-07 09:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-08-14 19:26:14', '2026-08-14 19:26:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-07-29 02:39:14', '2026-07-29 02:39:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-09-12 10:41:14', '2026-09-12 10:41:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 8', NULL, NULL, '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', 'visita10.jpg', '0.90', '2026-07-26 04:44:14', '2026-07-26 04:44:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw' AND x.titulo = 'Visita intercultural 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Música para la danza del 20 de noviembre', NULL, NULL, '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', 'Danza 20 de nov 2026.mp3', '5.40', '2026-09-25 11:34:14', '2026-09-25 11:34:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x' AND x.titulo = 'Música para la danza del 20 de noviembre');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-07-27 01:54:14', '2026-07-27 01:54:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-08-22 18:52:14', '2026-08-22 18:52:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-09-05 18:30:14', '2026-09-05 18:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-08-01 16:12:14', '2026-08-01 16:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Cambio climático y comunidad', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Primaria 5.º y 6.º', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-08-20 19:36:14', '2026-08-20 19:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de lectura: Cambio climático y comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Cambio climático y comunidad', 'Tarea para hacer en casa junto a la familia.', 'Docentes', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-11-09 05:15:14', '2026-11-09 05:15:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de trabajo con familias: Cambio climático y comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de observación: Cambio climático y comunidad', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 5.º y 6.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-22 01:25:14', '2026-08-22 01:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de observación: Cambio climático y comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Cambio climático y comunidad', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Familias', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-10-15 04:33:14', '2026-10-15 04:33:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de autoevaluación: Cambio climático y comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Cambio climático y comunidad', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Familias', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-11-04 07:45:14', '2026-11-04 07:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Cambio climático y comunidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'El descubrimiento de la infancia (Ariès)', NULL, NULL, '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', 'Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf', '0.28', '2026-10-26 18:38:14', '2026-10-26 18:38:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU' AND x.titulo = 'El descubrimiento de la infancia (Ariès)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', '¡Sin barreras! Atención a la diversidad', NULL, NULL, '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', 'Texto Taller 2 !Sin Barreras!.pdf', '7.88', '2026-08-18 21:49:14', '2026-08-18 21:49:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76' AND x.titulo = '¡Sin barreras! Atención a la diversidad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-11-16 16:00:14', '2026-11-16 16:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-07-22 06:19:14', '2026-07-22 06:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-11-16 06:09:14', '2026-11-16 06:09:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-08-12 11:36:14', '2026-08-12 11:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-10-07 01:07:14', '2026-10-07 01:07:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-10-14 19:02:14', '2026-10-14 19:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-10-30 19:09:14', '2026-10-30 19:09:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 3', NULL, NULL, '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', 'visita04.jpg', '1.05', '2026-09-28 19:04:14', '2026-09-28 19:04:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU' AND x.titulo = 'Visita intercultural 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-11-17 07:27:14', '2026-11-17 07:27:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-11-01 04:22:14', '2026-11-01 04:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – ensayo', NULL, NULL, '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op', 'WhatsApp Image 2025-06-08 at 11.02.22 AM.jpeg', '0.19', '2026-07-20 03:00:14', '2026-07-20 03:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op' AND x.titulo = 'Danza 2025 – ensayo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-08-17 12:29:14', '2026-08-17 12:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Canción de acompañamiento', NULL, NULL, '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw', 'Cacnion acompanamiento.mp3', '1.14', '2026-10-06 14:57:14', '2026-10-06 14:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw' AND x.titulo = 'Canción de acompañamiento');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-09-03 00:33:14', '2026-09-03 00:33:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 2', NULL, NULL, '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o', '2.png', '1.05', '2026-09-14 11:31:14', '2026-09-14 11:31:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o' AND x.titulo = 'Feria de Investigación – proyecto 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-11-11 04:47:14', '2026-11-11 04:47:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Gestión de riesgos', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Primaria 5.º y 6.º', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-09-12 01:19:14', '2026-09-12 01:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de lectura: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Gestión de riesgos', 'Tabla para anotar datos recogidos con las familias.', 'Familias', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-08-23 09:06:14', '2026-08-23 09:06:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de registro comunal: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Gestión de riesgos', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Inicial', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1ra Sem plantilla Investigacion-I.pdf', '0.48', '2026-09-26 07:46:14', '2026-09-26 07:46:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ' AND x.titulo = 'Ficha de autoevaluación: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Gestión de riesgos', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Inicial', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-08-03 20:40:14', '2026-08-03 20:40:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Gestión de riesgos', 'Actividad lista para imprimir y trabajar en grupo.', 'Inicial', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-07-25 11:19:14', '2026-07-25 11:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de actividad: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de investigación: Gestión de riesgos', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 3.º y 4.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-09-19 11:36:14', '2026-09-19 11:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de investigación: Gestión de riesgos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'El descubrimiento de la infancia (Ariès)', NULL, NULL, '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', 'Lectura Complementaria- Descubrimiento de la Infancia Aries.pdf', '0.28', '2026-07-22 04:55:14', '2026-07-22 04:55:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU' AND x.titulo = 'El descubrimiento de la infancia (Ariès)');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-11-02 23:25:14', '2026-11-02 23:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-09-03 11:13:14', '2026-09-03 11:13:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático y comunidades', NULL, NULL, '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', 'videoplayback (10).mp4', '30.71', '2026-10-05 16:48:14', '2026-10-05 16:48:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v' AND x.titulo = 'Cambio climático y comunidades');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-07 08:59:14', '2026-08-07 08:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-09-24 15:23:14', '2026-09-24 15:23:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-10-08 07:45:14', '2026-10-08 07:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-09-15 21:31:14', '2026-09-15 21:31:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-08-25 17:03:14', '2026-08-25 17:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Proyectos de aprendizaje intercultural', NULL, NULL, '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', 'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf', '0.73', '2026-08-09 07:22:14', '2026-08-09 07:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4' AND x.titulo = 'Proyectos de aprendizaje intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Primaria', NULL, NULL, '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', 'Silabo Curso Investigación I - PRIMARIA.pdf', '0.31', '2026-07-28 17:59:14', '2026-07-28 17:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T' AND x.titulo = 'Sílabo: Investigación I – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 2', NULL, NULL, '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', 'visita03.jpg', '0.97', '2026-09-11 06:58:14', '2026-09-11 06:58:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS' AND x.titulo = 'Visita intercultural 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 4', NULL, NULL, '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', 'Sin título-4.png', '0.77', '2026-10-22 13:05:14', '2026-10-22 13:05:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF' AND x.titulo = 'Recorrido por la escuela 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 7', NULL, NULL, '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', 'visita09.jpg', '0.90', '2026-10-12 07:59:14', '2026-10-12 07:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go' AND x.titulo = 'Visita intercultural 7');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 4', NULL, NULL, '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', 'visita05.jpg', '0.98', '2026-09-13 02:42:14', '2026-09-13 02:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm' AND x.titulo = 'Visita intercultural 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-09-05 03:29:14', '2026-09-05 03:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 3', NULL, NULL, '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '3.png', '1.10', '2026-10-27 23:42:14', '2026-10-27 23:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk' AND x.titulo = 'Feria de Investigación – proyecto 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 5', NULL, NULL, '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '5.png', '1.02', '2026-07-24 21:56:14', '2026-07-24 21:56:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J' AND x.titulo = 'Feria de Investigación – proyecto 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-10-02 22:36:14', '2026-10-02 22:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Ayni y trabajo comunal', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Familias', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', 'Ficha2-ColegioKurmiWasi.pdf', '0.15', '2026-08-20 18:38:14', '2026-08-20 18:38:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL' AND x.titulo = 'Ficha de salida de campo: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Ayni y trabajo comunal', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 3.º y 4.º', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-08-31 03:56:14', '2026-08-31 03:56:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de observación: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de trabajo con familias: Ayni y trabajo comunal', 'Tarea para hacer en casa junto a la familia.', 'Secundaria', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', 'Guia de investigacion 1.pdf', '0.18', '2026-10-24 00:27:14', '2026-10-24 00:27:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh' AND x.titulo = 'Ficha de trabajo con familias: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Ayni y trabajo comunal', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Primaria 3.º y 4.º', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-08-20 14:22:14', '2026-08-20 14:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de lectura: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de autoevaluación: Ayni y trabajo comunal', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 3.º y 4.º', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-11-09 18:26:14', '2026-11-09 18:26:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de autoevaluación: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Ayni y trabajo comunal', 'Tabla para anotar datos recogidos con las familias.', 'Primaria 3.º y 4.º', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-11-13 14:03:14', '2026-11-13 14:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de registro comunal: Ayni y trabajo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Inteligencias múltiples', NULL, NULL, '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', 'Inteligencias Múltiples.pdf', '0.39', '2026-08-08 12:18:14', '2026-08-08 12:18:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua' AND x.titulo = 'Inteligencias múltiples');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-10-19 10:58:14', '2026-10-19 10:58:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-08-16 17:40:14', '2026-08-16 17:40:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Cambio climático explicado', NULL, NULL, '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', 'ANIMACION .mp4', '11.31', '2026-09-30 04:04:14', '2026-09-30 04:04:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC' AND x.titulo = 'Cambio climático explicado');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-08-07 10:27:14', '2026-08-07 10:27:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-08-16 01:32:14', '2026-08-16 01:32:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-19 07:56:14', '2026-09-19 07:56:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-09-27 03:30:14', '2026-09-27 03:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Investigación I – Inicial', NULL, NULL, '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', 'Silabo Curso Investigación I - INICIAL.pdf', '0.55', '2026-11-09 05:57:14', '2026-11-09 05:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr' AND x.titulo = 'Sílabo: Investigación I – Inicial');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-10-22 02:22:14', '2026-10-22 02:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Escuela Apu Tuspin – reportaje El Comercio', NULL, NULL, '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', 'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf', '0.94', '2026-10-12 11:38:14', '2026-10-12 11:38:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W' AND x.titulo = 'Escuela Apu Tuspin – reportaje El Comercio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-11-04 02:40:14', '2026-11-04 02:40:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – inicio', NULL, NULL, '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', 'WhatsApp Image 2025-06-09 at 8.51.24 AM.jpeg', '1.26', '2026-10-29 09:10:14', '2026-10-29 09:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly' AND x.titulo = 'Danza 2025 – inicio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 3', NULL, NULL, '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', 'Sin título-3.png', '0.65', '2026-07-26 08:29:14', '2026-07-26 08:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg' AND x.titulo = 'Recorrido por la escuela 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Danza tradicional – versión 2', NULL, NULL, '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', 'Danza-v2.mp3', '4.55', '2026-09-18 19:10:14', '2026-09-18 19:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1-A69QFQtgPzIhghym7J1AkKiO34iakBV' AND x.titulo = 'Danza tradicional – versión 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación Yachay Kawsaypaq Raymi', NULL, NULL, '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '1.png', '1.03', '2026-08-25 01:37:14', '2026-08-25 01:37:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J' AND x.titulo = 'Feria de Investigación Yachay Kawsaypaq Raymi');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de autoevaluación: Seguridad alimentaria', 'Para que cada estudiante reflexione sobre lo que aprendió.', 'Primaria 3.º y 4.º', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-09-08 18:30:14', '2026-09-08 18:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de autoevaluación: Seguridad alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Seguridad alimentaria', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Primaria 3.º y 4.º', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-11-10 01:04:14', '2026-11-10 01:04:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha de observación: Seguridad alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de salida de campo: Seguridad alimentaria', 'Guía paso a paso para recorrer la comunidad y anotar hallazgos.', 'Inicial', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1ra Sem plantilla INVESTIGACIÓN-INI.pdf', '0.63', '2026-08-12 15:40:14', '2026-08-12 15:40:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo' AND x.titulo = 'Ficha de salida de campo: Seguridad alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Seguridad alimentaria', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Inicial', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-10-25 16:52:14', '2026-10-25 16:52:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de investigación: Seguridad alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Seguridad alimentaria', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 5.º y 6.º', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', 'Guia de investigacion 2.pdf', '1.47', '2026-10-09 05:20:14', '2026-10-09 05:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07' AND x.titulo = 'Ficha para dibujar y colorear: Seguridad alimentaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Perfil de egreso del estudiante', NULL, NULL, '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', 'Perfil del estudiante.pdf', '0.83', '2026-10-06 23:02:14', '2026-10-06 23:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ' AND x.titulo = 'Perfil de egreso del estudiante');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-10-15 22:22:14', '2026-10-15 22:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 3', NULL, NULL, '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', 'MINERIA LA PAMPA 3.mp4', '28.70', '2026-07-22 01:11:14', '2026-07-22 01:11:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH' AND x.titulo = 'Minería en La Pampa – parte 3');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-09-05 17:37:14', '2026-09-05 17:37:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto escolar', NULL, NULL, '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', 'Presentación - Proyecto escolar - Diapositivas modernas, color negro.pptx', '15.25', '2026-09-10 20:30:14', '2026-09-10 20:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1yY3muZka3EaQilnv584GwRO3t5pBAyNz' AND x.titulo = 'Proyecto escolar');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Proyecto productivo comunal', NULL, NULL, '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', 'Presentación proyecto de negocio formas orgánicas profesional azul y beis.pptx', '5.10', '2026-09-21 19:43:14', '2026-09-21 19:43:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ' AND x.titulo = 'Proyecto productivo comunal');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Escuela Apu Tuspin – reportaje El Comercio', NULL, NULL, '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', 'EscuelaApuTuspin.Reportaje.ElComercio-2020-09-21.pdf', '0.94', '2026-11-12 06:35:14', '2026-11-12 06:35:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W' AND x.titulo = 'Escuela Apu Tuspin – reportaje El Comercio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Páginas de consulta académica', NULL, NULL, '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', 'PÁGINAS DE CONSULTA ACADÉMICA (1).pdf', '0.18', '2026-09-23 16:18:14', '2026-09-23 16:18:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV' AND x.titulo = 'Páginas de consulta académica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Práctica e investigación VII', NULL, NULL, '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', 'silabo_practica-e-investigacion-VII primaria.pdf', '0.24', '2026-08-01 05:02:14', '2026-08-01 05:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa' AND x.titulo = 'Sílabo: Práctica e investigación VII');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 2', NULL, NULL, '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', 'Sin título-2.png', '0.89', '2026-10-27 05:13:14', '2026-10-27 05:13:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '187lIOM6POPV6WoMATGQJtugAyiCfmVd0' AND x.titulo = 'Recorrido por la escuela 2');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-08-16 22:06:14', '2026-08-16 22:06:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – comparsa', NULL, NULL, '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', 'WhatsApp Image 2025-06-09 at 12.35.18 PM.jpeg', '0.34', '2026-08-20 06:03:14', '2026-08-20 06:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr' AND x.titulo = 'Danza 2025 – comparsa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Visita intercultural 1', NULL, NULL, '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP', 'visita01.jpg', '0.89', '2026-07-28 13:44:14', '2026-07-28 13:44:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP' AND x.titulo = 'Visita intercultural 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-09-12 02:03:14', '2026-09-12 02:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Grabación del grupo de Bogotá', NULL, NULL, '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', 'Grabacion de grupo Bogota colombia  Limpio.mp3', '14.41', '2026-09-12 11:12:14', '2026-09-12 11:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM' AND x.titulo = 'Grabación del grupo de Bogotá');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Feria de Investigación – proyecto 4', NULL, NULL, '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '4.png', '1.04', '2026-11-09 19:25:14', '2026-11-09 19:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO' AND x.titulo = 'Feria de Investigación – proyecto 4');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'pdf', 'Mapa de escenarios de práctica – Primaria', NULL, NULL, '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', 'Escenarios-Primaria-mapa.pdf', '0.46', '2026-10-13 01:18:14', '2026-10-13 01:18:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV' AND x.titulo = 'Mapa de escenarios de práctica – Primaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-11-02 06:57:14', '2026-11-02 06:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de entrevista a sabias y sabios: Economía solidaria', 'Preguntas para conversar con abuelas, abuelos y sabios de la comunidad.', 'Primaria 1.º y 2.º', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', 'Ficha5-EscuelaPublicaAmaraBerri.pdf', '0.11', '2026-09-25 00:36:14', '2026-09-25 00:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx' AND x.titulo = 'Ficha de entrevista a sabias y sabios: Economía solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Economía solidaria', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Inicial', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1da Sem Plantilla Infancia Concep de infancia.pdf', '0.57', '2026-08-25 06:10:14', '2026-08-25 06:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq' AND x.titulo = 'Ficha de investigación: Economía solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Economía solidaria', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 1.º y 2.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-10-14 08:16:14', '2026-10-14 08:16:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha para dibujar y colorear: Economía solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de actividad: Economía solidaria', 'Actividad lista para imprimir y trabajar en grupo.', 'Primaria 3.º y 4.º', '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', 'Ficha1-ColegioPukllasunchis.pdf', '0.24', '2026-09-06 05:59:14', '2026-09-06 05:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD' AND x.titulo = 'Ficha de actividad: Economía solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de registro comunal: Economía solidaria', 'Tabla para anotar datos recogidos con las familias.', 'Familias', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', 'Ficha4-EscuelaDemocraticaHuamachuco.pdf', '0.21', '2026-11-13 09:10:14', '2026-11-13 09:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3' AND x.titulo = 'Ficha de registro comunal: Economía solidaria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Evaluación formativa', NULL, NULL, '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', 'EVALUACIÓN FORMTIVA.PDF', '0.73', '2026-11-03 10:05:14', '2026-11-03 10:05:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm' AND x.titulo = 'Evaluación formativa');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-08-19 04:54:14', '2026-08-19 04:54:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Spot EESP Pukllasunchis 2025', NULL, NULL, '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', 'Pukllasunchis ｜ EESP.mp4', '19.15', '2026-11-16 00:55:14', '2026-11-16 00:55:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2' AND x.titulo = 'Spot EESP Pukllasunchis 2025');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-11-02 14:25:14', '2026-11-02 14:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-07-31 20:35:14', '2026-07-31 20:35:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Propuesta de proyecto de aula', NULL, NULL, '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', 'Propuesta de Proyecto Scribble Azul.pptx', '5.95', '2026-10-20 01:12:14', '2026-10-20 01:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE' AND x.titulo = 'Propuesta de proyecto de aula');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Proyectos de aprendizaje intercultural', NULL, NULL, '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', 'EscuelaApuTuspin.Libro.Proyectos de Aprendizaje Intercultural.Costilla.K.PRATEC-2018.pdf', '0.73', '2026-11-05 21:22:14', '2026-11-05 21:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4' AND x.titulo = 'Proyectos de aprendizaje intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Visita por El Caracol Inquieto', NULL, NULL, '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', 'EDHU.Visita-por-El-Caracol-inquieto.2016.pdf', '1.45', '2026-09-22 09:24:14', '2026-09-22 09:24:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3' AND x.titulo = 'Visita por El Caracol Inquieto');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-11-06 07:47:14', '2026-11-06 07:47:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 8', NULL, NULL, '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', 'Sin título-8.png', '0.95', '2026-11-12 02:00:14', '2026-11-12 02:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB' AND x.titulo = 'Recorrido por la escuela 8');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 5', NULL, NULL, '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', 'Sin título-5.png', '0.78', '2026-08-29 15:01:14', '2026-08-29 15:01:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT' AND x.titulo = 'Recorrido por la escuela 5');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Relato: la princesa Cocora', NULL, NULL, '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', 'PRINCESA COCORA  Limpio.mp3', '5.41', '2026-11-11 15:55:14', '2026-11-11 15:55:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN' AND x.titulo = 'Relato: la princesa Cocora');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'audio', 'audio', 'Sonido del tambor', NULL, NULL, '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', 'Tambor sonido.mp3', '0.74', '2026-10-08 20:50:14', '2026-10-08 20:50:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md' AND x.titulo = 'Sonido del tambor');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-10-02 04:30:14', '2026-10-02 04:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Segunda feria – presentación', NULL, NULL, '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1.png', '0.34', '2026-09-13 00:21:14', '2026-09-13 00:21:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ' AND x.titulo = 'Segunda feria – presentación');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Entrevista: intercambio con Colombia', NULL, NULL, '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE', 'min-chico.png', '1.00', '2026-07-29 08:23:14', '2026-07-29 08:23:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE' AND x.titulo = 'Entrevista: intercambio con Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-28 22:43:14', '2026-09-28 22:43:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa del local EESP Pukllasunchis', NULL, NULL, '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', 'Mapa Puklla1.png', '2.78', '2026-09-21 07:07:14', '2026-09-21 07:07:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz' AND x.titulo = 'Mapa del local EESP Pukllasunchis');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de lectura: Juventud y liderazgo', 'Preguntas para comprender y conversar sobre el texto en clase.', 'Primaria 3.º y 4.º', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '2nda Sem plantilla INVESTIGACIÓN-INI.pdf', '0.64', '2026-08-10 22:12:14', '2026-08-10 22:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly' AND x.titulo = 'Ficha de lectura: Juventud y liderazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'doc', 'Ficha de registro comunal: Juventud y liderazgo', 'Tabla para anotar datos recogidos con las familias.', 'Inicial', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1. Propuesta.docx', '0.02', '2026-08-21 04:53:14', '2026-08-21 04:53:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn' AND x.titulo = 'Ficha de registro comunal: Juventud y liderazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de observación: Juventud y liderazgo', 'Para registrar lo que se ve, se escucha y se siente durante la actividad.', 'Familias', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', 'Guia-de-redaccion.pdf', '1.43', '2026-10-04 22:46:14', '2026-10-04 22:46:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI' AND x.titulo = 'Ficha de observación: Juventud y liderazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha de investigación: Juventud y liderazgo', 'Ruta para plantear una pregunta, buscar respuestas y compartirlas.', 'Primaria 1.º y 2.º', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', 'Guia-de-Investigacion.pdf', '0.26', '2026-09-22 05:17:14', '2026-09-22 05:17:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p' AND x.titulo = 'Ficha de investigación: Juventud y liderazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'ficha', 'pdf', 'Ficha para dibujar y colorear: Juventud y liderazgo', 'Para los más pequeños: expresar lo aprendido con dibujos.', 'Primaria 5.º y 6.º', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', 'Guia-de-Redaccion 2.pdf', '1.48', '2026-09-12 03:22:14', '2026-09-12 03:22:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt' AND x.titulo = 'Ficha para dibujar y colorear: Juventud y liderazgo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Agricultura y cosmovisión andina', NULL, NULL, '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', 'Lectura Taller Agricultura cosmovisión completo.pdf', '6.86', '2026-11-05 19:52:14', '2026-11-05 19:52:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF' AND x.titulo = 'Agricultura y cosmovisión andina');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Componentes curriculares', NULL, NULL, '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', 'COMPONENTES CURRICULARES.pdf', '2.11', '2026-07-28 07:10:14', '2026-07-28 07:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ' AND x.titulo = 'Componentes curriculares');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'teoria', 'pdf', 'Concepciones del Currículo Nacional', NULL, NULL, '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', 'Concepciones de Curriculo Nacional PPT.pdf', '1.86', '2026-11-03 02:14:14', '2026-11-03 02:14:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk' AND x.titulo = 'Concepciones del Currículo Nacional');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Danza 2025 en video', NULL, NULL, '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', 'WhatsApp Video 2025-06-09 at 10.16.42 AM.mp4', '17.97', '2026-08-03 04:42:14', '2026-08-03 04:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ' AND x.titulo = 'Danza 2025 en video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Animación de introducción', NULL, NULL, '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', 'Intro-animacion.mp4', '3.11', '2026-09-12 11:10:14', '2026-09-12 11:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y' AND x.titulo = 'Animación de introducción');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'video', 'video', 'Minería en La Pampa – parte 1', NULL, NULL, '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', 'MINERIA LA PAMPA 1.mp4', '34.72', '2026-09-14 03:36:14', '2026-09-14 03:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q' AND x.titulo = 'Minería en La Pampa – parte 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Portafolio de trabajos', NULL, NULL, '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', 'Presentación Porfolio arquitecto elegante minimal azul beige.pptx', '11.10', '2026-09-05 10:41:14', '2026-09-05 10:41:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb' AND x.titulo = 'Portafolio de trabajos');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'presentacion', 'doc', 'Líneas de tiempo e infografías', NULL, NULL, '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', 'Presentación de Gráficos Visuales Líneas de Tiempo Profesional Infográfica Multicolor.pptx', '0.54', '2026-09-02 13:15:14', '2026-09-02 13:15:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa' AND x.titulo = 'Líneas de tiempo e infografías');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad', NULL, NULL, '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', 'Pukllasunchis_Colegio.una_experiencia_intercultural_en_ciudad.2009.pdf', '25.37', '2026-09-13 17:17:14', '2026-09-13 17:17:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm' AND x.titulo = 'Colegio Pukllasunchis: una experiencia intercultural en la ciudad');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'bibliografia', 'pdf', 'Sílabo: Bases para una didáctica lúdica e intercultural', NULL, NULL, '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', 'Sílabo Curso Didáctica.pdf', '0.23', '2026-10-19 15:38:14', '2026-10-19 15:38:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ' AND x.titulo = 'Sílabo: Bases para una didáctica lúdica e intercultural');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – ensayo', NULL, NULL, '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op', 'WhatsApp Image 2025-06-08 at 11.02.22 AM.jpeg', '0.19', '2026-08-22 22:21:14', '2026-08-22 22:21:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op' AND x.titulo = 'Danza 2025 – ensayo');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Danza 2025 – vestuario', NULL, NULL, '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', 'WhatsApp Image 2025-06-08 at 11.02.22 AM (1).jpeg', '0.20', '2026-09-22 15:09:14', '2026-09-22 15:09:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq' AND x.titulo = 'Danza 2025 – vestuario');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'galeria', 'imagen', 'Recorrido por la escuela 1', NULL, NULL, '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', 'Sin título-1.png', '0.56', '2026-10-26 15:26:14', '2026-10-26 15:26:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV' AND x.titulo = 'Recorrido por la escuela 1');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'imagen', 'Visita de estudiantes de Colombia', NULL, NULL, '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', 'chicas-01.jpg', '0.16', '2026-08-02 01:28:14', '2026-08-02 01:28:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1fl8DNregGurDfMLvo081B5EL-CzsCGaj' AND x.titulo = 'Visita de estudiantes de Colombia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'experiencia', 'pdf', 'Proyecto: la esquila de ovejas', NULL, NULL, '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', 'EscuelaApuTuspin.Proyecto.Esquila-de-ovejas.Collage-Adivinanza.pdf', '1.37', '2026-08-24 16:39:14', '2026-08-24 16:39:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP' AND x.titulo = 'Proyecto: la esquila de ovejas');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada del 23 de junio', NULL, NULL, '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', 'Mapa-jornada-23-jun.jpg', '0.39', '2026-10-29 14:32:14', '2026-10-29 14:32:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR' AND x.titulo = 'Mapa de la jornada del 23 de junio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_archivos` (`kawsay_tema_id`, `tipo_contenido`, `tipo`, `titulo`, `descripcion`, `nivel`, `drive_id`, `nombre_original`, `peso_mb`, `created_at`, `updated_at`)
SELECT t.id, 'mapa', 'imagen', 'Mapa de la jornada', NULL, NULL, '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', 'Mapa-puklla-jornada.jpg', '0.38', '2026-09-26 10:59:14', '2026-09-26 10:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_archivos` x WHERE x.kawsay_tema_id = t.id AND x.drive_id = '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb' AND x.titulo = 'Mapa de la jornada');

-- 3) Comentarios de prueba
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Rosa Quispe', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-11-03 17:47:14', '2026-11-03 17:47:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Rosa Quispe' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Sería bueno tener este contenido también en quechua.', '2026-11-07 13:30:14', '2026-11-07 13:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Nélida Sutta', 'Lo trabajamos con las familias y fue una experiencia linda.', '2026-11-06 05:00:14', '2026-11-06 05:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Nélida Sutta' AND x.comentario = 'Lo trabajamos con las familias y fue una experiencia linda.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Sulpayki por compartir estos saberes.', '2026-10-25 02:32:14', '2026-10-25 02:32:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'agua-y-puquios'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-09-24 12:44:14', '2026-09-24 12:44:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-22 12:00:14', '2026-10-22 12:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'suelos-vivos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Sería bueno tener este contenido también en quechua.', '2026-11-01 19:27:14', '2026-11-01 19:27:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-09-30 16:06:14', '2026-09-30 16:06:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-30 19:42:14', '2026-09-30 19:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Lo trabajamos con las familias y fue una experiencia linda.', '2026-10-03 17:33:14', '2026-10-03 17:33:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Lo trabajamos con las familias y fue una experiencia linda.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-11-05 22:15:14', '2026-11-05 22:15:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'flora-nativa'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-09-29 05:45:14', '2026-09-29 05:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'fauna-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Sería bueno tener este contenido también en quechua.', '2026-11-05 10:25:14', '2026-11-05 10:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-10-29 00:48:14', '2026-10-29 00:48:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-11-12 23:48:14', '2026-11-12 23:48:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'apus-y-paisaje-sagrado'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-09-30 11:33:14', '2026-09-30 11:33:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-10-31 17:45:14', '2026-10-31 17:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-16 08:33:14', '2026-10-16 08:33:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'cuencas-y-microcuencas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Sulpayki por compartir estos saberes.', '2026-10-11 08:24:14', '2026-10-11 08:24:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-19 15:39:14', '2026-09-19 15:39:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Nélida Sutta', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-09-25 16:01:14', '2026-09-25 16:01:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Nélida Sutta' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-10-22 17:54:14', '2026-10-22 17:54:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'territorio-vivo' AND t.slug = 'calendario-agricola'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Sulpayki por compartir estos saberes.', '2026-10-18 06:16:14', '2026-10-18 06:16:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.', '2026-10-13 03:02:14', '2026-10-13 03:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-09-30 02:42:14', '2026-09-30 02:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Edwin Puma', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-09-26 00:00:14', '2026-09-26 00:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'musica-y-danzas-tradicionales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Edwin Puma' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-10-12 14:28:14', '2026-10-12 14:28:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'textileria-andina'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Lo trabajamos con las familias y fue una experiencia linda.', '2026-11-03 15:43:14', '2026-11-03 15:43:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Lo trabajamos con las familias y fue una experiencia linda.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-10 14:12:14', '2026-10-10 14:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-09-30 22:55:14', '2026-09-30 22:55:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Edwin Puma', 'Sulpayki por compartir estos saberes.', '2026-10-31 11:19:14', '2026-10-31 11:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Edwin Puma' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-10-06 11:18:14', '2026-10-06 11:18:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'gastronomia-local'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.', '2026-10-29 11:51:14', '2026-10-29 11:51:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-10-27 09:48:14', '2026-10-27 09:48:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-09-21 14:58:14', '2026-09-21 14:58:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Lo trabajamos con las familias y fue una experiencia linda.', '2026-11-07 15:20:14', '2026-11-07 15:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Lo trabajamos con las familias y fue una experiencia linda.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Sería bueno tener este contenido también en quechua.', '2026-11-15 05:57:14', '2026-11-15 05:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'lengua-quechua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-24 11:06:14', '2026-09-24 11:06:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Edwin Puma', 'Sería bueno tener este contenido también en quechua.', '2026-10-14 04:20:14', '2026-10-14 04:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Edwin Puma' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-10-16 01:30:14', '2026-10-16 01:30:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-10-14 09:07:14', '2026-10-14 09:07:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', 'Sulpayki por compartir estos saberes.', '2026-11-16 19:01:14', '2026-11-16 19:01:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'fiestas-y-rituales'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Nélida Sutta', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-10-13 14:39:14', '2026-10-13 14:39:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Nélida Sutta' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-10-17 14:29:14', '2026-10-17 14:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-25 01:42:14', '2026-10-25 01:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-10-26 18:45:14', '2026-10-26 18:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Sería bueno tener este contenido también en quechua.', '2026-11-06 18:10:14', '2026-11-06 18:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'medicina-tradicional'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-31 04:39:14', '2026-10-31 04:39:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-10-26 13:42:14', '2026-10-26 13:42:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-10-29 04:48:14', '2026-10-29 04:48:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'cuentos-y-mitos-andinos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-10-17 10:59:14', '2026-10-17 10:59:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Nélida Sutta', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-10-29 07:13:14', '2026-10-29 07:13:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Nélida Sutta' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Rosa Quispe', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-10 05:35:14', '2026-10-10 05:35:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Rosa Quispe' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Sulpayki por compartir estos saberes.', '2026-10-31 23:46:14', '2026-10-31 23:46:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'expresion-biocultural' AND t.slug = 'ceramica-y-arte-popular'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.', '2026-10-27 14:20:14', '2026-10-27 14:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-09-28 12:49:14', '2026-09-28 12:49:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'biohuertos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-29 19:45:14', '2026-09-29 19:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'residuos-solidos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-10-13 19:29:14', '2026-10-13 19:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'compostaje-bocashi'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Sería bueno tener este contenido también en quechua.', '2026-10-15 22:27:14', '2026-10-15 22:27:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'energias-sostenibles'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-30 04:49:14', '2026-09-30 04:49:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-09-30 16:13:14', '2026-09-30 16:13:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-11-15 06:57:14', '2026-11-15 06:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'microorganismos-eficaces'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Sería bueno tener este contenido también en quechua.', '2026-10-19 12:50:14', '2026-10-19 12:50:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Rosa Quispe', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-09-28 06:41:14', '2026-09-28 06:41:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Rosa Quispe' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-10-17 03:58:14', '2026-10-17 03:58:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Lo trabajamos con las familias y fue una experiencia linda.', '2026-10-04 06:45:14', '2026-10-04 06:45:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Lo trabajamos con las familias y fue una experiencia linda.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-09-28 10:41:14', '2026-09-28 10:41:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'captacion-agua'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-10-12 20:31:14', '2026-10-12 20:31:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Sería bueno tener este contenido también en quechua.', '2026-09-30 12:05:14', '2026-09-30 12:05:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Rosa Quispe', 'Sulpayki por compartir estos saberes.', '2026-11-06 12:17:14', '2026-11-06 12:17:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'restauracion-reforestacion'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Rosa Quispe' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-10-20 17:10:14', '2026-10-20 17:10:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-30 10:14:14', '2026-10-30 10:14:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-09-29 22:19:14', '2026-09-29 22:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Edwin Puma', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-11-04 03:20:14', '2026-11-04 03:20:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'tecnologias-apropiadas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Edwin Puma' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-10-03 08:00:14', '2026-10-03 08:00:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-09-29 00:18:14', '2026-09-29 00:18:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.', '2026-11-06 23:56:14', '2026-11-06 23:56:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'crianza-de-animales-menores'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Sería bueno tener este contenido también en quechua.', '2026-09-21 08:21:14', '2026-09-21 08:21:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-11-17 14:15:14', '2026-11-17 14:15:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-10-11 05:15:14', '2026-10-11 05:15:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Nélida Sutta', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-10-14 12:16:14', '2026-10-14 12:16:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Nélida Sutta' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Edwin Puma', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-10-10 11:50:14', '2026-10-10 11:50:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'gestion-sostenible' AND t.slug = 'semillas-nativas'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Edwin Puma' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-09-17 21:29:14', '2026-09-17 21:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Muy buen material, lo usamos en clase y los niños participaron un montón.', '2026-09-28 18:08:14', '2026-09-28 18:08:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Muy buen material, lo usamos en clase y los niños participaron un montón.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Las fotos muestran muy bien el proceso, se entiende todo.', '2026-11-09 14:29:14', '2026-11-09 14:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'cambio-climatico-y-comunidad'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Las fotos muestran muy bien el proceso, se entiende todo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Familia Choque', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-10-24 21:55:14', '2026-10-24 21:55:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'gestion-de-riesgos'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Familia Choque' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-10-07 15:01:14', '2026-10-07 15:01:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Juan Mamani', 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.', '2026-11-12 11:19:14', '2026-11-12 11:19:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'ayni-y-trabajo-comunal'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Juan Mamani' AND x.comentario = 'Me gustó mucho el video, lo compartí con otros docentes de la UGEL.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-11-08 09:03:14', '2026-11-08 09:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Rosa Quispe', 'Sulpayki por compartir estos saberes.', '2026-11-16 08:53:14', '2026-11-16 08:53:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Rosa Quispe' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Marisol Condori', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-09-28 00:02:14', '2026-09-28 00:02:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Marisol Condori' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Ana Paucar', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-10-05 18:12:14', '2026-10-05 18:12:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'seguridad-alimentaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Ana Paucar' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Wilber Turpo', 'Sulpayki por compartir estos saberes.', '2026-10-14 02:57:14', '2026-10-14 02:57:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Wilber Turpo' AND x.comentario = 'Sulpayki por compartir estos saberes.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', '¿Podrían subir más fichas para primaria? Están muy bonitas.', '2026-10-04 20:36:14', '2026-10-04 20:36:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = '¿Podrían subir más fichas para primaria? Están muy bonitas.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Hugo Ttito', 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?', '2026-11-09 15:29:14', '2026-11-09 15:29:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Hugo Ttito' AND x.comentario = 'Tengo una duda sobre la teoría, ¿hay bibliografía adicional?');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Docente de 4.º grado', 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.', '2026-10-21 23:34:14', '2026-10-21 23:34:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'economia-solidaria'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Docente de 4.º grado' AND x.comentario = 'Gracias por compartir, me sirvió para preparar mi sesión de la semana.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Grupo de 5.º B', 'Aplicamos la ficha en la salida de campo, funcionó perfecto.', '2026-11-01 06:05:14', '2026-11-01 06:05:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Grupo de 5.º B' AND x.comentario = 'Aplicamos la ficha en la salida de campo, funcionó perfecto.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Carlos Ccori', 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.', '2026-10-28 07:03:14', '2026-10-28 07:03:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Carlos Ccori' AND x.comentario = 'Nuestros estudiantes hicieron su propio mapa parlante a partir de este ejemplo.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Prof. Lucía Huamán', 'Sería bueno tener este contenido también en quechua.', '2026-10-21 23:54:14', '2026-10-21 23:54:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Prof. Lucía Huamán' AND x.comentario = 'Sería bueno tener este contenido también en quechua.');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` (`kawsay_tema_id`, `nombre`, `comentario`, `created_at`, `updated_at`)
SELECT t.id, 'Sonia Apaza', 'Excelente iniciativa del colegio, felicitaciones al equipo.', '2026-10-03 17:25:14', '2026-10-03 17:25:14'
FROM `db2k9t2tr5p3zg`.`kawsay_temas` t JOIN `db2k9t2tr5p3zg`.`kawsay_areas` a ON a.id = t.kawsay_area_id
WHERE a.slug = 'resiliencia-socioecologica' AND t.slug = 'juventud-y-liderazgo'
  AND NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_tema_comentarios` x WHERE x.kawsay_tema_id = t.id AND x.nombre = 'Sonia Apaza' AND x.comentario = 'Excelente iniciativa del colegio, felicitaciones al equipo.');

-- Verificación: archivos de prueba por formato
SELECT tipo_contenido, COUNT(*) AS total FROM `db2k9t2tr5p3zg`.`kawsay_archivos` WHERE drive_id IN ('1NWzC2ecwU1j12KQQsduOvcMODH_jDDCD', '1uo0ykXvwOhMeJlOts38lfsGpHrLgEmWL', '1J6zRVN4ZfUjdpXvPHskMNaip3PKmwFgT', '1KVuFY1ya9PaJ8jdJWEwgZOpvXMyu4tP3', '1ZSHchqX6_m7HiCGLuf7TbkXCtWGonhzx', '1RHy7b6AiRvqbecIhKFuGY8EgPNP5hQ56', '1eRA43kQnbnIHbMXE6vm_VZ4M0B1wr9bZ', '1yshTmiYJBjF3ThWppseO_hm1nQXXyCZo', '1JG3SruY_r3S3YXq8jfo-diq4TXaImFly', '18VPlwBbV1PCxwn1NMaMY6FfNg1SlF0Xq', '1tfdooz_w8h3MR-nWtIBdyApNBbad4QHh', '1rZ9CHJSYEXVwTuRIoQ3kF9Ut3Dhn7o1p', '1idNyC2OJhnJqmDNHSD8VK6vxo5qZp2FI', '1-p8F_g5KRamVjvyVOsAaNm0irbBY0eua', '1PyHv4umINYb7kXx_Wvq8aOCEqHm3u6uJ', '1S6SH4MINjJAH3GWbPUE6jGj8H6aNWcrk', '19qIYP_59KMjvO04GI-IAQ6oP1QbWBqLF', '1mlr9CtE8Z9pK0XZyf9LwCPC6rwm9EyQm', '1q2XeZh-3IaPuTZd-GGlvA3n3pxnlElzZ', '1MhwRKe1ZNbLNKfmZXmfj6_pEuTj29naU', '143-d_W6W54mFvGD50j-Lng4T52JaHRPN', '1llNV9UJQezVkCX78mnJ-5J2JLjoVE1hF', '1yziG8B3y0F-xmEFe_uLdENkolKsDjS76', '1szwbyMVy_Q7MFjEaJlYPhKUsccB3HevO', '1i5cARQ0oz1QY-PZ1SPCgVhM5RKpqeeYm', '1rxT0zZ926SrIYDd3gh6UUvsW5xa6VwZ4', '1z2XkjWfCQEVvwMSGicp_G00z9jJC4ey5', '1FjjB5f9_h4lClbZhIR6FzWgLw1FqRK9r', '1z60tddYbg-Et6ZdmxhjpE3Y2Mp6T3dV1', '1wQT7bLqAIoC46mLHQIoSvZQdKQcwLTC3', '1s2wcl0pZLg3D1Mwd-xCZTB-dndvn-ctS', '1AaXCakOmcL74Zv-IOqr-XYKS04DVku7W', '1GOECQfMhZ0pD5xP4cCaylDaESxT6K0nV', '1sso8pU7WSC1wrjH_mof3g2FieVOo6GIQ', '1z1cuZCdNzB2h5hV5DThhFXAHi07wOY8T', '1r6YfLixkrCcGvBK-2wTE70Q1ZO_ZbHUr', '1LdagQSpP3nJ13K91I0xrrHZzwIUkxVOZ', '177UO55GEFCoBQLTF6RzQdVVDpfMlDPw2', '1KjfjxPEkUWiVGKSTCk6mDuD4tC4gtEVa', '1VSqkxdWu-i3bmfivveOYyFTy8pRvFZHy', '1yY3muZka3EaQilnv584GwRO3t5pBAyNz', '11u8xNSZ_2HvHoW3KnikD-i1hcCX0hmsa', '1JDTk5FvqOv962PA7QR57EYyl8f4cYrsb', '1X4XQZ5E-5dtEFDPaRZSe3RlMec_nAMjZ', '1S19mOtrfaGiP74tIETQGAiBJ7ZaDguQE', '19AJJ3GP8bmcx67yrSDUIiQGsWOmmv6WP', '1B3XPCSTYq53KJOTbaN1VLgl11CEEd38J', '10OA1HfmFe5O3c0pIufcwtzTHvU777x5o', '1Ev_7fkHq9JlUEgMZHzrIzlQgI97jl0fk', '1ih82Gan-UjzPGyYjCeVQsgE4fvnqjncO', '1wVMaNTcKcQdJOC6Ptvie9pU9CnpmTB-J', '1SNi3iZ8tVgT6bT_MRXOq9jMSFRxqobzu', '1A6RZsDEuD0P1ubgvmhNRlHgCc9HxOSiJ', '1_uK3ippUohIh3a88g3rYxsyLjCn5BXMA', '1b25_rPacCw0ZM0hOzCHgw5p9LE300dX2', '1TcIZc_5Exr8LjRvo_BEwDvRf7oF4vNR-', '1fl8DNregGurDfMLvo081B5EL-CzsCGaj', '13v9qfD_BRamTSriCHHnOOsdNo2O4gjYE', '1FqhmXr4Sgnh9_kXckvyy6LglSwWSz7aP', '1HYBVDXXvBbEqsFdcumrYGpdv_J8lZGAS', '1MhJ3DoRFyiRI5h-pkSpXjoaR3gngF-GU', '19YcxqlLPZjHpAHZPZ_8DB834wVFT4GCm', '1Ho7Ynt3t5g5wCAQ7BqA8DsybbDgWmeCB', '1Hs2oN7RwBXW09-MoIJa7jnwTIFwFmBSA', '1nzwOrCKvLunu4hRFOb01iEMSa3C1j5Go', '1_MiDg4DbNOxXEPZEFPWZu_q6_OuqgxTw', '1XVmbHv-rYCzxCRVX_sZhc45scYMR-_pU', '1J7PGfbipuWeFNP6GtsrJEmoUr14QMi9C', '1ZDxollVHfVXe418l5Z56rkSTv2CBQWEV', '187lIOM6POPV6WoMATGQJtugAyiCfmVd0', '1lqxaco3UWeZY5Sfso0PgICKUgCM9MRAg', '1hUkUm5CJGrAwjkO6KT26pjd2refQjfUF', '1PFqADXd2nM3v2B2hplje_1kscvQEpDLT', '1f_6fYBRa39zT-VYeoN69fwqtQ_O8I3-g', '15V1l_hMWdCdUFcX2dfoMw7B4bOo735Ry', '1LNf4sU2U_y0MY1Zd5BtXh9vRXb2-KDuB', '1-qH4vZUxOkhlUZOOpn23DdLGV5el-Fyt', '1ccIJ-O0GiNTnlA3x64bjvRckgpje77op', '1SUMzzQOMinrYlZxHVZ59zZQA0FPLznEq', '1IyrH4lat58kYNUyAAeQmqCFjz0C8uEBq', '1EaS7nQ5KfakwgRsNaaZkJM3-rNFQR0Gr', '1IfZWAHK2EMbYibxpJNNAPV_aFSDsgNIz', '15p-LC0QsnDNuZdxq1gNi4RO7pvZcdcVd', '1PVJ5SWguJ8okl3WKuva17iiZjVkFvqly', '16SW41K4ggZfaOYLFjpsJxLbc3puvaDAz', '1P0aDZ4Mz52BzX--3iyANd5xgOyb3RAsb', '1v_X1R_nmRgw4537rL1Kis9JmQ1sOiwnR', '15FoRqGVQnkcWyZ2QbRxSE3U1wv8Kb3uV', '1KGlYeX1eaoQVZzRlUgH96R4dFqkZlE8y', '1ytQC-riUEsSDLOepOkibJsa5YRqNYbiC', '12fIDmIbsbCcxMDqrDHhpRvAJEb1EXs-v', '19phnnVu0HJeLNrMJI_ZmWtx_OK4v8P_Q', '11ONsvo2H3e-WgvbZFHZ5OfK0anK9GXiH', '1pygwUJX0DUVoFoiSL9vAGjoCEhdGtyuQ', '1O1mLeLml53kG1uV5GUaXFuD5IFnMc6d2', '1sA9G0aZnCeaRWQj-6QgHD1U3dnECEU07', '1aEQtJ1vjeEc-K3wDMykLhRn2gyd8RNr2', '1tV-EwypZYxAwz6Wpx0rFK263p5jMApxt', '1rGi1At0ZR_NAdNRqtpG-BAo_M512mSRR', '13WP_uZnuYfnD-Lg5y8T6j81ZQkgTk0gn', '1hIjTm8YmAZmwUXEFKA_x2n2jIzCmVb6x', '1-A69QFQtgPzIhghym7J1AkKiO34iakBV', '1QCnDLRXnWAA3kY5r6nbg4hG5JOMmdnve', '1_66ERAfZlMJN7NQBJG4emv-U4TZBJ2Md', '1M0EPykG5qQ2wj_ehByOh7EPDvgXC6uiN', '18PsP4_sDztAOpM5eiTD3QhC5Kd5sw2qM', '12HRGgsRakY9DOGF-UEDsEwoVnKQ5rtiw') GROUP BY tipo_contenido;
