# Tasks2000: MVP y plan de ciclos

| Campo | Valor |
|---|---|
| Estado | Plan inicial; alcance detallado y rúbrica sujetos a concreción |
| Base | [Especificación ESP-REQ-001](requisitos.propuesta.md), [backlog de requisitos](backlog-requisitos.md), [visión](../docs/vision/vision.md) |
| Proceso | Iterativo e incremental, con diseño centrado en las personas y uso móvil |

## Alcance del producto, MVP y entrega

Los requisitos válidos describen el producto, no obligaciones de implementación inmediata. El **MVP** incluye como mínimo la matriz de Eisenhower, la lista de citas, la relación de tareas con objetivos y la asignación automática de importancia y urgencia. La selección mínima siguiente es una propuesta de planificación; no supone que los demás requisitos hayan dejado de ser válidos.

La **entrega obligatoria del proyecto es el incremento del ciclo 1**, anterior al MVP. Los ciclos 2 y 3 son voluntarios para la entrega académica y pueden mejorar la calificación si sus incrementos están completos y comprobados. Implementar solo una parte del MVP no equivale a completarlo.

## Plan de incrementos

| Ciclo | Objetivo y resultado | Requisitos y criterios seleccionados | Condición de cierre funcional |
|---|---|---|---|
| **1 — obligatorio** | Capturar y priorizar manualmente tareas en una matriz utilizable desde el móvil. | `RF-001` (`AC-001`, `AC-002`), `RF-011` (`AC-013`), `RF-012` (`AC-014`, `AC-015`), `RNF-010` (`AC-052`), `RNF-001` aplicado al alcance del ciclo. Además, completar tareas: parte de `RF-004` y `AC-006`, sin exigir reapertura. | Crear tareas con título obligatorio y descripción opcional; guardar sin clasificar; indicar y cambiar ambos valores manualmente; consultar los cuatro cuadrantes y las pendientes sin clasificar; completar una tarea y dejar de verla en pendientes; recuperar los datos al reabrir. |
| **2 — voluntario** | Añadir compromisos fijos y relación con objetivos, manteniendo el ciclo 1. | `RF-002` (`AC-003`), `RF-014` (`AC-018`), `RF-007` (`AC-009`, `AC-045`), `RF-009` (`AC-011`, `AC-046`); completar `RF-005` (`AC-007`) con tareas y citas. | Crear y consultar citas pendientes en orden de inicio; crear, consultar y modificar objetivos de un nivel; asociar y desvincular tareas y citas; conservar y recuperar los nuevos datos confirmados en el mismo dispositivo. |
| **3 — voluntario; completa el MVP** | Añadir asignación automática de importancia y urgencia, conservando clasificación manual y demás incrementos. | `RF-033` (`AC-051`, pendiente de concreción), más salvaguardas y criterios aplicables según la solución acordada. | La asignación automática funciona y se comprueba con criterios previamente definidos; se mantienen matriz, citas y objetivos. Solo entonces podrá considerarse alcanzado el MVP. |

La selección de `RNF-001` en el ciclo 1 cubre registro y consulta de tareas a 360 × 800 sin desplazamiento horizontal ni controles inaccesibles, según `AC-036` en lo aplicable. La actualización general de tareas de `AC-036` no se exige en este ciclo: la actualización de clasificación y estado sí forma parte de su alcance. `RF-004`, `RF-005` y `RNF-001` no se declaran completos por esas partes.

La persistencia del ciclo 1 (`RNF-010`) no exige cuentas, servidor ni sincronización y no satisface por sí sola `RNF-005`, que contempla recuperación mediante cuenta. En el ciclo 2, la conservación de citas, objetivos y asociaciones al reabrir es una condición adicional del incremento, no el cumplimiento completo de `RNF-005`.

Quedan fuera de la entrega obligatoria citas, objetivos, autenticación, orden avanzado dentro de cuadrantes (`RF-013`), recordatorios, horarios y automatización. La lista no invalida esos requisitos. La distribución y detalle de ciclos posteriores al MVP quedan abiertos.

## Automatización: decisiones pendientes

`RF-033` expresa la capacidad de producto, no una solución técnica terminada. Antes de implementar y verificar el ciclo 3 deben acordarse como mínimo los datos de entrada, el mecanismo de asignación (algoritmo o IA), el comportamiento ante información insuficiente y ejemplos con resultados verificables. También deben concretarse la interacción con la clasificación manual y las salvaguardas de privacidad que correspondan, especialmente si se utiliza un servicio externo. Hasta entonces `AC-051` no es una prueba ejecutable y no puede darse por cumplido `RF-033`.

## Trabajo y comprobación en cada ciclo

Cada ciclo comprende, a escala proporcionada: comprensión del contexto y escenario de uso; diseño del flujo móvil; implementación; verificación de los criterios seleccionados y de que los incrementos anteriores siguen funcionando; evaluación del prototipo con personas usuarias o representantes adecuados; registro de resultados, limitaciones y mejoras. Las pruebas de aceptación verifican el comportamiento; la evaluación con personas aporta evidencia sobre su uso, sin convertir por sí sola las hipótesis en hechos.

Para cerrar un incremento deben entregarse el prototipo ejecutable, instrucciones para ejecutarlo, diseño y decisiones esenciales, requisitos y criterios aplicables, y evidencias localizables de las pruebas y de la evaluación DCU. Los fallos o criterios no superados se registran; no se presenta como completo un incremento que no alcance sus condiciones de cierre. La prueba con cinco participantes de `RNF-008` no se exige automáticamente en el ciclo 1 ni se declara satisfecha por una evaluación más reducida.

La mejora de calificación se asociará a **incrementos posteriores completos y comprobados**, no simplemente a funcionalidades aisladas. Los pesos, niveles y tratamiento de entregas parciales se fijarán en una rúbrica posterior; no se asignan aquí puntos ni se garantiza una calificación concreta.
