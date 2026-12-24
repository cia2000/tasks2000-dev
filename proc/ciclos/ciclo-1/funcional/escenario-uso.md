# Ciclo 1: escenario de uso

| Campo | Valor |
|---|---|
| Estado | Escenario de análisis propuesto; no observado ni evaluado |
| Alcance | [Ciclo 1](../alcance.md) |
| Referencias | [Visión y persona Anna](../../../../docs/vision/vision.md), [hallazgos de Anna](../../../research/users/Anna/hallazgos.md), [especificación](../../../requirements/requisitos.propuesta.md) |

## Contexto y objetivo

Anna necesita anotar asuntos para no olvidarlos y decidir cuáles requieren atención. Como escenario de diseño, imaginamos que recuerda una tarea mientras espera o se desplaza y tiene su teléfono disponible. No se afirma que este episodio haya sido observado ni que Anna haya utilizado el prototipo.

Su objetivo inmediato es **conservar la tarea con poco esfuerzo** y, cuando pueda valorar su importancia y urgencia, encontrarla junto a las demás pendientes para decidir qué hacer. El ciclo no pretende demostrar que la matriz, por sí sola, resuelve el olvido o la planificación.

## Situación inicial

Anna dispone del prototipo en su dispositivo y recuerda un asunto pendiente. Puede haber tareas registradas o no. No necesita conocer una fecha ni asociar el asunto a un objetivo para anotarlo. En la implementación de referencia, el cliente necesita conexión con la API para consultar y guardar datos.

## Recorrido principal

1. Anna introduce un título que identifica la tarea y, si lo desea, una descripción.
2. Decide guardar sin indicar aún importancia ni urgencia.
3. Posteriormente consulta la matriz y accede a las tareas pendientes sin clasificar.
4. Indica si la tarea es importante y si es urgente; la encuentra en el cuadrante correspondiente.
5. Cuando termina el asunto, marca la tarea como completada y deja de verla entre las pendientes.
6. Al cerrar y volver a abrir el prototipo en el mismo dispositivo, los datos confirmados permanecen guardados.

## Variantes relevantes

| Situación | Resultado esperado | Referencias |
|---|---|---|
| Anna ya conoce importancia y urgencia. | Puede indicarlas manualmente; la tarea aparece en el cuadrante correspondiente. El diseño del momento exacto de selección queda abierto. | `RF-011`, `RF-012`; `C1-AC-03`, `C1-AC-04` |
| Cambia de opinión sobre una clasificación. | Puede cambiar ambos valores y consultar la ubicación resultante. | `RF-011`, `RF-012`; `C1-AC-03`, `C1-AC-04` |
| Intenta guardar un título vacío o con solo espacios. | La tarea no se crea y se indica el dato que falta. | `RF-001`; `C1-AC-02` |
| No hay tareas pendientes. | La consulta muestra un estado vacío. | `RF-012`; `C1-AC-04` |
| Completa una tarea sin clasificar. | Deja de mostrarse entre las pendientes y queda registrada como completada. | Parte de `RF-004`; `C1-AC-06` |

## Resultado y límites

Al reabrir el cliente en el mismo dispositivo y conectar con el servicio, se recuperan las tareas confirmadas con su estado y clasificación o ausencia de ella. La implementación de referencia persiste los datos mediante la API y MongoDB; no ofrece funcionamiento sin conexión. El ciclo no incluye reapertura de tareas, citas, objetivos ni clasificación automática. Esta persistencia no acredita recuperación mediante cuenta ni sincronización.

## Cuestiones para contrastar en el diseño

- ¿Comprende la persona la diferencia entre una tarea sin clasificar y cada cuadrante?
- ¿Encuentra con facilidad las tareas sin clasificar desde la matriz?
- ¿Entiende qué ocurre cuando marca una tarea como completada?
- ¿Resulta proporcionado el esfuerzo de captura y consulta en un contexto móvil?

Son preguntas para la evaluación posterior, no requisitos adicionales ni resultados ya obtenidos.
