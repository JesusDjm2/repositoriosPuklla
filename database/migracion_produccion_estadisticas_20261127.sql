-- Estadísticas de uso por día (Radio y demás proyectos). Ejecutar UNA vez en producción (phpMyAdmin).
-- Mientras no se ejecute, el sitio funciona igual: solo no guarda el historial por día.
CREATE TABLE IF NOT EXISTS `estadisticas_diarias` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `proyecto` varchar(20) NOT NULL,
  `evento` varchar(15) NOT NULL,
  `tabla` varchar(40) NOT NULL,
  `elemento_id` bigint unsigned NOT NULL,
  `total` int unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `estadisticas_diarias_unica` (`fecha`,`tabla`,`elemento_id`,`evento`),
  KEY `estadisticas_diarias_proyecto_fecha` (`proyecto`,`fecha`,`evento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `migrations` (`migration`, `batch`)
SELECT '2026_11_27_000001_create_estadisticas_diarias_table', COALESCE(MAX(`batch`), 0) + 1 FROM `migrations`
WHERE NOT EXISTS (SELECT 1 FROM `migrations` WHERE `migration` = '2026_11_27_000001_create_estadisticas_diarias_table');
