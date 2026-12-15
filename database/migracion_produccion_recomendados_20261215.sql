-- Audios recomendados por el Proyecto (portada de Radio). Ejecutar UNA vez en producción (phpMyAdmin).
-- Mientras no se ejecute, la portada sigue mostrando "Audios recientes" y la pantalla de
-- recomendados avisa que falta este paso.
ALTER TABLE `category_files`
  ADD COLUMN `recomendado_orden` SMALLINT UNSIGNED NULL DEFAULT NULL AFTER `orden`,
  ADD INDEX `category_files_recomendado_orden_index` (`recomendado_orden`);

INSERT INTO `migrations` (`migration`, `batch`)
SELECT '2026_12_15_000001_add_recomendado_orden_to_category_files', COALESCE(MAX(`batch`), 0) + 1 FROM `migrations`
WHERE NOT EXISTS (SELECT 1 FROM `migrations` WHERE `migration` = '2026_12_15_000001_add_recomendado_orden_to_category_files');
