# Contrato propuesto: configuración horaria y citas

| Campo | Valor |
|---|---|
| Estado | Configuración, citas y sus asociaciones implementadas y comprobadas en API; comprobaciones integrales y cuestiones adicionales pendientes |
| Alcance | [Ciclo 2](../../alcance.md) |
| Fuentes | [Decisiones de diseño](../decisiones.md), [modelo funcional](../../../../funcional/modelo-funcional.md), [arquitectura del ciclo](../../architecture/arquitectura.md) |

Este contrato describe el diseño validado y las operaciones implementadas en
el servicio. La verificación del cliente y del incremento completo sigue pendiente.

## Configuración horaria

`GET /api/v1/configuration` proporciona la zona del servicio para crear citas
nuevas:

```json
{
  "appointmentTimeZone": "Europe/Madrid"
}
```

La zona del ejemplo es ilustrativa. Si la configuración falta o es inválida,
se prevé una respuesta `503` con `TIME_ZONE_UNAVAILABLE`. El
problema no debe impedir innecesariamente el uso de operaciones del ciclo 1
que no necesitan zona horaria.

La implementación lee `APPOINTMENT_TIME_ZONE` al arrancar, sin valor por
defecto. La interpretación y comparación temporal están integradas con la
creación y persistencia de citas.

## Crear cita

`POST /api/v1/appointments` admite título obligatorio, descripción opcional,
fecha y hora locales, la zona que el cliente mostró y objetivo opcional:

```json
{
  "title": "Tutoría",
  "description": "Revisar el proyecto",
  "localStart": "2027-04-15T10:00",
  "expectedTimeZone": "Europe/Madrid",
  "objectiveId": null
}
```

`title`, `localStart` y `expectedTimeZone` son obligatorios y no admiten
`null`. `description` y `objectiveId` pueden omitirse o ser `null`. El título
se recorta y se rechaza si queda vacío; se rechazan campos desconocidos.

| Campo | Formato validado |
|---|---|
| `localStart` | Fecha y hora locales `AAAA-MM-DDTHH:MM`, con precisión de un minuto, sin segundos, desplazamiento ni sufijo `Z`. Se rechazan fechas imposibles y horas fuera de rango. |
| `expectedTimeZone` | Identificador de zona IANA obtenido de la configuración, como `Europe/Madrid`. |
| `startInstant` | Instante UTC en RFC 3339, con segundos y sufijo `Z`. |
| `startTimeZone` | Identificador IANA de la zona utilizada al crear la cita. |

El servicio valida el título, la fecha y hora y, si se indica, que exista el
objetivo. Compara la zona esperada con la configuración que utiliza para
interpretar la cita. Si no coincide, devuelve `409` con `TIME_ZONE_CHANGED` y
**no crea la cita**; el cliente debe actualizar la configuración, informar y
solicitar una nueva confirmación. El servicio tomará una única referencia de la
zona configurada por operación, comprobará que coincide con la esperada y usará
esa misma zona para interpretar y guardar. La configuración se captura al
principio de la operación; la zona y el instante resultantes se persisten.

Ante una hora local inexistente o ambigua se rechaza la petición y se pide otra
hora; no se escoge una ocurrencia silenciosamente. Si el objetivo indicado no
existe, se rechaza la creación sin guardar la cita. Ante un fallo de persistencia
no se presenta la creación como confirmada.

Respuesta ilustrativa de creación:

```json
{
  "id": "identificador-opaco",
  "type": "FIXED",
  "title": "Tutoría",
  "description": "Revisar el proyecto",
  "status": "pending",
  "startInstant": "2027-04-15T08:00:00Z",
  "startTimeZone": "Europe/Madrid",
  "objective": null
}
```

La respuesta satisfactoria prevista es `201`. El inicio es un instante
inequívoco y se conserva la zona original; `objective` contiene los datos
actuales del objetivo o `null`, según el
[contrato de objetivos](contrato-objetivos.md).

## Consultar citas

- `GET /api/v1/appointments?status=pending` devuelve las citas pendientes en
  orden de instante de inicio, con información para mostrar el inicio en su
  zona original y, si existe, el objetivo actual. Si no hay citas, devuelve una
  un array JSON vacío (`[]`). No se garantiza el orden relativo entre instantes iguales.
- `GET /api/v1/appointments/{id}` recupera una cita concreta; si no existe,
  devuelve `404`.

No se incluyen operaciones para modificar, eliminar, completar o convertir citas.
La consulta de pendientes y las asociaciones se recogen en el
[contrato propuesto de objetivos](contrato-objetivos.md): se utilizarán
consultas separadas para tareas ordinarias y citas, y el cliente podrá identificar
el tipo a partir de la consulta.

## Errores

Se mantiene la estructura común de la API:

```json
{
  "error": {
    "code": "TIME_ZONE_CHANGED",
    "message": "La zona configurada ha cambiado. Revisa la hora antes de continuar.",
    "details": []
  }
}
```

| Situación | Respuesta propuesta |
|---|---|
| Datos obligatorios ausentes o inválidos | `422`, `VALIDATION_ERROR`. |
| Hora local inexistente | `422`, `LOCAL_TIME_NONEXISTENT`. |
| Hora local ambigua | `422`, `LOCAL_TIME_AMBIGUOUS`. |
| Zona esperada distinta de la configurada | `409`, `TIME_ZONE_CHANGED`; no se crea la cita. |
| Zona configurada ausente o inválida | `503`, `TIME_ZONE_UNAVAILABLE`. |
| Objetivo indicado inexistente | `404`, `OBJECTIVE_NOT_FOUND`; rechazo sin crear. |
| Cita inexistente o identificador de otro tipo | `404`, `APPOINTMENT_NOT_FOUND`. |
| MongoDB no disponible | `503`, `DATABASE_UNAVAILABLE`, código existente. |

El código identifica el error para el cliente; el mensaje es explicativo. Si
una respuesta de creación se pierde o no se confirma, el cliente informará de
la incertidumbre, sin afirmar que se creó ni repetir automáticamente la
operación; permitirá consultar antes de reintentar. No se han acordado claves
de idempotencia para este ciclo.

Los límites de longitud, la forma exacta de identificadores y la necesidad de
paginación siguen pendientes.

## Compatibilidad del ciclo 1

Las operaciones y campos usados por el cliente anterior se conservan. La
creación de tareas ordinarias seguirá aceptando sus peticiones actuales;
`GET /api/v1/tasks?status=pending` seguirá devolviendo solo tareas ordinarias,
aunque se comparta colección con las citas. Las operaciones del ciclo 1 no
deben tratar accidentalmente citas como tareas ordinarias.

La regresión se comprobará con datos nuevos y el cliente anterior conforme a
[`C2-DIS-04`](../decisiones.md#c2-dis-04--inicialización-desde-una-base-vacía);
no se migran datos anteriores. Mantener las mismas rutas no demuestra por sí
solo la compatibilidad.
