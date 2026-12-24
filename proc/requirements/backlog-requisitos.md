# Tasks2000: backlog de requisitos

| Campo | Valor |
|---|---|
| Versión | 0.2 |
| Estado | Plan de producto actualizado con el alcance implementado y la validación comunicada del ciclo 1 |
| Responsable | Equipo docente y equipo de desarrollo |
| Fuentes | [Especificación ESP-REQ-001 v0.6](requisitos.propuesta.md), [plan de ciclos](plan-ciclos.md), [visión](../../docs/vision/vision.md) |
| Actualización | Al concretar un ciclo, cambiar su alcance o registrar resultados de pruebas |

## Uso y criterios de priorización

Este backlog organiza **todos los requisitos identificados**, sin sustituir sus enunciados, orígenes ni criterios de aceptación en la especificación. La prioridad es la de producto de la especificación; no implica que algo sea obligatorio en la entrega. «MVP» identifica la selección mínima del plan, no la importancia general del requisito.

Los ciclos son acumulativos: **C1** es la entrega obligatoria; **C2** y **C3** son voluntarios para la entrega académica. El MVP se alcanza al completar C3, incluidas matriz, citas, objetivos y automatización. **Futuro** significa sin ciclo asignado, no descartado. La selección de ciclos posteriores es un plan inicial, sujeto a detalle y estimación.

El orden considera valor para la persona usuaria, dependencias, riesgo e incertidumbre y el tiempo disponible. Las dependencias indican capacidades necesarias o condiciones de aplicación, no necesariamente relaciones técnicas obligatorias. Los riesgos y esfuerzos son cualitativos y preliminares, no estimaciones medidas.

**MVP:** `Sí` indica inclusión completa; `Parcial`, inclusión de solo una parte; `Condicional`, exigencia si se cumple la condición indicada; `No seleccionado`, exclusión de la selección actual. La columna **Ciclo** indica el ciclo previsto para el alcance seleccionado; `Futuro` significa que no está asignado.

**Estado de implementación:** `Pendiente` comprende también lo implementado parcialmente o todavía sin todos sus criterios de aceptación superados. `Implementado y aceptado` se utiliza cuando el requisito completo está implementado y sus criterios aplicables se aceptan como superados. Para el ciclo 1, el promotor acepta su declaración de verificación funcional satisfactoria como validación suficiente para esta actividad; no se registraron individualmente las condiciones y resultados de todas las comprobaciones. Los [resultados consolidados](../ciclos/ciclo-1/verificacion/resultados-consolidados.md) identifican las evidencias disponibles y sus límites. Una parte terminada no cambia el estado del requisito completo; su avance se anota en observaciones. Los criterios o requisitos todavía sin definir, candidatos o suspendidos se señalan en las observaciones.

Los requisitos retirados se conservan en una sección histórica separada: no tienen estado de implementación ni se consideran pendientes de desarrollar.

## Funcionales

