-- 1) Columna del formato donde se compartió el aporte
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_aportes' AND COLUMN_NAME = 'tipo_contenido');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_aportes` ADD COLUMN `tipo_contenido` varchar(30) NULL AFTER `kawsay_tema_id`', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- 2) Índice para listar rápido los aportes de un tema y formato
SET @falta = (SELECT COUNT(*) = 0 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_aportes' AND INDEX_NAME = 'kawsay_aportes_tema_tipo_aprobado_index');
SET @sql = IF(@falta, 'ALTER TABLE `db2k9t2tr5p3zg`.`kawsay_aportes` ADD INDEX `kawsay_aportes_tema_tipo_aprobado_index` (`kawsay_tema_id`, `tipo_contenido`, `is_approved`)', 'DO 0');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

-- 3) Aportes que se hubieran enviado antes de este cambio (desde la página del tema):
--    se dejan en "Experiencias", que es lo más parecido.
UPDATE `db2k9t2tr5p3zg`.`kawsay_aportes` SET `tipo_contenido` = 'experiencia' WHERE `tipo_contenido` IS NULL;

-- Verificación: debe aparecer tipo_contenido
SELECT COLUMN_NAME FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'db2k9t2tr5p3zg' AND TABLE_NAME = 'kawsay_aportes' AND COLUMN_NAME = 'tipo_contenido';
