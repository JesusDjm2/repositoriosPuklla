-- ═══════════════════════════════════════════════════════════════════════════
-- Kawsay: tabla kawsay_formatos para administrar los íconos y estilos de los
-- materiales en la vista de temas.
-- Equivale a la migración:
--   2026_12_02_000002_create_kawsay_formatos_table
-- Se puede ejecutar más de una vez.
-- ═══════════════════════════════════════════════════════════════════════════

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `db2k9t2tr5p3zg`.`kawsay_formatos` (
    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
    `slug` varchar(40) NOT NULL,
    `nombre` varchar(80) NOT NULL,
    `nombre_corto` varchar(40) NOT NULL,
    `icono_fa` varchar(60) NOT NULL DEFAULT 'fa-file',
    `imagen` varchar(255) NULL DEFAULT NULL,
    `color` varchar(7) NOT NULL DEFAULT '#6e7d1e',
    `orden` int unsigned NOT NULL DEFAULT 0,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `kawsay_formatos_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'ficha', 'Fichas', 'Fichas', 'fa-clipboard-list', 'img/kawsay/formatos/ficha.png', '#c2410c', 0, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'ficha');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'teoria', 'Teoría', 'Teoría', 'fa-book-open', 'img/kawsay/formatos/teoria.png', '#6d28d9', 1, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'teoria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'video', 'Videos', 'Videos', 'fa-play-circle', 'img/kawsay/formatos/video.png', '#dc2626', 2, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'video');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'presentacion', 'Presentaciones (PPT)', 'Presentaciones', 'fa-desktop', 'img/kawsay/formatos/presentacion.png', '#b45309', 3, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'presentacion');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'bibliografia', 'Bibliografía', 'Bibliografía', 'fa-book', 'img/kawsay/formatos/bibliografia.png', '#0f766e', 4, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'bibliografia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'galeria', 'Galería fotográfica', 'Galería', 'fa-camera', 'img/kawsay/formatos/galeria.png', '#db2777', 5, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'galeria');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'audio', 'Audios y testimonios', 'Audios', 'fa-headphones', 'img/kawsay/formatos/audio.png', '#2563eb', 6, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'audio');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'experiencia', 'Experiencias', 'Experiencias', 'fa-comments', 'img/kawsay/formatos/experiencia.png', '#15803d', 7, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'experiencia');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_formatos` (`slug`, `nombre`, `nombre_corto`, `icono_fa`, `imagen`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'mapa', 'Mapas', 'Mapas', 'fa-map-marker-alt', 'img/kawsay/formatos/mapa.png', '#0e7490', 8, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_formatos` WHERE `slug` = 'mapa');

INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_12_02_000002_create_kawsay_formatos_table', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (
    SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations`
    WHERE `migration` = '2026_12_02_000002_create_kawsay_formatos_table'
);

SELECT `slug`, `nombre_corto`, `color`, `orden` FROM `db2k9t2tr5p3zg`.`kawsay_formatos` ORDER BY `orden`;
