# Tasks2000: modelo arquitectónico consolidado

| Campo | Valor |
|---|---|
| Identificador | `ARQ-001` |
| Versión | 0.3 |
| Estado | Modelo de referencia: ciclos 1 y 2 implementados y cerrados por el promotor con los límites de sus actas |
| Alcance actual | Tareas ordinarias, citas de inicio fijo, objetivos de un nivel y asociaciones opcionales |
| Relación con el proceso | Artefacto común y evolutivo; vistas específicas de [ciclo 1](../ciclos/ciclo-1/architecture/arquitectura.md) y [ciclo 2](../ciclos/ciclo-2/architecture/arquitectura.md) |
| Fuentes | [Requisitos](../requirements/requisitos.propuesta.md), [modelo funcional](../funcional/modelo-funcional.md), [dominio](../domain/entities/dominio.md) y código en [`dev/`](../../dev/) |


Este es el **modelo arquitectónico consolidado de referencia**. La documentación
en `docs/` es material auxiliar, no un artefacto arquitectónico normativo del
proyecto. El servicio y el cliente implementan el alcance seleccionado de los
ciclos 1 y 2. El [acta C2](../ciclos/ciclo-2/acta-cierre.md) recoge la decisión
de cierre y sus límites. Algunas vistas y diagramas posteriores conservan
formulaciones históricas de diseño previsto y requieren actualización; no
prevalecen sobre el estado de implementación y evidencia indicado en el acta.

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

**Ciclo 2:** servicio y cliente de referencia incorporan citas de inicio fijo,
objetivos de un único nivel y asociaciones opcionales, manteniendo el alcance
del ciclo 1. Se parte de una base vacía, sin migrar datos anteriores. El ciclo
se ha cerrado por decisión del promotor con los límites de su acta.
La conversión de tipos, los plazos, completar citas y eliminar objetivos quedan
fuera del ciclo 2.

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

**Ciclo 2 — previsto:** se mantiene el mismo límite general: cliente Flutter,
un servicio de datos y MongoDB. Las capacidades de citas y objetivos amplían
sus responsabilidades; no se presupone añadir microservicios de negocio.

## 3. Vista de componentes

### Ciclo 1 — implementado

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

### Ciclo 2 — previsto, con adaptación inicial de tareas

```mermaid
flowchart LR
    P["Persona"] --> C
    subgraph CLIENTE["Cliente Flutter — incremento previsto"]
        C["Interfaz y estado<br/>tareas, citas y objetivos"]
        H["Acceso HTTP<br/>y modelos de cliente"]
        C --> H
    end
    subgraph SERVICIO["Servicio de datos — incremento previsto"]
        API["Operaciones API<br/>y validación"]
        APP["Lógica de tareas, citas,<br/>objetivos y asociaciones"]
        TIME["Zona configurada<br/>e interpretación temporal"]
        DATA["Acceso a persistencia"]
        API --> APP
        APP --> TIME
        APP --> DATA
    end
    subgraph DB["MongoDB — representación prevista"]
        ITEMS[("Colección común<br/>tareas y citas")]
        GOALS[("Objetivos<br/>entidades diferenciadas")]
    end
    H -->|"HTTP / JSON"| API
    DATA --> ITEMS
    DATA --> GOALS
```

| Responsabilidad | Evolución prevista para el ciclo 2 |
|---|---|
| Cliente Flutter | Mantener los recorridos del ciclo 1 y ofrecer consulta y registro de citas, gestión de objetivos y asociaciones. Consultar y mostrar la zona configurada antes de guardar una cita. |
| Operaciones API | Ofrecer las capacidades nuevas y mantener las operaciones usadas por el cliente del ciclo 1; validar entradas y comunicar errores. |
| Lógica de aplicación | Distinguir tareas ordinarias y citas, aplicar las reglas de objetivos y asociaciones y preservar los comportamientos anteriores. |
| Interpretación temporal | Obtener la zona configurada del servicio, validar la fecha y hora local y conservar un instante inequívoco y la zona original de la cita. |
| Persistencia | Conservar tareas y citas en una colección común y objetivos como entidades diferenciadas; resolver asociaciones mostrando los datos actuales del objetivo. |

Estas son **responsabilidades**, no una decisión de crear un archivo, proceso
o microservicio independiente para cada una. La organización concreta, los
modelos de código y los detalles del contrato de la API están pendientes.

## 4. Datos y reglas relevantes

### Ciclo 1 — implementado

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

### Ciclo 2 — previsto, con adaptación inicial de tareas

- Los nuevos documentos distinguirán tareas ordinarias `ANYTIME` y citas
  `FIXED`. `DEADLINE` y la conversión entre tipos no se implementan en C2.
- Las citas conservarán su instante de inicio y la zona utilizada al crearlas.
  Se presentarán en su zona original y se ordenarán por instante. Un cambio de
  zona configurada afectará a las citas nuevas, no a las ya guardadas. Si dos
  citas tienen el mismo instante, el orden relativo no está garantizado.
- Una tarea o cita podrá tener cero o un objetivo directo. Los objetivos tendrán
  identidad propia, nombre y prioridad; se admitirán nombres repetidos.
