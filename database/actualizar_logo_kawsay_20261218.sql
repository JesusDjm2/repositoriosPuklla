-- Actualizar logo del proyecto Kawsay en el Hub principal (tabla proyectos)
UPDATE proyectos
SET logo = 'kawsay-2.png',
    updated_at = NOW()
WHERE slug = 'kawsay';
