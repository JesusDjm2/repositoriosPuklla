-- ═══════════════════════════════════════════════════════════════════════════
-- Kawsay: renombrar la materia CTA a Ciencias Naturales.
-- Equivale a la migración:
--   2026_12_02_000001_update_cta_to_ciencias_naturales_in_kawsay_materias
-- Funciona con cualquier base activa en phpMyAdmin y se puede ejecutar más de una vez.
-- ═══════════════════════════════════════════════════════════════════════════

SET NAMES utf8mb4;

UPDATE `db2k9t2tr5p3zg`.`kawsay_materias`
SET `nombre` = 'Ciencias Naturales',
    `etiqueta` = 'Ciencias Naturales',
    `updated_at` = NOW()
WHERE `slug` = 'cta';

-- Registrar la migración para que `php artisan migrate` no la intente de nuevo.
INSERT INTO `db2k9t2tr5p3zg`.`migrations` (`migration`, `batch`)
SELECT '2026_12_02_000001_update_cta_to_ciencias_naturales_in_kawsay_materias', t.siguiente
FROM (SELECT COALESCE(MAX(`batch`), 0) + 1 AS siguiente FROM `db2k9t2tr5p3zg`.`migrations`) AS t
WHERE NOT EXISTS (
    SELECT 1 FROM `db2k9t2tr5p3zg`.`migrations`
    WHERE `migration` = '2026_12_02_000001_update_cta_to_ciencias_naturales_in_kawsay_materias'
);

-- Verificación
SELECT `slug`, `nombre`, `etiqueta`, `color`
FROM `db2k9t2tr5p3zg`.`kawsay_materias`
ORDER BY `orden`;
