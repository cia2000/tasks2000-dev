# Tasks2000: modelo arquitectónico consolidado

| Campo | Valor |
|---|---|
| Identificador | `ARQ-001` |
| Versión | 0.1 |
| Estado | Modelo de referencia del proyecto, basado en el prototipo implementado hasta el ciclo 1 |
| Alcance actual | Captura, consulta, clasificación manual y finalización de tareas ordinarias |
| Relación con el proceso | Artefacto común y evolutivo; la [vista del ciclo 1](../ciclos/ciclo-1/architecture/arquitectura.md) fija el alcance de ese incremento |
| Fuentes | [Requisitos](../requirements/requisitos.propuesta.md), [modelo funcional](../funcional/modelo-funcional.md), [dominio](../domain/entities/dominio.md) y código en [`dev/`](../../dev/) |

Este es el **modelo arquitectónico consolidado de referencia**. La documentación
en `docs/` es material auxiliar, no un artefacto arquitectónico normativo del
proyecto. Este modelo describe lo implementado, no convierte en requisitos
aprobados ni en funcionalidades terminadas las capacidades futuras. Su
actualización debe acompañar la evolución de la solución.

## 1. Objetivo, alcance y restricciones

El prototipo permite crear tareas pendientes, consultarlas, clasificarlas por
importancia y urgencia, mostrarlas en la matriz o en la sección sin clasificar
y marcarlas como completadas. Los datos confirmados se conservan en MongoDB.
La verificación y sus límites se documentan en el
[ciclo 1](../ciclos/ciclo-1/verificacion/resultados-consolidados.md), no se
deducen de este modelo.

El cliente Flutter tiene destinos web y Android. Necesita conexión con la API:
no se ha implementado almacenamiento local autónomo, funcionamiento sin conexión
ni sincronización. El alcance del ciclo no exige cuentas ni servidor, pero esta
implementación utiliza un servicio de datos y MongoDB. Las citas, objetivos,
reapertura, clasificación automática y orden avanzado quedan fuera de este
incremento.

## 2. Contexto del sistema

```mermaid
flowchart LR
    P["Persona usuaria"]
    subgraph S["Tasks2000 — prototipo de referencia"]
        C["Cliente Flutter<br/>web / Android"]
        A["Servicio de datos<br/>API FastAPI"]
        M[("MongoDB<br/>tareas")]
        C -->|"HTTP / JSON"| A
        A -->|"PyMongo"| M
    end
    P -->|"Registra, consulta,<br/>clasifica y completa"| C
```

La persona interactúa con el cliente; el cliente no accede directamente a
MongoDB. La API y la base de datos se ejecutan como servicios separados en
Compose. Esto no implica que exista una arquitectura de múltiples
microservicios de negocio: en el alcance actual hay **un único servicio de
datos** y un servicio de almacenamiento.

## 3. Vista de componentes

```mermaid
flowchart LR
    subgraph F["Cliente Flutter"]
        UI["TaskPage y diálogo<br/>interfaz y estado en memoria"]
        CM["Modelo Task"]
        HTTP["TaskApi<br/>cliente HTTP"]
        CFG["AppConfig<br/>API_BASE_URL"]
        UI --> CM
        UI --> HTTP
        HTTP --> CM
        CFG --> HTTP
    end
    subgraph B["Servicio de datos"]
        ROUTES["Router de tareas<br/>FastAPI"]
        MODELS["Modelos Pydantic"]
        SVC["TaskService"]
        REPO["TaskRepository"]
        ROUTES --> MODELS
        ROUTES --> SVC
        SVC --> REPO
    end
    DB[("MongoDB<br/>colección tasks")]
    HTTP -->|"REST / JSON"| ROUTES
    REPO -->|"PyMongo"| DB
```

