# Alcance del ciclo 1

| Campo | Valor |
|---|---|
| Proyecto | Tasks2000 |
| Ciclo | 1 |
| Estado | Cerrado por decisión del promotor, aceptando que la representatividad del equipo evaluador no está acreditada |
| Fuentes | [Especificación de requisitos v0.6](../../requirements/requisitos.propuesta.md), [backlog](../../requirements/backlog-requisitos.md), [plan de ciclos](../../requirements/plan-ciclos.md) |
| Proceso | Iterativo e incremental, centrado en el usuario |

## Objetivo

Diseñar, implementar y evaluar un primer prototipo móvil que permita capturar tareas, clasificarlas manualmente por importancia y urgencia, consultarlas mediante la matriz de Eisenhower y marcarlas como completadas. Las tareas y los cambios confirmados deben conservarse al cerrar y volver a abrir el prototipo en el mismo dispositivo.

El incremento es anterior al MVP completo. El prototipo implementa las
operaciones principales seleccionadas; la verificación funcional ha sido
comunicada como satisfactoria por el responsable. Su documentación y la
evaluación no acreditan automáticamente los requisitos completos.

## Alcance funcional

| Requisito | Alcance seleccionado para el ciclo | Cobertura |
|---|---|---|
| `RF-001` | Registrar una tarea ordinaria con título obligatorio y descripción opcional; sin exigir fecha, objetivo ni clasificación. | Completa |
| `RF-011` | Indicar y modificar manualmente importancia y urgencia. | Completa |
| `RF-012` | Mostrar los cuatro cuadrantes y una sección identificada de pendientes sin clasificar, separada y accesible desde la matriz. | Comportamiento de tareas incluido; comprobación de citas diferida. |
| `RF-004` | Marcar una tarea pendiente como completada y retirarla de las vistas de pendientes. | Parcial: reabrir queda fuera. |

La consulta de tareas pendientes se realiza mediante la matriz y la sección de tareas sin clasificar. Esa consulta **no supone el cumplimiento completo de `RF-005`**, que también incluye citas.

## Condiciones de calidad

| Requisito | Alcance seleccionado para el ciclo | Cobertura |
|---|---|---|
| `RNF-010` | Conservar tareas, estado y clasificación confirmados entre el cierre y la reapertura del prototipo en el mismo dispositivo. | Completa |
| `RNF-001` | Permitir registrar y consultar tareas y cambiar su clasificación o estado a 360 × 800 píxeles, sin desplazamiento horizontal de página ni controles necesarios inaccesibles. | Parcial: la actualización general de tareas queda fuera. |

La conservación en el mismo dispositivo no exige cuentas, servidor ni sincronización y no equivale al cumplimiento de `RNF-005`.

## Criterios de aceptación del incremento

Los identificadores `C1-AC-...` identifican comprobaciones de este ciclo; no
sustituyen los criterios de la especificación. El responsable ha comunicado
que completó con éxito la verificación funcional. Las referencias y limitaciones
de la evidencia disponible se recogen en los
[resultados consolidados](verificacion/resultados-consolidados.md).

| ID | Referencia | Comprobación |
|---|---|---|
| C1-AC-01 | `RF-001`, `AC-001` | Con un título no vacío y sin descripción, fecha, objetivo ni clasificación, al confirmar se crea una tarea pendiente recuperable y sin clasificar. Si se introduce una descripción, se conserva. |
| C1-AC-02 | `RF-001`, `AC-002` | Con título vacío o formado solo por espacios no se crea la tarea y se indica el dato que falta, exista o no descripción. |
| C1-AC-03 | `RF-011`, `AC-013` | Se pueden indicar y cambiar manualmente los valores importante/no importante y urgente/no urgente de una tarea ordinaria. |
| C1-AC-04 | `RF-012`, `AC-014`, `AC-015` | Con tareas pendientes de las cuatro combinaciones, cada una aparece solo en su cuadrante. Una tarea sin ambos valores aparece sin clasificar y, al indicar ambos, pasa al cuadrante correspondiente. Las tareas completadas no aparecen en los cuadrantes de pendientes; si no hay tareas se muestra un estado vacío. |
| C1-AC-05 | `RF-012`, `AC-055` | Desde la matriz se accede a una sección identificada y separada de los cuatro cuadrantes que muestra las tareas pendientes sin clasificar. |
| C1-AC-06 | Parte de `RF-004`, `AC-006` y `AC-054` | Al completar una tarea pendiente, tanto si estaba clasificada como si no, deja de aparecer en las vistas de pendientes y queda registrada como completada. No se exige reabrirla ni consultar una lista de completadas en este ciclo. |
| C1-AC-07 | `RNF-010`, `AC-052` | Tras crear una tarea, clasificarla y cerrar y volver a abrir el prototipo en el mismo dispositivo, se recuperan su título, descripción si existe, estado y clasificación confirmados. Una tarea sin clasificar permanece recuperable sin clasificación. |
| C1-AC-08 | Parte de `RNF-001`, `AC-036` | A 360 × 800 píxeles se pueden registrar y consultar tareas y cambiar su clasificación y estado sin desplazamiento horizontal de página y con los controles necesarios accesibles. |

La prueba del ciclo sobre `RF-012` no requiere crear citas: la exclusión de citas de la matriz se comprobará cuando estas se incorporen, por lo que `AC-015` no se declara completamente superado en este ciclo. `C1-AC-06` no verifica la reapertura exigida por `RF-004`; `C1-AC-08` no verifica toda la actualización general de `RNF-001`. Ninguna de estas comprobaciones parciales acredita por sí sola el requisito completo.

## Fuera del alcance del ciclo

- Reabrir tareas, consultar una lista de completadas y modificar o eliminar tareas de forma general.
- Citas, objetivos y asociaciones entre ambos y las tareas.
- Orden avanzado dentro de los cuadrantes (`RF-013`).
- Clasificación automática, asistencia de planificación con IA, horarios y recordatorios.
- Cuentas, recuperación mediante cuenta y sincronización. No se exige servidor
  para el alcance funcional; la implementación de referencia utiliza uno.

Estos elementos permanecen en la especificación y el backlog según su estado, salvo los requisitos expresamente retirados.

## Cierre del ciclo

Las condiciones normales de cierre exigen un prototipo ejecutable, evidencias
de verificación y evaluación de uso con personas usuarias o representantes.
La evaluación de uso se ha cerrado como satisfactoria según la valoración
comunicada por el promotor y su equipo, con los límites indicados en el
[registro de evaluación](evaluacion/resultados.md). No consta si representan
al público objetivo. El promotor ha decidido [cerrar el ciclo](acta-cierre.md)
aceptando expresamente que esa condición no está acreditada. El cierre
documental excepcional anterior permanece [revocado](cierre.md).

El diseño de interfaz, la elección técnica y el protocolo de evaluación se han
desarrollado durante el ciclo. La prueba específica de `RNF-008` no se considera
satisfecha por defecto.

Los artefactos específicos del ciclo se mantienen en este directorio. La especificación, el backlog y los demás artefactos comunes se actualizan en sus ubicaciones de `proc/` cuando sea necesario.

## Artefactos de análisis

- [Escenario de uso](funcional/escenario-uso.md).
- [Modelo funcional común](../../funcional/modelo-funcional.md): casos `CU-001` a `CU-005` en el alcance indicado en su catálogo.
- [Flujos de interacción](funcional/flujos-interaccion.md).
- [Arquitectura específica del ciclo 1](architecture/arquitectura.md), basada en el [modelo arquitectónico consolidado](../../architecture/modelo-arquitectonico.md).
