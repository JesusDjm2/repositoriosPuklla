-- Oculta del público los 2 aportes de prueba que se ven en producción
-- ("Quas facilis ducimus" id 20 y "Consequatur dolor as" id 21, con texto de relleno en latín).
-- Es reversible: no borra nada, solo los deja como "ocultos" (se pueden volver a publicar
-- desde el panel Aportaciones). Si prefieres eliminarlos, hazlo desde el panel.
UPDATE `aportaciones`
SET `is_approved` = 0
WHERE `id` IN (20, 21)
  AND `titulo` IN ('Quas facilis ducimus', 'Consequatur dolor as');