| Componente | Responsabilidad implementada | Referencia |
|---|---|---|
| Interfaz y estado Flutter | Presenta formulario, pendientes y matriz; conserva en memoria las tareas cargadas y los estados de carga y error. El diálogo edita clasificación. | [`app.dart`](../../dev/clients/flutter/lib/app.dart), [`classification_dialog.dart`](../../dev/clients/flutter/lib/features/tasks/classification_dialog.dart) |
| Modelo y cliente HTTP | Representa los datos usados por la interfaz y realiza las peticiones a la API configurada. | [`task.dart`](../../dev/clients/flutter/lib/models/task.dart), [`task_api.dart`](../../dev/clients/flutter/lib/services/task_api.dart) |
| Rutas y modelos API | Reciben peticiones, validan datos y respuestas y delegan en el servicio. FastAPI resuelve la dependencia del servicio. | [`api/tasks.py`](../../dev/backend/data-service/app/api/tasks.py), [`models/task.py`](../../dev/backend/data-service/app/models/task.py) |
| Servicio de aplicación | Prepara la tarea inicial pendiente y sin clasificar y delega consulta, clasificación y finalización. | [`services/tasks.py`](../../dev/backend/data-service/app/services/tasks.py) |
| Repositorio y base de datos | Acceden a la colección `tasks`, traducen el identificador de MongoDB a cadena y ejecutan las actualizaciones. | [`repositories/tasks.py`](../../dev/backend/data-service/app/repositories/tasks.py) |
| Composición y recursos | `create_app()` integra rutas, configuración, CORS y manejadores; el ciclo de vida administra el cliente MongoDB compartido. | [`main.py`](../../dev/backend/data-service/app/main.py), [`config.py`](../../dev/backend/data-service/app/config.py) |

El estado Flutter está actualmente en `TaskPage`; no hay un `ReactStore` ni un
controlador separado implementados. Los bocetos anteriores son propuestas de
diseño, no una descripción vinculante del código actual.

## 4. Datos y reglas relevantes

La API devuelve una tarea con `id`, `title`, `description`, `status`,
`important` y `urgent`. El título es obligatorio y no puede quedar vacío tras
eliminar espacios de los extremos; la descripción es opcional. Una tarea nueva
se guarda con estado `pending` y ambos valores de clasificación sin indicar.

La colección `tasks` almacena `title`, `description`, `status`, `important` y
`urgent` junto al `_id` de MongoDB. El repositorio expone este identificador
como cadena `id`. Importancia y urgencia pueden ser `true`, `false` o `null`;
si falta cualquiera de las dos, el cliente la muestra sin clasificar. Los
cuadrantes se derivan en la interfaz y no se persisten como entidades.

Al clasificar, el repositorio actualiza únicamente tareas pendientes. Al
completar, cambia el estado a `completed` sin borrar la tarea ni su clasificación;
repetir la operación conserva el estado completado. La consulta de pendientes
filtra por `status` y no devuelve tareas completadas.

Esta representación no sustituye al [modelo de dominio](../domain/entities/dominio.md):
el modelo conceptual de producto incluye conceptos y capacidades que aún no
están implementados en el prototipo.

## 5. Interfaces y comportamiento

Las operaciones de tareas implementadas son:

| Operación | Ruta | Uso |
|---|---|---|
| `POST` | `/api/v1/tasks` | Crea una tarea pendiente. |
| `GET` | `/api/v1/tasks?status=pending` | Recupera las tareas pendientes para el cliente. |
| `GET` | `/api/v1/tasks/{id}` | Recupera una tarea por identificador, también si está completada. |
| `PATCH` | `/api/v1/tasks/{id}/classification` | Sustituye importancia y urgencia en una tarea pendiente. |
| `PATCH` | `/api/v1/tasks/{id}/complete` | Marca la tarea como completada; la repetición conserva ese estado. |

El cliente actual utiliza creación, consulta de pendientes, clasificación y
finalización. La consulta por identificador también está disponible en la API,
pero no forma parte del recorrido actual del cliente. El contrato generado se
expone en `/openapi.json` y la documentación interactiva en `/docs`;
[`docs/api/openapi.json`](../../docs/api/openapi.json) es una copia auxiliar.

Las comprobaciones `/health/live` y `/health/ready` indican respectivamente
si la API responde y si puede realizar un `ping` a MongoDB. El router
`/api/v1/reports` es **solo un ejemplo didáctico**: devuelve una lista vacía y
no implementa ni consulta informes.

### Crear y recuperar una tarea

