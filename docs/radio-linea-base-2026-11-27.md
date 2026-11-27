# Radio / Sisipedia — línea base (27 nov 2026, antes del rediseño)

Medido en producción (repositorios.pukllasunchis.org) desde Cusco/Lima con curl y Chrome headless.
Sirve para comparar cuando termine el rediseño (etapas 4 y 5 del plan). Mismo método al volver a medir.

## Rendimiento

| Página | HTML sin comprimir | HTML gzip | Imagen del hero | Imágenes con `loading="lazy"` | Tiempo hasta 1.er byte |
|---|---|---|---|---|---|
| Inicio `/repositorio/sisipedia` | 148 KB | 24 KB | **865 KB** (Sisipedia-04.jpeg) | 0 de 19 | 0.91 s |
| Registros `/sisipedia/registros` | **357 KB** | 29 KB | **3,193 KB** (Sisipedia-01.jpeg) | 0 de 4 | 0.87 s |
| Tema `/sisipedia/categories/286` | 123 KB | 24 KB | **2,484 KB** (Fondo-sisipedia.png) | 0 de 5 | 0.85 s |
| Aportes `/sisipedia/aportes` | 65 KB | 13 KB | **2,484 KB** (Fondo-sisipedia.png) | 0 de 11 | 0.86 s |
| Buscar `/sisipedia/buscar?q=agua` | — | 16 KB | 2,484 KB (Fondo-sisipedia.png) | 0 de 5 | 0.87 s |

Logos del menú/pie: 63 + 71 + 84 KB en PNG en cada página.

**Metas del rediseño:** hero ≤ 250 KB (WebP con tamaño según pantalla), HTML de Registros ≤ 150 KB,
imágenes bajo el pliegue con `loading="lazy"`, contenido visible en < 2.5 s con 4G lento.

## Uso (se completa con el panel de Estadísticas)

El panel *Estadísticas de Radio* empieza a contar por día cuando se ejecute
`database/migracion_produccion_estadisticas_20261127.sql`. Tras ~2 semanas, anotar aquí:

- Visitas a temas y aportes por día (promedio).
- Descargas y reproducciones por día (promedio).
- % de visitas a la portada que llegan a abrir un tema (comparar visitas portada vs. temas).
- Búsquedas sin resultados más frecuentes (panel "Búsquedas sin resultados").

## Problemas de navegación encontrados (auditoría)

1. El menú solo tiene Inicio, Nosotros y Contáctanos: no lleva a Registros ni Aportes.
2. Las páginas internas repiten el hero grande con buscador y botones de formato (la portada mide 60 % de la pantalla: correcto; una captura con ventana muy alta lo hacía parecer mayor).
3. Registros tiene dos buscadores distintos en la misma pantalla.
4. Tres colores de botón sin regla (azul Bootstrap, guinda, marrón).
5. Nombres de archivo con código de la Radio ("053 - 16NOV16 - MS - NI …").
6. Aportes de prueba visibles al público (ids 20 y 21).
7. Canciones pide iniciar sesión, pero el buscador general las muestra.
