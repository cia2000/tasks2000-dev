# Ciclo 2: escenario de uso

| Campo | Valor |
|---|---|
| Estado | Escenario de análisis propuesto; no observado ni evaluado |
| Alcance | [Ciclo 2](../alcance.md) |
| Referencias | [Visión de Anna](../../../../docs/vision/vision.md), [modelo funcional común](../../../funcional/modelo-funcional.md), [decisiones de diseño](../diseno/decisiones.md) |

## Contexto y objetivo

Como escenario de diseño, imaginamos que Anna quiere conservar un compromiso
con hora fija y relacionarlo con algo que desea conseguir. Tiene a mano un
dispositivo móvil y acceso al servicio. Este episodio **no se presenta como
observado**, ni implica que Anna haya usado o validado el prototipo.

Su objetivo es registrar y localizar la cita, asociarla opcionalmente a un
objetivo y volver a consultar la información confirmada sin perder los
pendientes existentes del ciclo 1.

## Situación inicial

El servicio dispone de una zona horaria configurada y el cliente puede acceder
a él. Puede haber tareas u objetivos existentes; una tarea anterior puede
carecer de objetivo. La persona puede crear un objetivo nuevo antes de
asociarlo o utilizar uno existente.

## Recorrido principal

1. Anna crea un objetivo de un nivel con nombre y prioridad.
2. Registra una cita con título, fecha y hora local de inicio y, si desea,
   descripción. El sistema informa de la zona configurada.
3. Asocia la cita al objetivo y confirma. La asociación puede ofrecerse durante
   el registro o posteriormente; este escenario no fija la interacción.
4. Consulta los pendientes: distingue tareas y citas, y encuentra la cita en
   una lista separada ordenada por inicio.
5. Cambia la prioridad del objetivo y comprueba sus datos actuales al consultar
   la relación con la cita.
6. Desvincula la cita del objetivo. Ambos elementos permanecen disponibles.
7. Al cerrar y reabrir el cliente y volver a conectar, recupera los datos y
   relaciones confirmados.

## Variantes relevantes

| Situación | Resultado esperado | Referencias |
|---|---|---|
| Falta el título, la fecha o la hora, o el inicio es inválido. | No se crea la cita y se informa de la causa. | `CU-006`, `C2-AC-02` |
| La hora local no existe o es ambigua. | Se explica el problema y se pide otra hora no ambigua. | `CU-006`, `C2-DIS-05` |
| No hay objetivos o Anna no desea asociar uno. | Puede guardar la tarea o cita sin objetivo. | `CU-006`, `CU-011`, `C2-AC-07` |
| Dos objetivos comparten nombre. | Se conservan como objetivos distintos; la interacción debe permitir seleccionar el deseado. | `CU-009`, `C2-DIS-02` |
| Una cita es pendiente. | Aparece en su lista y no en la matriz de tareas ordinarias. | `CU-002`, `CU-007`, `C2-AC-03` |
| Falla la conexión o el guardado. | Se informa y no se presenta la operación como confirmada. | `CU-006`, `CU-010`–`CU-012` |

## Límites

El escenario no incluye modificar o completar citas, eliminar objetivos,
convertir tipos ni usar clasificación automática. La entrega parte de una base
vacía sin migrar los datos de prueba anteriores, según
[`C2-DIS-04`](../diseno/decisiones.md#c2-dis-04--inicialización-desde-una-base-vacía).
El almacenamiento mediante API y MongoDB requiere conexión y no acredita
recuperación por cuenta ni sincronización.

## Cuestiones para el diseño y la evaluación

- ¿Comprende la persona la zona horaria con la que se creará la cita?
- ¿Encuentra y distingue tareas, citas y objetivos con nombres iguales?
- ¿Comprende que desvincular no elimina el objetivo ni la tarea o cita?
- ¿Puede completar los recorridos en una pantalla móvil sin perder contexto?

Estas preguntas no son resultados de evaluación ni requisitos adicionales.