```mermaid
sequenceDiagram
    actor P as Persona
    participant UI as TaskPage
    participant API as FastAPI / tareas
    participant S as TaskService
    participant R as TaskRepository
    participant DB as MongoDB
    P->>UI: Introduce título y confirma
    UI->>API: POST /api/v1/tasks
    API->>API: Valida TaskCreate
    API->>S: create(task)
    S->>R: create(datos pendientes)
    R->>DB: insert_one en tasks
    DB-->>R: identificador
    R-->>API: tarea creada
    API-->>UI: 201 y tarea JSON
    UI-->>P: Añade la tarea a la vista
    Note over UI,DB: Al cargar o recargar pendientes
    UI->>API: GET /api/v1/tasks?status=pending
    API->>S: pending()
    S->>R: pending()
    R->>DB: find status=pending
    DB-->>R: documentos pendientes
    R-->>S: tareas
    S-->>API: tareas
    API-->>UI: 200 y lista JSON
    UI-->>P: Matriz y sección sin clasificar
```

Para clasificar o completar, el cliente envía el `PATCH` correspondiente y
actualiza la vista cuando recibe una respuesta satisfactoria. Si no puede
confirmar la operación, muestra un error. La API documenta errores de
validación (`422`), tarea inexistente (`404`), clasificación de una tarea
completada (`409`) y acceso a la base de datos (`503`).

## 6. Vista de despliegue de desarrollo

```mermaid
flowchart LR
    subgraph HOST["Máquina de desarrollo"]
        WEB["Navegador<br/>Flutter web"]
        EMU["Emulador Android<br/>Flutter Android"]
        subgraph COMPOSE["Docker Compose"]
            API["data-service<br/>FastAPI :8000"]
            MONGO["mongodb<br/>MongoDB :27017"]
            VOL[("Volumen mongodb_data")]
            API -->|"mongodb:27017"| MONGO
            MONGO --- VOL
        end
        WEB -->|"HTTP al puerto publicado"| API
        EMU -->|"HTTP al anfitrión"| API
    end
```

Compose publica la API en `127.0.0.1:8000` y MongoDB en
`127.0.0.1:27017` **por defecto**; `API_PORT` y `MONGODB_PORT` modifican los
puertos del anfitrión, no los internos. El volumen `mongodb_data` conserva los
datos al detener y recrear los contenedores si no se elimina. Dentro de Compose,
la API conecta a `mongodb:27017`.

El cliente recibe la dirección mediante `API_BASE_URL`; la aplicación web usa
CORS configurado mediante `CORS_ORIGINS`. Un emulador Android estándar utiliza
`10.0.2.2` para alcanzar al anfitrión. Véanse los comandos concretos en la
[guía auxiliar de desarrollo](../../docs/guides/development.md).

## 7. Decisiones y límites vigentes

| Decisión o límite | Consecuencia |
|---|---|
| Flutter para web y Android; estado local de interfaz. | Un cliente evolutivo; la copia en memoria no es almacenamiento persistente. |
| API Python/FastAPI y PyMongo. | La lógica y el acceso a datos se concentran en un servicio de datos; no se presupone una descomposición adicional. |
| MongoDB con volumen Docker. | Los datos persisten si se conserva el volumen; no hay recuperación por cuenta ni garantía de copias de seguridad. |
| Configuración de desarrollo sin autenticación, publicada en localhost. | No es un despliegue seguro de producción; no debe exponerse a redes no confiables. |
| HTTP en desarrollo; Android permite tráfico sin cifrar solo en depuración. | No se acredita transporte cifrado ni autenticado para datos privados; deben resolverse antes de un despliegue apropiado. |
| CORS restringido a orígenes configurados. | El origen web debe coincidir con `CORS_ORIGINS`; CORS no sustituye autenticación ni autorización. |
| Cliente dependiente de la API. | No se garantiza el uso sin conexión, la sincronización ni una experiencia de reconexión avanzada. |

La evolución a otros despliegues, autenticación, comunicaciones protegidas,
cuentas, respaldo o servicios adicionales requiere decisiones y comprobaciones
propias. El estado del ciclo y las evaluaciones se mantienen en los artefactos
correspondientes, no se infieren de esta arquitectura.
