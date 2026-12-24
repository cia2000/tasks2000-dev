# Servicio de datos Tasks2000

API REST desarrollada con **Python y FastAPI** que utiliza MongoDB para guardar
tareas, citas y objetivos. El cliente Flutter se comunica con ella mediante
HTTP y JSON.

El servicio permite:

- Crear, consultar, clasificar y completar tareas ordinarias.
- Crear y consultar citas pendientes, ordenadas por su instante de inicio.
- Crear, consultar y modificar objetivos de un nivel.
- Asociar o desvincular opcionalmente un objetivo de una tarea o cita.

Las tareas y las citas comparten la colección `tasks`, pero sus operaciones y
consultas están separadas. Los objetivos se guardan en `objectives`. No se
implementan la edición o eliminación general de tareas y citas, la finalización
de citas, la eliminación de objetivos ni la conversión entre tareas y citas.

## Inicio con Docker Compose

Desde este directorio (`dev/backend/data-service/`), con Docker y Docker Compose
disponibles:

```bash
APPOINTMENT_TIME_ZONE=Europe/Madrid \
  docker compose -f ../../deploy/compose/compose.yaml up --build -d
```

La API estará disponible en `http://127.0.0.1:8000` con la configuración
predeterminada. MongoDB utiliza un volumen persistente: **arrancar Compose no
vacía la base de datos**. Para detener los servicios sin borrar sus datos:

```bash
docker compose -f ../../deploy/compose/compose.yaml stop
```

> La versión actual crea tareas con tipo `ANYTIME` y consulta solo ese tipo.
> Las tareas anteriores sin tipo no aparecerán; no se incluye una migración.
> Antes de limpiar cualquier base, identifica la instancia y su contenido y
> confirma expresamente qué datos se pueden borrar.

### Configuración

| Variable | Función | Valor predeterminado |
|---|---|---|
| `APPOINTMENT_TIME_ZONE` | Zona IANA usada para interpretar citas nuevas, por ejemplo `Europe/Madrid`. | Sin valor. |
| `MONGODB_URI` | Dirección de MongoDB para el proceso de la API. | `mongodb://127.0.0.1:27017` en ejecución local; Compose utiliza `mongodb://mongodb:27017`. |
| `MONGODB_DATABASE` | Nombre de la base MongoDB. | `tasks2000`. |
| `CORS_ORIGINS` | Orígenes web permitidos, separados por comas. | `http://localhost:3000`. |
| `API_PORT` | Puerto publicado por Compose para la API. | `8000`. |
| `MONGODB_PORT` | Puerto publicado por Compose para MongoDB. | `27017`. |

La zona se lee al arrancar el servicio. Si falta o no es válida, la consulta
de configuración y la creación de citas devuelven `503 TIME_ZONE_UNAVAILABLE`;
las operaciones de tareas que no necesitan la zona siguen disponibles. Un cambio
de zona afecta a citas nuevas, no al instante ni a la zona original de las ya
guardadas.

Para ejecución local sin Compose, configuración de puertos y preparación del
entorno Python, consulta la [guía de desarrollo](../../../docs/guides/development.md).
La configuración de desarrollo no incluye autenticación y no es apropiada para
exponer datos privados en producción.

## Documentación y puntos de entrada

