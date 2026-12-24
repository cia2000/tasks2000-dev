# Contrato propuesto: objetivos y asociaciones

| Campo | Valor |
|---|---|
| Estado | Objetivos y asociaciones de tareas y citas implementados y comprobados en API; cuestiones adicionales pendientes |
| Alcance | [Ciclo 2](../../alcance.md) |
| Fuentes | [Decisiones de diseño](../decisiones.md), [modelo funcional](../../../../funcional/modelo-funcional.md), [arquitectura del ciclo](../../architecture/arquitectura.md) |
| Contrato relacionado | [Configuración horaria y citas](contrato-citas.md) |

Las operaciones de objetivos y de asociación de tareas y citas están
implementadas, incluida su asociación opcional al crear. Los ejemplos no
implican que el ciclo 2 esté completo.

## Objetivos

| Operación | Ruta propuesta | Propósito |
|---|---|---|
| `POST` | `/api/v1/objectives` | Crear un objetivo con nombre y prioridad. |
| `GET` | `/api/v1/objectives` | Listar los objetivos disponibles. |
| `GET` | `/api/v1/objectives/{id}` | Consultar un objetivo concreto. |
| `PATCH` | `/api/v1/objectives/{id}` | Modificar su nombre, prioridad o ambos. |

Ejemplo de creación:

```json
{
  "name": "Preparar curso",
  "priority": "HIGH"
}
```

Respuesta ilustrativa:

```json
{
  "id": "identificador-opaco",
  "name": "Preparar curso",
  "priority": "HIGH"
}
```

La API utilizará `HIGH`, `MEDIUM` y `LOW`; el cliente podrá presentarlos como
alta, media y baja. El nombre no puede quedar vacío tras eliminar los espacios
de los extremos. Se admiten nombres repetidos; la identidad no depende del
nombre. El ciclo 2 no incorpora jerarquías ni eliminación de objetivos.

En `POST`, `name` y `priority` son obligatorios y no admiten `null`; la
respuesta satisfactoria será `201`. En `PATCH` se envía uno o ambos campos;
se rechazan el cuerpo vacío y los valores `null`. Se rechazan campos
desconocidos. La consulta individual y la modificación devuelven `200`; el
listado devuelve un array JSON, `[]` si no hay objetivos.

Ante modificaciones simultáneas prevalece la última actualización aceptada,
sin control de versiones en este ciclo. Las consultas posteriores muestran los
valores vigentes.

## Asociación de tareas

La estructura de las respuestas de tareas del ciclo 1 se mantiene; el cliente
del ciclo 2 consulta la asociación por separado:

```http
GET /api/v1/tasks/{id}/objective
```

Ejemplo con objetivo:

```json
{
  "objective": {
    "id": "identificador-opaco",
    "name": "Preparar curso",
    "priority": "HIGH"
  }
}
```

Sin objetivo, la respuesta incluirá `"objective": null`. Se devuelven los datos
actuales del objetivo, incluidos cambios posteriores de nombre o prioridad.

Para asociar o cambiar el objetivo:

```http
PUT /api/v1/tasks/{id}/objective
```

```json
{
  "objectiveId": "identificador-opaco"
}
```

Para desvincular, se envía `"objectiveId": null` a la misma operación. El campo
es obligatorio: omitirlo produce un error de validación, no una desvinculación.
La respuesta `200` devolverá la asociación resultante con el objetivo actual o
`null`. Desvincular no elimina el objetivo ni la tarea y no altera la clasificación.

`POST /api/v1/tasks` admitirá también `objectiveId` opcional para asociar al
crear. Las peticiones anteriores que no incluyan ese campo seguirán siendo
válidas y la estructura de respuesta existente se conservará. Si el objetivo
indicado no existe, la creación se rechazará sin guardar la tarea.

## Asociación de citas

Las citas siguen el mismo criterio mediante:

```http
GET /api/v1/appointments/{id}/objective
PUT /api/v1/appointments/{id}/objective
```

La operación de creación de citas ya contempla `objectiveId` opcional. Al
consultar la relación se mostrarán los datos actuales del objetivo, no una
copia que pueda quedar desactualizada.

Las operaciones de tareas deben aplicarse a tareas ordinarias y las de citas a
citas; un identificador de otro tipo no debe permitir modificar accidentalmente
el elemento por la ruta equivocada. Se devuelve el mismo `404` que si no
existiera un recurso del tipo solicitado.

## Consulta de pendientes

Para el ciclo 2 se utilizan consultas separadas:

- `GET /api/v1/tasks?status=pending`: solo tareas ordinarias, conservando el
  formato que utiliza el cliente del ciclo 1.
- `GET /api/v1/appointments?status=pending`: citas pendientes ordenadas por
  instante de inicio, según el [contrato de citas](contrato-citas.md).

El cliente del ciclo 2 podrá identificar el tipo por la consulta y presentará
ambos conjuntos de forma accesible. No se añade por ahora una ruta conjunta.
Esta decisión debe comprobarse frente a `RF-005`, `AC-007` y `C2-AC-04`; no
presupone una pantalla concreta.

## Validación, errores y compatibilidad

- Cuerpo o campo inválido, nombre vacío o prioridad inválida: `422`,
  `VALIDATION_ERROR`; no se guarda el cambio.
- Tarea, cita u objetivo inexistente: `404`, respectivamente `TASK_NOT_FOUND`,
  `APPOINTMENT_NOT_FOUND` u `OBJECTIVE_NOT_FOUND`.
- Al intentar asociar un objetivo inexistente se conserva la relación anterior.
- Asociar o desvincular no modifica importancia ni urgencia.
- Cambiar nombre o prioridad de un objetivo se refleja en consultas posteriores.
- Los fallos de MongoDB utilizan `503`, `DATABASE_UNAVAILABLE` y el formato de
  error común existente.
- Si una respuesta de creación se pierde o no se confirma, el cliente informa
  de la incertidumbre, no afirma que se creó ni repite automáticamente la
  operación, y permite consultar antes de reintentar. No se han acordado claves
  de idempotencia.

Debe probarse que las peticiones y respuestas utilizadas por el cliente del
ciclo 1 siguen funcionando y que su consulta de tareas no devuelve citas. El
contrato deberá concretar la forma de los identificadores, los límites de
longitud y la necesidad de paginación, y definir pruebas de errores y
concurrencia, sin presentar el comportamiento como implementado.