- Las consultas de asociaciones deberán permitir mostrar el nombre y la
  prioridad **actuales** del objetivo. Asociar, cambiar o desvincular no
  modificará la clasificación ni eliminará los elementos.
- Las citas no aparecerán en la consulta de tareas ordinarias usada por el
  cliente anterior ni en los cuadrantes. La dirección validada del contrato
  prevé consultas separadas para tareas y citas.

La representación física validada prevé `tasks` para ambos tipos y `objectives`
para objetivos. Los objetivos tendrán identificadores `ObjectId` y la relación
será una referencia opcional; se consultarán los datos actuales del objetivo.
El inicio de una cita se conserva como fecha BSON UTC y su zona como texto IANA.
Al crear sin objetivo se omite la referencia y al desvincular se guarda `null`;
ambas formas significan «sin objetivo». Los índices siguen pendientes. Véase
[persistencia del ciclo 2](../ciclos/ciclo-2/diseno/persistencia.md). La colección
común es una decisión de persistencia, no una obligación de representar la
entidad conceptual con los mismos campos.

## 5. Interfaces y comportamiento

### Ciclo 1 — operaciones implementadas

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

### Ciclo 1 — crear y recuperar una tarea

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

### Ciclo 2 — comportamiento temporal

```mermaid
sequenceDiagram
    actor P as Persona
    participant C as Cliente Flutter
    participant A as Servicio de datos
    participant D as MongoDB
    C->>A: Consultar zona configurada
    A-->>C: Zona para citas nuevas
    C-->>P: Mostrar zona
    P->>C: Introducir fecha y hora local y confirmar
    C->>A: Solicitar creación de cita
    A->>A: Validar datos y hora en zona configurada
    alt Hora válida y zona disponible
        A->>D: Conservar cita con instante y zona original
        D-->>A: Resultado de persistencia
        A-->>C: Creación confirmada
        C-->>P: Informar y permitir consultar la cita
    else Hora inexistente o ambigua
        A-->>C: Informar del problema
        C-->>P: Solicitar otra hora no ambigua
    else Zona ausente o inválida
        A-->>C: Informar de configuración no disponible
        C-->>P: No presentar la cita como creada
    end
```

El servicio implementa y ha comprobado parcialmente la consulta, validación y
persistencia indicadas en el [contrato de citas](../ciclos/ciclo-2/diseno/api/contrato-citas.md).
Captura una única referencia de zona por operación y rechaza la creación si la
zona esperada no coincide. El recorrido del cliente de ciclo 2 sigue previsto;
si la operación no se confirma, el cliente no debe afirmar que la cita se guardó.

La dirección validada de los contratos prevé operaciones de configuración,
citas, objetivos y asociaciones. Las consultas de tareas y citas serán
separadas; la asociación de una tarea podrá consultarse sin modificar el formato
de respuesta usado por el cliente del ciclo 1. Los contratos propuestos de
[citas](../ciclos/ciclo-2/diseno/api/contrato-citas.md) y
[objetivos](../ciclos/ciclo-2/diseno/api/contrato-objetivos.md) detallan las rutas
propuestas y los formatos y errores validados; quedan detalles y pruebas
pendientes. El cliente del ciclo
1 conservará sus operaciones y campos de respuesta y no recibirá citas en la
consulta de tareas ordinarias.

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

**Ciclo 2 — parcial:** se mantiene esta topología de cliente, servicio de datos
y MongoDB en Compose. El servicio lee `APPOINTMENT_TIME_ZONE` al arrancar,
expone la consulta de zona y la utiliza al crear y persistir citas. Esta ampliación no
añade por sí misma autenticación, transporte protegido para producción,
cuentas, sincronización ni funcionamiento sin conexión.

### Evolución de datos y compatibilidad — prevista para el ciclo 2

La estrategia validada sustituye la migración por una inicialización desde una
base vacía para esta entrega. No se conservan ni migran los datos de prueba
anteriores; una instalación que necesite conservarlos requiere otra estrategia.
Las tareas nuevas serán `ANYTIME` y las citas `FIXED`; los datos nuevos
confirmados deben persistir.

Antes de entregar el servicio se comprobarán la inicialización, la compatibilidad
del cliente anterior y la regresión del ciclo 1 con datos nuevos, incluidas tareas
pendientes y completadas, clasificadas y sin clasificar. El procedimiento sigue
pendiente. No se ha limpiado ninguna base: cualquier limpieza requiere identificar
instancia, base y alcance y obtener confirmación separada.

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

### Verificación arquitectónica prevista para el ciclo 2

Las pruebas de API, integración, inicialización y regresión se definirán junto al
contrato. Deben cubrir fechas válidas, inexistentes y ambiguas, modificación
de la zona configurada, citas de zonas diferentes, objetivos duplicados u
objetivos inexistentes, recuperación de datos y compatibilidad del ciclo 1.
La evaluación de uso y sus evidencias se tratan por separado. Estas previsiones
no declaran superado ningún criterio del ciclo 2.

La correspondencia con los criterios del incremento y su contexto docente se
mantiene en la [vista arquitectónica del ciclo 2](../ciclos/ciclo-2/architecture/arquitectura.md);
las decisiones de detalle se registran en sus
[decisiones de diseño](../ciclos/ciclo-2/diseno/decisiones.md).