- Documentación interactiva: [`/docs`](http://127.0.0.1:8000/docs).
- Esquema generado por el servicio: [`/openapi.json`](http://127.0.0.1:8000/openapi.json).
- Copia versionada: [`docs/api/openapi.json`](../../../docs/api/openapi.json).

| Método | Ruta | Función |
|---|---|---|
| `GET` | `/health/live` | Indica que el proceso responde. |
| `GET` | `/health/ready` | Comprueba la conexión con MongoDB. |
| `GET` | `/api/v1/configuration` | Devuelve la zona configurada para citas nuevas. |
| `POST` | `/api/v1/tasks` | Crea una tarea; admite objetivo opcional. |
| `GET` | `/api/v1/tasks?status=pending` | Lista las tareas ordinarias pendientes. |
| `GET` | `/api/v1/tasks/{id}` | Consulta una tarea por identificador. |
| `PATCH` | `/api/v1/tasks/{id}/classification` | Cambia importancia y urgencia de una tarea pendiente. |
| `PATCH` | `/api/v1/tasks/{id}/complete` | Marca una tarea como completada. |
| `GET`, `PUT` | `/api/v1/tasks/{id}/objective` | Consulta o cambia el objetivo de una tarea. |
| `POST`, `GET` | `/api/v1/objectives` | Crea o lista objetivos. |
| `GET`, `PATCH` | `/api/v1/objectives/{id}` | Consulta o modifica un objetivo. |
| `POST` | `/api/v1/appointments` | Crea una cita; admite objetivo opcional. |
| `GET` | `/api/v1/appointments?status=pending` | Lista las citas pendientes por instante de inicio. |
| `GET` | `/api/v1/appointments/{id}` | Consulta una cita por identificador. |
| `GET`, `PUT` | `/api/v1/appointments/{id}/objective` | Consulta o cambia el objetivo de una cita. |
| `GET` | `/api/v1/reports` | Ejemplo didáctico: devuelve siempre `[]`; no consulta informes. |

El parámetro `status=pending` es obligatorio en las listas de tareas y citas.
Las citas no aparecen en la lista de tareas ordinarias.

## Ejemplos con `curl`

Los siguientes comandos son para Bash. Usan una API accesible en el puerto
predeterminado y **crean y modifican datos** en la base configurada. Utiliza
una instancia de desarrollo o pruebas apropiada.

```bash
BASE=http://127.0.0.1:8000
```

Si has cambiado `API_PORT`, ajusta `BASE`. En las respuestas de creación copia
el valor de `id` en las variables indicadas antes de ejecutar los comandos que
lo utilizan. `curl -i` muestra el código HTTP y la respuesta.

### Comprobar el servicio

```bash
curl -i "$BASE/health/live"
curl -i "$BASE/health/ready"
curl -i "$BASE/api/v1/configuration"
curl -i "$BASE/api/v1/reports"
```

Con MongoDB disponible, `/health/ready` devuelve `{"status":"ok"}`. La
configuración devuelve, por ejemplo, `{"appointmentTimeZone":"Europe/Madrid"}`.

### Crear y consultar un objetivo

```bash
curl -i -X POST "$BASE/api/v1/objectives" \
  -H 'Content-Type: application/json' \
  -d '{"name":"Preparar curso","priority":"HIGH"}'
```

La respuesta `201` contiene `id`, `name` y `priority`. Copia el identificador:

```bash
OBJECTIVE_ID='pega-aqui-el-id-del-objetivo'
```

```bash
curl -i "$BASE/api/v1/objectives"
curl -i "$BASE/api/v1/objectives/$OBJECTIVE_ID"
curl -i -X PATCH "$BASE/api/v1/objectives/$OBJECTIVE_ID" \
  -H 'Content-Type: application/json' \
  -d '{"name":"Preparar el curso","priority":"MEDIUM"}'
```

Las prioridades admitidas son `HIGH`, `MEDIUM` y `LOW`. El nombre se recorta,
no puede quedar vacío y puede repetirse en objetivos diferentes. En `PATCH` se
puede enviar uno o ambos campos; no se admiten un objeto vacío ni valores `null`.

### Crear, clasificar y completar una tarea

```bash
curl -i -X POST "$BASE/api/v1/tasks" \
  -H 'Content-Type: application/json' \
  -d '{"title":"Preparar material","description":"Revisar ejercicios"}'
```

La respuesta `201` contiene el identificador de la tarea. Cópialo:

```bash
TASK_ID='pega-aqui-el-id-de-la-tarea'
```

```bash
curl -i "$BASE/api/v1/tasks?status=pending"
curl -i "$BASE/api/v1/tasks/$TASK_ID"
curl -i -X PATCH "$BASE/api/v1/tasks/$TASK_ID/classification" \
  -H 'Content-Type: application/json' \
  -d '{"important":true,"urgent":false}'
```

Ambos campos de clasificación son obligatorios; cada uno admite `true`,
`false` o `null`. Una tarea está completamente clasificada cuando ambos tienen
valor booleano. La clasificación solo se modifica mientras está pendiente.

Para consultar, asociar y desvincular su objetivo:

```bash
curl -i "$BASE/api/v1/tasks/$TASK_ID/objective"
curl -i -X PUT "$BASE/api/v1/tasks/$TASK_ID/objective" \
  -H 'Content-Type: application/json' \
  -d "{\"objectiveId\":\"$OBJECTIVE_ID\"}"
curl -i -X PUT "$BASE/api/v1/tasks/$TASK_ID/objective" \
  -H 'Content-Type: application/json' \
  -d '{"objectiveId":null}'
```

Sin asociación, la respuesta es `{"objective":null}`. También se puede incluir
`"objectiveId"` en el cuerpo de creación de una tarea. Desvincular no elimina
el objetivo ni cambia la clasificación.

Cuando hayas terminado de probarla, puedes completar la tarea:

```bash
curl -i -X PATCH "$BASE/api/v1/tasks/$TASK_ID/complete"
```

La tarea completada deja de aparecer en la lista de pendientes; repetir la
operación de finalización conserva su estado.

### Crear y consultar una cita

Consulta primero `/api/v1/configuration`. El siguiente ejemplo presupone que
la respuesta indica `Europe/Madrid`; si muestra otra zona, utiliza esa zona
en `expectedTimeZone` y elige una fecha y hora locales válidas para ella:

```bash
curl -i -X POST "$BASE/api/v1/appointments" \
  -H 'Content-Type: application/json' \
  -d "{\"title\":\"Tutoría\",\"description\":\"Revisar proyecto\",\"localStart\":\"2027-04-15T10:00\",\"expectedTimeZone\":\"Europe/Madrid\",\"objectiveId\":\"$OBJECTIVE_ID\"}"
```

El título, `localStart` y `expectedTimeZone` son obligatorios; la descripción
y el objetivo pueden omitirse o ser `null`. `localStart` utiliza el formato
local `AAAA-MM-DDTHH:MM`, sin segundos ni desplazamiento. La respuesta `201`
incluye el instante UTC `startInstant`, la zona original `startTimeZone` y el
objetivo actual. En este ejemplo, las 10:00 en Madrid corresponden a
`2027-04-15T08:00:00Z`.

Copia el `id` de la respuesta:

```bash
APPOINTMENT_ID='pega-aqui-el-id-de-la-cita'
```

```bash
curl -i "$BASE/api/v1/appointments?status=pending"
curl -i "$BASE/api/v1/appointments/$APPOINTMENT_ID"
curl -i "$BASE/api/v1/appointments/$APPOINTMENT_ID/objective"
curl -i -X PUT "$BASE/api/v1/appointments/$APPOINTMENT_ID/objective" \
  -H 'Content-Type: application/json' \
  -d "{\"objectiveId\":\"$OBJECTIVE_ID\"}"
curl -i -X PUT "$BASE/api/v1/appointments/$APPOINTMENT_ID/objective" \
  -H 'Content-Type: application/json' \
  -d '{"objectiveId":null}'
```

Para cambiar una asociación, envía el identificador de otro objetivo existente
al mismo `PUT`. El campo `objectiveId` es obligatorio en ese cuerpo: omitirlo
no equivale a desvincular.

## Errores habituales

Las respuestas de error contienen `error.code`, `error.message` y
`error.details`. Por ejemplo, una hora inexistente en `Europe/Madrid`:

```bash
curl -i -X POST "$BASE/api/v1/appointments" \
  -H 'Content-Type: application/json' \
  -d '{"title":"Prueba","localStart":"2027-03-28T02:30","expectedTimeZone":"Europe/Madrid"}'
```

Con esa zona configurada, la respuesta será `422` con código
`LOCAL_TIME_NONEXISTENT`. Si la zona configurada es otra, se devolverá
`409 TIME_ZONE_CHANGED`.

| HTTP | Ejemplos de código | Significado |
|---|---|---|
| `404` | `TASK_NOT_FOUND`, `APPOINTMENT_NOT_FOUND`, `OBJECTIVE_NOT_FOUND` | Recurso inexistente o identificador de otro tipo. |
| `409` | `TASK_ALREADY_COMPLETED`, `TIME_ZONE_CHANGED` | La tarea ya está completada o cambió la zona esperada. |
| `422` | `VALIDATION_ERROR`, `LOCAL_TIME_NONEXISTENT`, `LOCAL_TIME_AMBIGUOUS` | Datos inválidos o una hora local que requiere elegir otra. |
| `503` | `DATABASE_UNAVAILABLE`, `TIME_ZONE_UNAVAILABLE` | MongoDB o la configuración horaria no están disponibles. |

Ante `TIME_ZONE_CHANGED`, consulta de nuevo la configuración y pide una nueva
confirmación antes de crear la cita. Ante una respuesta de creación perdida o
incierta, consulta los datos antes de reintentar: no se garantiza que la
operación no se haya guardado.

## Pruebas automatizadas

Desde este directorio, con el entorno `.venv` y las dependencias de prueba
instaladas:

```bash
.venv/bin/python -m pytest
```

Las pruebas de integración con MongoDB se omiten si no se proporciona
`TEST_MONGODB_URI`; las omitidas no cuentan como superadas. La
[guía de pruebas](../../../docs/guides/testing.md) explica cómo ejecutarlas
con una instancia adecuada y aislada. El
[modelo arquitectónico](../../../proc/architecture/modelo-arquitectonico.md)
describe la solución y sus límites.
