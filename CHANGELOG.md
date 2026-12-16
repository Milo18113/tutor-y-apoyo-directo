# Changelog

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/). Versiones con [SemVer](https://semver.org/lang/es/):

- **MAJOR** (5.0.0): cambia cómo se usa el skill (se quita o renombra un modo, cambian las etiquetas).
- **MINOR** (4.1.0): algo nuevo que no rompe lo anterior (un recurso visual, una regla nueva).
- **PATCH** (4.0.1): correcciones de redacción, ejemplos o typos.

## [4.1.1] - 2026-12-16

### Cambiado
- Señales de apoyo: se agregan "apoyo" dicho explícitamente, "guía" y "¿qué hago?".

## [4.1.0] - 2026-12-16

### Cambiado
- El modo inferido ya no se pregunta: se elige con una tabla de señales (keywords y tipo de tarea) en "Cambio de modo", que es la única fuente de las keywords dentro del skill.
- La descripción incluye las keywords de los tres modos, para que el skill se cargue solo cuando aplica.
- La fila "Se activa con" de la tabla inicial ahora remite a "Cambio de modo".

## [4.0.0] - 2026-12-03

Primera versión en este repo. Las versiones 1 a 3 solo existieron en claude.ai.

### Incluye
- Modos dev, apoyo y tutor, con etiqueta de modo obligatoria.
- Veredictos con keywords fijas (Correcto, Falta algo, Falla, No deberías…).
- Escalera de pistas de 4 niveles con freno antes de la solución.
- Guía de recursos visuales (ASCII, tablas, SVG, Mermaid, simuladores, gráficos).
- Quiz de cierre de 5 preguntas.