| ID | Capacidad | Prioridad | MVP | Estado | Dependencias, riesgo o concreción | Ciclo |
|---|---|---|---|---|---|---|
| RF-001 | [Registrar tarea con título y descripción opcional](requisitos.propuesta.md#rf-001) | Alta | Sí | Implementado y aceptado | `AC-001`–`AC-002`; validación funcional comunicada por el promotor. | C1 |
| RF-002 | [Registrar cita](requisitos.propuesta.md#rf-002) | Alta | Sí | Pendiente | Fecha y hora de inicio; `AC-003`. | C2 |
| RF-003 | [Modificar y eliminar tareas y citas](requisitos.propuesta.md#rf-003) | Alta | No seleccionado | Pendiente | Confirmación de eliminación; no se presupone edición general en C1. | Futuro |
| RF-004 | [Completar y reabrir](requisitos.propuesta.md#rf-004) | Alta | Parcial | Pendiente | Completar y retirar de pendientes implementado y validado para C1; reapertura y `AC-006` completo quedan fuera de C1. | C1; resto futuro |
| RF-005 | [Consultar tareas y citas pendientes](requisitos.propuesta.md#rf-005) | Alta | Sí | Pendiente | Consulta de tareas implementada para C1 mediante `RF-012`; C2 incorpora citas y `AC-007`. | C2; tareas en C1 vía matriz |
| RF-006 | [Consultar completadas](requisitos.propuesta.md#rf-006) | Media | No seleccionado | Pendiente | Requiere elementos completados. | Futuro |
| RF-007 | [Crear, consultar y modificar objetivos](requisitos.propuesta.md#rf-007) | Alta | Sí | Pendiente | Un solo nivel; `AC-009`, `AC-045`. | C2 |
| RF-008 | [Eliminar objetivos con confirmación](requisitos.propuesta.md#rf-008) | Media | No seleccionado | Pendiente | Depende de objetivos; preservar tareas conforme a `AC-010`. | Futuro |
| RF-009 | [Asociar y desvincular objetivos](requisitos.propuesta.md#rf-009) | Alta | Sí | Pendiente | `RF-001`, `RF-002`, `RF-007`; `AC-011`, `AC-046`. | C2 |
| RF-010 | [Plazo y duración estimada de tarea](requisitos.propuesta.md#rf-010) | Alta | No seleccionado | Pendiente | Puede ser relevante para orden avanzado; no se presupone como entrada de automatización. | Futuro |
| RF-011 | [Clasificar manualmente importancia y urgencia](requisitos.propuesta.md#rf-011) | Alta | Sí | Implementado y aceptado | `AC-013`; validación funcional comunicada por el promotor; independiente de `RF-033`. | C1 |
| RF-012 | [Matriz y pendientes sin clasificar](requisitos.propuesta.md#rf-012) | Alta | Sí | Pendiente | Comportamiento de tareas implementado y validado para C1; la exclusión de citas de `AC-015` queda por comprobar al incorporarlas. | C1 |
| RF-013 | [Orden dentro de cada cuadrante](requisitos.propuesta.md#rf-013) | Alta | No seleccionado | Pendiente | `AC-016`, `AC-017`; empate final pendiente; distinto de `RF-033`. | Futuro |
| RF-014 | [Lista de citas por inicio](requisitos.propuesta.md#rf-014) | Alta | Sí | Pendiente | `RF-002`; `AC-018`. | C2 |
| RF-015 | [Vista cronológica por periodo](requisitos.propuesta.md#rf-015) | Media | No seleccionado | Pendiente | Depende de compromisos con fecha; reglas temporales por precisar. | Futuro |
| RF-016 | [Cambiar fechas y convertir tipos](requisitos.propuesta.md#rf-016) | Alta | No seleccionado | Pendiente | Tareas y citas; avisar antes de descartar datos. | Futuro |
| RF-017 | [Consultar tareas sin fecha](requisitos.propuesta.md#rf-017) | Media | No seleccionado | Pendiente | Requiere distinguir datos temporales; no equivale a tareas sin clasificar. | Futuro |
| RF-018 | [Nota de seguimiento](requisitos.propuesta.md#rf-018) | Media | No seleccionado | Pendiente | Depende de tareas pendientes. | Futuro |
| RF-019 | [Configurar y desactivar recordatorios](requisitos.propuesta.md#rf-019) | Alta | No seleccionado | Pendiente | Fechas, canal y permisos; tratamiento de cambios. | Futuro |
| RF-020 | [Informar de canal o permiso no disponible](requisitos.propuesta.md#rf-020) | Alta | No seleccionado | Pendiente | Salvaguarda de `RF-019`. | Futuro |
| RF-021 | [Horarios recurrentes y excepciones](requisitos.propuesta.md#rf-021) | Media | No seleccionado | Pendiente | `AC-026`, `AC-060`, `AC-069`; efectos de eliminación pendientes. | Futuro |
| RF-022 | [Advertir solapamientos evaluables](requisitos.propuesta.md#rf-022) | Media | No seleccionado | Pendiente | `RF-021`; `AC-027`, `AC-028`, `AC-061`, `AC-062`; conjunto completo de categorías pendiente. | Futuro |
| RF-024 | [Registrar dependencia externa como nota](requisitos.propuesta.md#rf-024) | Baja | No seleccionado | Pendiente | Tarea; no implica coordinación entre cuentas. | Futuro |
| RF-025 | [Identificarse y cerrar sesión](requisitos.propuesta.md#rf-025) | Alta | No seleccionado | Pendiente | Identidad, autorización y políticas de seguridad. | Futuro |
| RF-026 | [Transparencia previa al envío a IA externa](requisitos.propuesta.md#rf-026) | Alta si se usa IA externa | Condicional | Pendiente | `AC-032`; aplicable a C3 si se emplea servicio externo de IA, o a una operación futura que lo utilice. | C3 si aplica; si no, futuro |
| RF-027 | [Asistencia de planificación basada en IA](requisitos.propuesta.md#rf-027) | Baja | No seleccionado | Pendiente | Independiente de `RF-033`; operativa y `AC-033` por concretar. | Futuro |
| RF-028 | [Revisar y confirmar clasificación automática](requisitos.propuesta.md#rf-028) | Alta | Sí | Pendiente | `RF-033`; `AC-034`; la clasificación no cambia sin confirmación. | C3 |
| RF-029 | [Consultar datos de cuenta](requisitos.propuesta.md#rf-029) | Media | No seleccionado | Pendiente | `RF-025`; eliminación y política pendientes. | Futuro |
| RF-030 | [Consultar franjas aplicables](requisitos.propuesta.md#rf-030) | Media | No seleccionado | Pendiente | `RF-021`; horarios alternativos y excepciones. | Futuro |
| RF-031 | [Precedencia de horario festivo](requisitos.propuesta.md#rf-031) | Media | No seleccionado | Pendiente | `RF-021`, `RF-030`; representación de huecos pendiente. | Futuro |
| RF-032 | [Consultar categorías y tareas vinculadas](requisitos.propuesta.md#rf-032) | Media | No seleccionado | Pendiente | `AC-050`, `AC-053`; gestión en `RF-034` y `RF-035`. | Futuro |
| RF-033 | [Proponer automáticamente importancia y urgencia](requisitos.propuesta.md#rf-033) | Alta | Sí | Pendiente | Entradas, mecanismo y `AC-051` por definir; la aplicación requiere confirmación conforme a `RF-028`. | C3 |
| RF-034 | [Gestionar categorías temáticas](requisitos.propuesta.md#rf-034) | Media | No seleccionado | Pendiente | `AC-065`; no elimina tareas. | Futuro |
| RF-035 | [Vincular tareas y categorías](requisitos.propuesta.md#rf-035) | Media | No seleccionado | Pendiente | `RF-034`; `AC-066`, `AC-067`; pertenencia opcional y múltiple. | Futuro |
| RF-036 | [Validar vigencias y franjas](requisitos.propuesta.md#rf-036) | Media | No seleccionado | Pendiente | `RF-021`, `RF-031`; `AC-063`, `AC-064`; cambios de hora pendientes. | Futuro |
| RF-037 | [Informar de datos insuficientes para clasificación automática](requisitos.propuesta.md#rf-037) | Alta | Sí | Pendiente | `RF-033`; `AC-068` exige definir previamente los datos necesarios. | C3 |

## No funcionales

| ID | Capacidad o condición de calidad | Prioridad | MVP | Estado | Dependencias, riesgo o concreción | Ciclo |
|---|---|---|---|---|---|---|
| RNF-001 | [Uso móvil a 360 × 800](requisitos.propuesta.md#rnf-001) | Alta | Parcial | Pendiente | Alcance de registro, consulta y cambios de clasificación/estado validado para C1 según el promotor; actualización general fuera de C1. | C1; resto futuro |
| RNF-002 | [Operación con teclado y foco visible](requisitos.propuesta.md#rnf-002) | Alta | No seleccionado | Pendiente | Aplicación e interfaz; accesibilidad más amplia por concretar. | Futuro |
| RNF-003 | [Acceso exclusivo del titular autorizado](requisitos.propuesta.md#rnf-003) | Alta | No seleccionado | Pendiente | Aplicable al introducir cuentas y datos privados; `RF-025`. | Futuro |
| RNF-004 | [Transporte cifrado y autenticado](requisitos.propuesta.md#rnf-004) | Alta | No seleccionado | Pendiente | Aplicable si se transmiten datos privados; arquitectura aún no definida. | Futuro |
| RNF-005 | [Recuperación de datos mediante cuenta](requisitos.propuesta.md#rnf-005) | Alta | No seleccionado | Pendiente | `RF-025`; no se satisface solo con `RNF-010`. | Futuro |
| RNF-006 | [Informar fallo de guardado y permitir reintento](requisitos.propuesta.md#rnf-006) | Alta | No seleccionado | Pendiente | Riesgo de pérdida de datos; definir escenarios de fallo. | Futuro |
| RNF-007 | [Rendimiento de consulta](requisitos.propuesta.md#rnf-007) | Media | No seleccionado | Pendiente | Entorno de referencia y método por acordar. | Futuro |
| RNF-008 | [Prueba de facilidad de uso con cinco participantes](requisitos.propuesta.md#rnf-008) | Media | No seleccionado | Pendiente | Protocolo y muestra; la evaluación DCU de C1 no implica su cumplimiento. | Futuro |
| RNF-009 | [Minimización de datos enviados a IA](requisitos.propuesta.md#rnf-009) | Alta si se usa IA externa | Condicional | Pendiente | `AC-044`; definir datos necesarios por operación; aplicable a C3 si usa IA externa, o a una operación futura que la utilice. | C3 si aplica; si no, futuro |
| RNF-010 | [Conservar tareas al reabrir en el dispositivo](requisitos.propuesta.md#rnf-010) | Alta | Sí | Implementado y aceptado | `AC-052`; validación funcional comunicada por el promotor. La referencia usa API y MongoDB; requiere conexión y no acredita `RNF-005`. | C1 |

## Requisitos retirados

| ID | Motivo |
|---|---|
| [RF-023](requisitos.propuesta.md#rf-023) | Decisión docente: no incluir el mecanismo de siguiente paso. Se conservan el identificador y `AC-029` para trazabilidad. |

## Criterios de seguimiento y cierre

- **C1:** `AC-001`, `AC-002`, `AC-013`–`AC-015`, `AC-052` y `AC-055`; parte de `AC-006` y `AC-054` para completar y parte de `AC-036`, según el [alcance del ciclo](../ciclos/ciclo-1/alcance.md). No se declara cumplido un requisito completo solo por una parte.
- **C2:** `AC-003`, `AC-007`, `AC-009`, `AC-011`, `AC-018`, `AC-045` y `AC-046`, además de conservar citas, objetivos y asociaciones al reabrir en el mismo dispositivo. Debe mantenerse comprobado C1.
- **C3:** `RF-033` y sus criterios ejecutables aún por acordar; `RF-028` (`AC-034`) y `RF-037` (`AC-068`, con datos necesarios definidos); si se usa IA externa, `RF-026` (`AC-032`) y `RNF-009` (`AC-044`, con datos necesarios definidos). Deben mantenerse comprobados C1 y C2.
- En todos los ciclos se registran evidencias de verificación y evaluación DCU, limitaciones y resultados. Los incrementos posteriores solo pueden mejorar la calificación según la rúbrica que se apruebe, y no por funcionalidades aisladas sin comprobar.
- Actualizar este documento cuando se concreten decisiones, selección, pruebas o evidencias. No confundir prioridad, selección, implementación y aceptación.
