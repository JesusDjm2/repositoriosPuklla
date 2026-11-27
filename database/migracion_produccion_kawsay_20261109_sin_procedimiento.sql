-- ═══════════════════════════════════════════════════════════════════════════
-- Kawsay: portada/vistas en archivos, visitas/destacado en temas y
-- kawsay_tema_id en libros y videos del catálogo.
-- Misma migración que migracion_produccion_kawsay_20261109.sql, pero SIN
-- procedimiento almacenado (el usuario de SiteGround no puede crearlos) y con
-- el nombre de la base en cada sentencia: funciona con cualquier base activa.
-- Se puede ejecutar más de una vez: cada cambio se aplica solo si falta.
-- ═══════════════════════════════════════════════════════════════════════════

-- kawsay_archivos.portada
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME = 'portada');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_archivos` ADD COLUMN `portada` varchar(255) NULL AFTER `peso_mb`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- kawsay_archivos.vistas
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME = 'vistas');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_archivos` ADD COLUMN `vistas` int unsigned NOT NULL DEFAULT 0 AFTER `portada`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- kawsay_temas.visitas
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_temas' AND COLUMN_NAME = 'visitas');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_temas` ADD COLUMN `visitas` int unsigned NOT NULL DEFAULT 0 AFTER `orden`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- kawsay_temas.destacado
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_temas' AND COLUMN_NAME = 'destacado');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_temas` ADD COLUMN `destacado` tinyint(1) NOT NULL DEFAULT 0 AFTER `visitas`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- kawsay_libros.kawsay_tema_id (libro del catálogo asignado a un tema)
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_libros' AND COLUMN_NAME = 'kawsay_tema_id');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_libros` ADD COLUMN `kawsay_tema_id` bigint unsigned NULL AFTER `identificador`, ADD CONSTRAINT `kawsay_libros_kawsay_tema_id_foreign` FOREIGN KEY (`kawsay_tema_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_temas` (`id`) ON DELETE SET NULL', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- kawsay_videos.kawsay_tema_id (video del catálogo asignado a un tema)
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_videos' AND COLUMN_NAME = 'kawsay_tema_id');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_videos` ADD COLUMN `kawsay_tema_id` bigint unsigned NULL AFTER `categoria_id`, ADD CONSTRAINT `kawsay_videos_kawsay_tema_id_foreign` FOREIGN KEY (`kawsay_tema_id`) REFERENCES `db2k9t2tr5p3zg`.`kawsay_temas` (`id`) ON DELETE SET NULL', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- Registrar la migración para que `php artisan migrate` no intente aplicarla de nuevo.
INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_11_09_000001_add_portada_contadores_destacado_to_kawsay', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations` WHERE `migration` = '2026_11_09_000001_add_portada_contadores_destacado_to_kawsay');

-- Verificación: deben aparecer las 6 columnas
SELECT TABLE_NAME, COLUMN_NAME FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg'
  AND ((TABLE_NAME = 'kawsay_archivos' AND COLUMN_NAME IN ('portada', 'vistas'))
    OR (TABLE_NAME = 'kawsay_temas' AND COLUMN_NAME IN ('visitas', 'destacado'))
    OR (TABLE_NAME IN ('kawsay_libros', 'kawsay_videos') AND COLUMN_NAME = 'kawsay_tema_id'));
