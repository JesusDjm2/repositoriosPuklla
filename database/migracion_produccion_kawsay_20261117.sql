-- ═══════════════════════════════════════════════════════════════════════════
-- Kawsay: contador de descargas y MATERIAS de las fichas (con color, varias por ficha).
-- Equivale a las migraciones:
--   2026_11_17_000001_add_materia_descargas_to_kawsay_archivos
--   2026_11_17_000002_create_kawsay_materias_table
-- Sin procedimientos y con el nombre de la base en cada sentencia (funciona con
-- cualquier base activa en phpMyAdmin). Se puede ejecutar más de una vez.
-- El código tolera que esto aún no exista: sin estas tablas no se muestran el
-- filtro por materia, los puntos de color ni el contador de descargas.
-- ═══════════════════════════════════════════════════════════════════════════

SET NAMES utf8mb4;

-- 1) kawsay_archivos.descargas
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME = 'descargas');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_archivos` ADD COLUMN `descargas` int unsigned NOT NULL DEFAULT 0 AFTER `vistas`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- 2) Materias (nombre, nombre corto y color; se editan en Kawsay-Materias)
CREATE TABLE IF NOT EXISTS `db2k9t2tr5p3zg`.`kawsay_materias` (
    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
    `nombre` varchar(80) NOT NULL,
    `etiqueta` varchar(30) NOT NULL,
    `slug` varchar(40) NOT NULL,
    `color` varchar(7) NOT NULL DEFAULT '#6e7d1e',
    `orden` int unsigned NOT NULL DEFAULT 0,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `kawsay_materias_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3) Qué materias tiene cada ficha (una ficha puede tener varias)
CREATE TABLE IF NOT EXISTS `db2k9t2tr5p3zg`.`kawsay_archivo_materia` (
    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
    `kawsay_archivo_id` bigint unsigned NOT NULL,
    `kawsay_materia_id` bigint unsigned NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `kawsay_archivo_materia_unica` (`kawsay_archivo_id`, `kawsay_materia_id`),
    KEY `kawsay_archivo_materia_kawsay_materia_id_foreign` (`kawsay_materia_id`),
    CONSTRAINT `kawsay_archivo_materia_kawsay_archivo_id_foreign` FOREIGN KEY (`kawsay_archivo_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_archivos` (`id`) ON DELETE CASCADE,
    CONSTRAINT `kawsay_archivo_materia_kawsay_materia_id_foreign` FOREIGN KEY (`kawsay_materia_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_materias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4) Las cuatro materias para empezar (solo si no existen)
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_materias` (`nombre`, `etiqueta`, `slug`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'Matemática', 'Matemática', 'matematica', '#2563eb', 0, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_materias` WHERE `slug` = 'matematica');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_materias` (`nombre`, `etiqueta`, `slug`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'Ciencia, Tecnología y Ambiente', 'CTA', 'cta', '#16a34a', 1, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_materias` WHERE `slug` = 'cta');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_materias` (`nombre`, `etiqueta`, `slug`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'Ciencias Sociales', 'Sociales', 'sociales', '#ea580c', 2, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_materias` WHERE `slug` = 'sociales');
INSERT INTO `db2k9t2tr5p3zg`.`kawsay_materias` (`nombre`, `etiqueta`, `slug`, `color`, `orden`, `created_at`, `updated_at`)
SELECT 'Comunicación', 'Comunicación', 'comunicacion', '#9333ea', 3, NOW(), NOW() FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`kawsay_materias` WHERE `slug` = 'comunicacion');

-- 5) Si quedó la columna antigua kawsay_archivos.materia (versión anterior de este
--    SQL), se pasan sus datos a la tabla nueva y se elimina la columna.
SET @tiene = (SELECT COUNT(*) > 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME = 'materia');
SET @sql = IF(@tiene, 'INSERT IGNORE INTO `db2k9t2tr5p3zg`.`kawsay_archivo_materia` (`kawsay_archivo_id`, `kawsay_materia_id`) SELECT a.id, m.id FROM `db2k9t2tr5p3zg`.`kawsay_archivos` a JOIN `db2k9t2tr5p3zg`.`kawsay_materias` m ON m.slug = a.materia', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;
SET @sql = IF(@tiene, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_archivos` DROP COLUMN `materia`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- 6) Registrar las migraciones para que `php artisan migrate` no las intente de nuevo.
INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_11_17_000001_add_materia_descargas_to_kawsay_archivos', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations` WHERE `migration` = '2026_11_17_000001_add_materia_descargas_to_kawsay_archivos');
INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_11_17_000002_create_kawsay_materias_table', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations` WHERE `migration` = '2026_11_17_000002_create_kawsay_materias_table');

-- Verificación: 4 materias y la columna descargas
SELECT `etiqueta`, `color` FROM `db2k9t2tr5p3zg`.`kawsay_materias` ORDER BY `orden`;
SELECT COLUMN_NAME FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME IN ('descargas', 'materia');
