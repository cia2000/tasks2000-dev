# Hallazgos y necesidades: Anna

**Estado:** borrador docente para iniciar la especificación; no son entrevistas realizadas por los grupos ni resultados validados. Fuentes: [visión](../../../../docs/vision/vision.md), apartados «Objetivos de usuario», «Empatía» y «Persona», y [anotaciones preliminares](necesidades-raw/transcripcion.md), que contienen ideas incompletas. Las necesidades son inferencias; las tareas enlazan con su análisis.

| ID | Información de origen | Necesidad inferida | Tarea candidata | Dudas |
|---|---|---|---|---|
| N-001 | Empatía: anota en notas pero rara vez las consulta; olvida consultar el calendario. | Tener presentes pendientes importantes a tiempo. | [Revisar pendientes](tarea-01.md). | ¿Cuándo y por qué deja de consultar? |
| N-002 | Objetivos: recordar y planificar nuevas tareas; empatía: anota en el móvil. | Registrar compromisos cuando aparecen sin perder información necesaria. | [Anotar tareas y citas](tarea-02.md). | ¿Qué datos conoce al anotarlas? |
| N-003 | Objetivos: asociar tareas a objetivos previamente definidos. | Relacionar compromisos con lo que quiere conseguir. | [Gestionar objetivos y asociaciones](tarea-03.md). | ¿Todas las tareas necesitan objetivo? |
| N-004 | Objetivos: ordenar pendientes por plazo y prioridad del objetivo; empatía: difícil planificar solo por fecha. | Decidir qué atender antes considerando prioridades y plazos. | [Priorizar pendientes](tarea-04.md). | ¿Cómo compara importancia, urgencia y esfuerzo? |
| N-005 | Empatía: nuevas tareas se solapan y mantener horarios actualizados es tedioso. | Ajustar su planificación cuando cambian los compromisos. | [Reorganizar el plan](tarea-05.md). | ¿Qué cambios y conflictos son más frecuentes? |
| N-006 | Objetivos: consultar pendientes y completadas en cualquier momento; persona: usa móvil y otros dispositivos. | Consultar el estado de sus tareas en diferentes momentos y lugares. | [Consultar tareas completadas](tarea-06.md). | ¿Qué información necesita recuperar y durante cuánto tiempo? |
| N-007 | Objetivos: modificar o eliminar tareas y objetivos; notas: marcar completadas o archivar. | Mantener la información de sus compromisos actualizada. | [Actualizar tareas](tarea-07.md). | ¿Qué significa archivar y puede deshacer cambios? |
| N-008 | Empatía: citas y tareas se anotan en calendario; notas: recordar fechas y plazos. | Distinguir y recordar compromisos de hora fija y tareas con plazo. | [Revisar citas y plazos](tarea-08.md). | ¿Qué antelación y modalidad de aviso le resultan útiles? |
| N-009 | Empatía: preocupación por privacidad de agenda y comunicaciones; notas: privacidad y fiabilidad. | Mantener sus datos personales protegidos y bajo su control. | [Gestionar privacidad](tarea-09.md). | ¿Qué amenazas, destinatarios y controles espera? |
| N-010 | Empatía: organizar horarios es tedioso; desea tranquilidad y ahorrar tiempo. | Organizarse con un esfuerzo proporcionado y conservar margen personal. | [Reorganizar el plan](tarea-05.md). | ¿Qué coste considera aceptable? |
| N-011 | Empatía: usa LLM pero le cuesta dar instrucciones y no obtiene resultados deseados. | Expresar lo que necesita de una posible ayuda y valorar su resultado. | [Pedir ayuda para planificar](tarea-10.md). | ¿En qué momento pediría ayuda y qué datos aceptaría compartir? |
| N-012 | Objetivos: gestionar objetivos modificando o eliminando lo necesario. | Mantener sus objetivos al día sin perder la relación con sus tareas. | [Gestionar objetivos y asociaciones](tarea-03.md). | ¿Qué hacer con tareas al eliminar un objetivo? |
| N-013 | Notas: persistencia y disponibilidad; visión: consulta en cualquier momento. | Recuperar la información que ha guardado. | [Revisar pendientes](tarea-01.md). | ¿Qué disponibilidad, dispositivos y recuperación se esperan? |

## Revisión y prioridad de necesidades

Prioridades iniciales, no selección de MVP. Las relaciones remiten a [problemas](definicion-problema.md); las dudas anteriores siguen abiertas.

| ID | Problemas relacionados | Prioridad y justificación | Duda principal |
|---|---|---|---|
| N-001 | PROB-001, PROB-008 | Alta: los olvidos afectan a compromisos importantes. | Momento oportuno de consulta o aviso. |
| N-002 | PROB-002 | Alta: capturar pendientes es base de la organización. | Datos mínimos. |
| N-003 | PROB-003, PROB-004 | Alta: asociación expresada como objetivo de Anna. | Obligatoriedad. |
| N-004 | PROB-004 | Alta: decidir el orden es objetivo central. | Regla de priorización. |
| N-005 | PROB-005 | Alta: los solapamientos dificultan mantener el plan. | Frecuencia y tipo de conflicto. |
| N-006 | PROB-006 | Media: la consulta del historial es objetivo explícito. | Alcance del historial. |
| N-007 | PROB-007 | Alta: la información cambia y necesita mantenerse. | Deshacer y archivar. |
| N-008 | PROB-008 | Alta: citas y plazos pueden pasarse. | Antelación y canal. |
| N-009 | PROB-009 | Alta: la privacidad preocupa expresamente a Anna. | Amenazas y controles. |
| N-010 | PROB-005, PROB-002 | Alta: el esfuerzo de organización es una dificultad explícita. | Umbral aceptable. |
| N-011 | PROB-010 | Baja: la visión permite explorar IA, sin definir su alcance. | Utilidad, coste y privacidad. |
| N-012 | PROB-003 | Media: mantener objetivos es un objetivo explícito. | Efectos de eliminación. |
| N-013 | PROB-001, PROB-006 | Alta: sin recuperación no puede consultar lo guardado. | Disponibilidad y recuperación. |

Las notas mencionan delegación, grupos, informes, burndown, localización y accesibilidad. No se consideran automáticamente necesidades verificadas ni alcance comprometido; se recogen como dudas y posibles líneas de trabajo en la especificación.
