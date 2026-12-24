# Tasks2000: MVP y plan de ciclos

| Campo | Valor |
|---|---|
| Estado | Plan inicial; alcance detallado y rúbrica sujetos a concreción |
| Base | [Especificación ESP-REQ-001](requisitos.propuesta.md), [backlog de requisitos](backlog-requisitos.md), [visión](../../docs/vision/vision.md) |
| Proceso | Iterativo e incremental, con diseño centrado en las personas y uso móvil |

## Alcance del producto, MVP y entrega

Los requisitos válidos describen el producto, no obligaciones de implementación inmediata. El **MVP** incluye como mínimo la matriz de Eisenhower, la lista de citas, la relación de tareas con objetivos y la asignación automática de importancia y urgencia. La selección mínima siguiente es una propuesta de planificación; no supone que los demás requisitos hayan dejado de ser válidos.

La **entrega obligatoria del proyecto es el incremento del ciclo 1**, anterior al
MVP. El ciclo 2 es una ampliación opcional. El ciclo 3 queda también como
ampliación opcional que el alumnado puede completar por su cuenta partiendo
del cierre del ciclo 2, sin apoyo específico ni algoritmo proporcionados por el
profesorado para ese ciclo. Los incrementos voluntarios pueden mejorar la
calificación si están completos y comprobados. Implementar solo una parte del
MVP no equivale a completarlo.

## Plan de incrementos

| Ciclo | Objetivo y resultado | Requisitos y criterios seleccionados | Condición de cierre funcional |
|---|---|---|---|
| **1 — obligatorio** | Capturar y priorizar manualmente tareas en una matriz utilizable desde el móvil. | `RF-001` (`AC-001`, `AC-002`), `RF-011` (`AC-013`), `RF-012` (`AC-014`, `AC-015`, `AC-055`), `RNF-010` (`AC-052`), `RNF-001` aplicado al alcance del ciclo. Además, completar tareas: parte de `RF-004`, `AC-006` y `AC-054`, sin exigir reapertura. Detalle en [alcance del ciclo 1](../ciclos/ciclo-1/alcance.md). | Crear tareas con título obligatorio y descripción opcional; guardar sin clasificar; indicar y cambiar ambos valores manualmente; consultar los cuatro cuadrantes y las pendientes sin clasificar; completar una tarea y dejar de verla en pendientes; recuperar los datos al reabrir. |
| **2 — voluntario** | Añadir compromisos fijos y relación con objetivos, manteniendo el ciclo 1. | `RF-002` (`AC-003`), `RF-014` (`AC-018`), `RF-007` (`AC-009`, `AC-045`), `RF-009` (`AC-011`, `AC-046`); completar `RF-005` (`AC-007`) con tareas y citas. Detalle en [alcance del ciclo 2](../ciclos/ciclo-2/alcance.md). | Crear y consultar citas pendientes en orden de inicio; crear, consultar y modificar objetivos de un nivel; asociar y desvincular tareas y citas; conservar y recuperar los nuevos datos confirmados en el mismo dispositivo. |
| **3 — voluntario y autónomo; completa el MVP** | El alumnado puede ampliar el ciclo 2 cerrado con propuestas automáticas de importancia y urgencia, conservando clasificación manual y demás incrementos. No se proporcionará apoyo específico ni algoritmo para C3; el mecanismo corresponde al alumnado. | `RF-033` (`AC-051`, pendiente de concreción), `RF-028` (`AC-034`), `RF-037` (`AC-068`, sujeto a definir los datos necesarios); si se usa IA externa, `RF-026` (`AC-032`) y `RNF-009` (`AC-044`). | La persona solicita y revisa una propuesta y decide si se aplica; se comprueba la automatización con criterios previamente definidos y se mantienen matriz, citas y objetivos. Solo entonces podrá considerarse alcanzado el MVP. |

La selección de `RNF-001` en el ciclo 1 cubre registro y consulta de tareas a 360 × 800 sin desplazamiento horizontal ni controles inaccesibles, según `AC-036` en lo aplicable. La actualización general de tareas de `AC-036` no se exige en este ciclo: la actualización de clasificación y estado sí forma parte de su alcance. `RF-004`, `RF-005` y `RNF-001` no se declaran completos por esas partes.

La persistencia del ciclo 1 (`RNF-010`) no exige cuentas, servidor ni sincronización y no satisface por sí sola `RNF-005`, que contempla recuperación mediante cuenta. En el ciclo 2, la conservación de citas, objetivos y asociaciones al reabrir es una condición adicional del incremento, no el cumplimiento completo de `RNF-005`.

Quedan fuera de la entrega obligatoria citas, objetivos, autenticación, orden avanzado dentro de cuadrantes (`RF-013`), recordatorios, horarios y automatización. La lista no invalida esos requisitos. La distribución y detalle de ciclos posteriores al MVP quedan abiertos.

## Automatización: decisiones pendientes

`RF-033` expresa la capacidad de producto, no una solución técnica terminada. Antes de implementar y verificar el ciclo 3 deben acordarse como mínimo los datos de entrada, el mecanismo de asignación (algoritmo o IA), el comportamiento ante información insuficiente y ejemplos con resultados verificables. La propuesta requiere confirmación antes de aplicarse; rechazarla conserva los valores anteriores. Si se usa IA externa, deben definirse los datos necesarios y comprobarse las salvaguardas de transparencia y minimización. Hasta concretar `AC-051`, este no es una prueba ejecutable y no puede darse por cumplido `RF-033`. La asistencia de planificación basada en IA (`RF-027`) es independiente y queda para el futuro.

## Trabajo y comprobación en cada ciclo

Cada ciclo comprende, a escala proporcionada: comprensión del contexto y escenario de uso; diseño del flujo móvil; implementación; verificación de los criterios seleccionados y de que los incrementos anteriores siguen funcionando; evaluación del prototipo con personas usuarias o representantes adecuados; registro de resultados, limitaciones y mejoras. Las pruebas de aceptación verifican el comportamiento; la evaluación con personas aporta evidencia sobre su uso, sin convertir por sí sola las hipótesis en hechos.

Para cerrar un incremento deben entregarse el prototipo ejecutable, instrucciones para ejecutarlo, diseño y decisiones esenciales, requisitos y criterios aplicables, y evidencias localizables de las pruebas y de la evaluación DCU. Los fallos o criterios no superados se registran; no se presenta como completo un incremento que no alcance sus condiciones de cierre. La prueba con cinco participantes de `RNF-008` no se exige automáticamente en el ciclo 1 ni se declara satisfecha por una evaluación más reducida.

La mejora de calificación se asociará a **incrementos posteriores completos y comprobados**, no simplemente a funcionalidades aisladas. Los pesos, niveles y tratamiento de entregas parciales se fijarán en una rúbrica posterior; no se asignan aquí puntos ni se garantiza una calificación concreta.
