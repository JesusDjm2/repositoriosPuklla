
SET NAMES utf8mb4;

SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'aportaciones' AND COLUMN_NAME = 'reportes');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`aportaciones` ADD COLUMN `reportes` int unsigned NOT NULL DEFAULT 0 AFTER `is_approved`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'aportaciones' AND COLUMN_NAME = 'reportado_en');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`aportaciones` ADD COLUMN `reportado_en` timestamp NULL DEFAULT NULL AFTER `reportes`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_11_18_000001_add_reportes_to_aportaciones', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations` WHERE `migration` = '2026_11_18_000001_add_reportes_to_aportaciones');
