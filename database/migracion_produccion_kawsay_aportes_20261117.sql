SET NAMES utf8mb4;

-- 0) Si quedó la tabla antigua kawsay_aportes (la que se retiró el 2026-11-11, con
--    otras columnas), se renombra para no mezclarla con la nueva. No se borra nada.
SET @antigua = (SELECT COUNT(*) > 0 FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_aportes')
           AND (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_aportes' AND COLUMN_NAME = 'rol_nombre');
SET @sql = IF(@antigua, 'RENAME TABLE `db2k9t2tr5p3zg`.`kawsay_aportes` TO `db2k9t2tr5p3zg`.`kawsay_aportes_antiguo_20261111`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- 1) Aportes
CREATE TABLE IF NOT EXISTS `db2k9t2tr5p3zg`.`kawsay_aportes` (
    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
    `kawsay_tema_id` bigint unsigned NULL,
    `rol_nombre` varchar(40) NOT NULL,
    `nombre` varchar(255) NOT NULL,
    `titulo` varchar(255) NULL,
    `institucion` varchar(255) NULL,
    `ubicacion` varchar(255) NULL,
    `detalle` text NULL,
    `is_approved` tinyint(1) NOT NULL DEFAULT 1,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `kawsay_aportes_kawsay_tema_id_is_approved_index` (`kawsay_tema_id`, `is_approved`),
    CONSTRAINT `kawsay_aportes_kawsay_tema_id_foreign` FOREIGN KEY (`kawsay_tema_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_temas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2) Archivos de cada aporte (se suben a las carpetas de Kawsay en Google Drive)
CREATE TABLE IF NOT EXISTS `db2k9t2tr5p3zg`.`kawsay_aporte_archivos` (
    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
    `kawsay_aporte_id` bigint unsigned NOT NULL,
    `tipo` varchar(20) NOT NULL,
    `drive_id` varchar(255) NULL,
    `ruta_local` varchar(255) NULL,
    `fallo_en` timestamp NULL DEFAULT NULL,
    `nombre_original` varchar(255) NULL,
    `peso_mb` decimal(8,2) NULL,
    `descargas` int unsigned NOT NULL DEFAULT 0,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `kawsay_aporte_archivos_kawsay_aporte_id_foreign` (`kawsay_aporte_id`),
    CONSTRAINT `kawsay_aporte_archivos_kawsay_aporte_id_foreign` FOREIGN KEY (`kawsay_aporte_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_aportes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3) Registrar la migración para que `php artisan migrate` no la intente de nuevo.
INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_11_17_000003_create_kawsay_aportes_tables', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations` WHERE `migration` = '2026_11_17_000003_create_kawsay_aportes_tables');

-- Verificación: deben aparecer las 2 tablas
SELECT TABLE_NAME FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME IN ('kawsay_aportes', 'kawsay_aporte_archivos', 'kawsay_aportes_antiguo_20261111');
