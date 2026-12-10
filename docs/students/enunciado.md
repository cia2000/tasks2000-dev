# Actividad 1: de las necesidades de Anna a los requisitos

## Objetivo

Analizar la información disponible sobre Anna, identificar sus necesidades y tareas y formular una propuesta inicial de requisitos, antes de decidir cómo será la solución. El docente combinará las propuestas de los grupos para preparar una especificación común que servirá de base a la fase de diseño.

## Preparación del repositorio

Realizad la actividad en grupo. Antes de empezar, una persona del grupo debe:

1. Descargar el archivo ZIP facilitado por el docente y descomprimirlo. La carpeta `project` extraída es la raíz del proyecto.
2. Crear en GitHub un repositorio nuevo con visibilidad **Private**, sin añadir README, `.gitignore` ni licencia desde GitHub. Copiar su URL HTTPS desde **Code**.
3. Abrir una terminal en `project` y ejecutar los siguientes comandos, sustituyendo la URL de ejemplo por la del repositorio privado:

   ```bash
   git init
   git branch -M main
   git status
   git add .
   git status
   git commit -m "Inicio del proyecto"
   git remote add origin https://github.com/<USUARIO-O-ORGANIZACION>/<REPOSITORIO>.git
   git push -u origin main
   ```

   Revisad los archivos antes de confirmar el commit: no incluyáis secretos ni datos personales innecesarios. Si Git solicita una identidad, configuradla; podéis utilizar el correo `noreply` de GitHub. Para autenticaros, usad el mecanismo autorizado por GitHub sin guardar tokens en el repositorio ni en la URL.
4. Comprobar en GitHub que el repositorio es privado y contiene los archivos en la rama `main`.
5. Desde **Settings → Collaborators → Add people**, invitar al resto del grupo y al usuario de GitHub que indique el docente. Deben aceptar la invitación; en una organización, seguid su procedimiento de acceso.

Una vez aceptada la invitación, cada integrante puede descargar su propia copia local con:

```bash
git clone https://github.com/<USUARIO-O-ORGANIZACION>/<REPOSITORIO>.git
```

Sustituid la URL por la del repositorio del grupo. La persona que inicializó el proyecto ya tiene su copia local: `git push` publica sus commits en `origin`; `git clone` permite a los demás obtener una copia. Consultad el [README](../../README.md) para el trabajo habitual y las precauciones de privacidad.

## Material de partida

- [Visión de Tasks2000](../vision/vision.md), especialmente «Conclusiones de la fase previa de investigación con usuarios», «Objetivos de usuario», «Empatía» y «Persona».
- [Tabla de hallazgos](../../proc/research/hallazgos.md), que completaréis en el repositorio del grupo.
- [Rúbrica de la tabla](../../proc/research/rubrica-hallazgos.md), con los criterios de evaluación sobre 10 puntos.
- [Plantilla de análisis de tareas](../../proc/research/analisis-tareas.md), para profundizar en cuatro tareas de Anna.
- [Rúbrica del análisis de tareas](../../proc/research/rubrica-analisis-tareas.md), con los criterios de evaluación de las cuatro fichas sobre 10 puntos.
- [Plantilla de definición del problema](../../proc/research/definicion-problema.md) y su [rúbrica](../../proc/research/rubrica-definicion-problema.md).
- [Rúbrica de revisión y priorización de necesidades](../../proc/research/rubrica-priorizacion-necesidades.md).
- [Plantilla de requisitos](../../proc/requirements/requisitos.template.md) y su [rúbrica](../../proc/requirements/rubrica-requisitos.md).

La descripción de Anna y las hipótesis que el documento da por validadas son **premisas facilitadas para el proyecto**. No las presentéis como entrevistas u observaciones realizadas por vuestro grupo. Las necesidades que deduzcáis son interpretaciones que pueden requerir contraste.

## Identificación de hallazgos y necesidades

1. Leed los apartados indicados de la visión. Identificad los objetivos de Anna, sus actividades actuales, dificultades y contextos de uso.
2. Completad `proc/research/hallazgos.md`: para cada necesidad, indicad el dato de origen y su apartado, formulad la necesidad y asociad una tarea candidata. Añadid las filas necesarias.
3. Anotad las dudas o aspectos que sería útil contrastar. Diferenciad lo que dice la fuente de lo que deduce el grupo.
4. Asignad a cada necesidad un identificador único y estable (`N-001`, `N-002`...). Más adelante podrá citarse desde los requisitos relacionados; ahora no tenéis que redactarlos.
5. Revisad el resultado con la rúbrica. Evitad duplicados y describid necesidades de Anna, no pantallas, tecnologías o funcionalidades concretas. La matriz de Eisenhower y el modelo conceptual de la visión son propuestas de partida, no evidencias de que una necesidad esté cubierta.

## Análisis de cuatro tareas

Después de completar la tabla de hallazgos:

1. Seleccionad **cuatro tareas diferentes** de la tabla que consideréis relevantes para Anna. Indicad en cada ficha el identificador de la necesidad relacionada.
2. Usad `proc/research/analisis-tareas.md` como plantilla y completad una ficha por tarea en archivos separados, desde `proc/research/tarea-01.md` hasta `proc/research/tarea-04.md`. Describid su objetivo, contexto, inicio y resultado esperado, así como las acciones actuales, herramientas y dificultades que se puedan deducir de la visión.
3. Analizad al menos una tarea en un **contexto móvil concreto**. Si la fuente no proporciona algún dato necesario, registradlo como duda o hipótesis, sin presentarlo como un hecho.
4. Revisad las fichas con la rúbrica: comprobad que las cuatro tareas sean distintas, estén relacionadas con las necesidades y no anticipen soluciones ni pantallas. Podéis actualizar la tabla de hallazgos si el análisis os ayuda a mejorarla, conservando los identificadores ya asignados.

Este análisis servirá para definir los problemas y, más adelante, formular requisitos; no es necesario redactar requisitos todavía.

## Definición de los problemas

1. Revisad la tabla de hallazgos y las cuatro fichas de tareas. Identificad los objetivos, contextos y dificultades más relevantes de Anna, así como sus consecuencias.
2. Completad `proc/research/definicion-problema.md` con **un problema principal por cada tarea** (`PROB-001` a `PROB-004`). En cada definición enlazad la ficha de tarea y citad las necesidades que la sustentan.
3. Señalad las inferencias y dudas que necesitarían contraste. Describid los problemas sin proponer todavía pantallas, funcionalidades o tecnologías. Si dos tareas comparten una dificultad, explicad su relación en lugar de ocultarla.
4. Opcionalmente, añadid una síntesis general breve que relacione los cuatro problemas con el propósito de Tasks2000.
5. Revisad el documento con su rúbrica. Si necesitáis mejorar los hallazgos o las fichas, hacedlo conservando los identificadores de necesidades ya asignados.

## Revisión y priorización de necesidades

1. Volved a la tabla de hallazgos y revisad todas las necesidades a la luz de las cuatro tareas y sus problemas. Aclarad las ambiguas e identificad posibles duplicados o necesidades nuevas.
2. Completad la segunda tabla de `proc/research/hallazgos.md`, con una fila por necesidad. Conservad sus identificadores y señalad si alguna se agrupa con otra o se descarta; no reutilicéis sus ID.
3. Indicad los problemas relacionados (`PROB-...`) o «ninguno identificado» cuando corresponda. Una necesidad puede relacionarse con varios problemas y viceversa.
4. Asignad una prioridad inicial alta, media o baja y justificadla brevemente con la información disponible. Anotad las dudas y distinguídlas de los hechos proporcionados.
5. Revisad el resultado con la rúbrica. Estas prioridades son propuestas del grupo: no significan que las necesidades estén validadas ni que ya formen parte del MVP.

## Especificación inicial de requisitos

1. Revisad las necesidades priorizadas y los problemas asociados. Seleccionad los que abordaréis inicialmente y tened presentes las dudas pendientes.
2. Completad `proc/requirements/requisitos.template.md` con requisitos funcionales (`RF-...`) y no funcionales (`RNF-...`). Expresad lo que debe proporcionar el sistema y sus condiciones de calidad, sin imponer detalles de implementación.
3. Para cada requisito, indicad las necesidades y problemas que lo justifican, su prioridad y un motivo breve. Si una relación no está clara, explicadlo y dejadla pendiente de revisión.
4. Añadid uno o más criterios de aceptación identificados (`AC-...`) para cada requisito. Describid condiciones y resultados observables o medibles, incluyendo errores o alternativas relevantes.
5. Registrad los requisitos como borrador y anotad las dudas que deban contrastarse. Revisad la especificación con su rúbrica.

En este paso no es necesario seleccionar definitivamente el MVP, diseñar la implementación ni afirmar que los criterios se hayan validado.

## Entrega

Completad en el repositorio del grupo las dos tablas de `proc/research/hallazgos.md`, las cuatro fichas `proc/research/tarea-01.md` a `proc/research/tarea-04.md`, las cuatro definiciones en `proc/research/definicion-problema.md` y la especificación `proc/requirements/requisitos.template.md`. Cada paso tiene su propia rúbrica sobre 10 puntos; su ponderación en la actividad se establecerá más adelante. No incluyáis datos personales de los integrantes ni secretos o credenciales.

La actividad 1 concluye con esta entrega. No se pide seleccionar el MVP ni iniciar el diseño en esta actividad. Confirmad que todos los archivos están publicados en la rama `main` del repositorio privado y que el docente ha sido invitado.

El docente podrá revisar el repositorio en cualquier momento después de la entrega y anotará el identificador del commit revisado como referencia. Por tanto, antes de entregar, guardad y confirmad todos los cambios necesarios y ejecutad `git push` para actualizar el repositorio remoto: los cambios que solo estén en vuestros equipos no estarán disponibles para la revisión. Comprobad en GitHub que la rama `main` contiene la versión que queréis entregar.
