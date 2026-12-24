# Modelo arquitectónico de software del cliente Flutter

| Campo | Descripción |
|---|---|
| Ámbito | Organización actual del código de `dev/clients/flutter/` para los alcances seleccionados de los ciclos 1 y 2. |
| Estado | Descripción de la implementación de referencia; no es una especificación de una solución futura ni una guía de uso. |
| Referencia de proyecto | [Modelo arquitectónico común](../../../proc/architecture/modelo-arquitectonico.md). |
| Ejecución | [README del cliente](README.md). |
| Verificación y cierre C2 | [Acta de cierre](../../../proc/ciclos/ciclo-2/acta-cierre.md) y [matriz de cobertura](../../../proc/ciclos/ciclo-2/verificacion/matriz-cobertura.md). |

Esta guía ayuda a localizar responsabilidades y seguir el flujo de datos.
Complementa el modelo arquitectónico común de `proc/architecture/`; no lo
sustituye ni define un contrato independiente para el servicio.

## 1. Alcance y contexto

El cliente permite crear, consultar, clasificar manualmente y completar tareas
ordinarias; crear y consultar citas pendientes de inicio fijo; crear, consultar
y modificar objetivos de un nivel; y asociar o desvincular un objetivo de una
tarea o cita. Los recorridos están acotados por los alcances de
[ciclo 1](../../../proc/ciclos/ciclo-1/alcance.md) y
[ciclo 2](../../../proc/ciclos/ciclo-2/alcance.md).

La aplicación se comunica mediante HTTP/JSON con el servicio y necesita una
conexión con él. No accede directamente a MongoDB ni implementa almacenamiento
local autónomo, modo sin conexión, sincronización o cuentas. Tampoco implementa
plazos `DEADLINE`, conversión entre tipos, finalización de citas, eliminación
de objetivos ni clasificación automática.

```mermaid
flowchart LR
    P["Persona"] --> UI["Cliente Flutter<br/>web o Android"]
    UI -->|"HTTP / JSON"| API["Servicio de datos<br/>FastAPI"]
    API --> DB[("MongoDB")]
```

La persistencia corresponde al servicio. Las listas y selecciones que mantiene
Flutter son estado en memoria para la interfaz, no la fuente persistente.

## 2. Mapa del código fuente

```text
dev/clients/flutter/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── config/app_config.dart
│   ├── features/
│   │   ├── appointments/appointments_page.dart
│   │   ├── objectives/
│   │   │   ├── association_page.dart
│   │   │   ├── objective_selection_page.dart
│   │   │   └── objectives_page.dart
│   │   └── tasks/classification_dialog.dart
│   ├── models/
│   │   ├── appointment.dart
│   │   ├── objective.dart
│   │   ├── service_configuration.dart
│   │   └── task.dart
│   └── services/
│       ├── cycle2_api.dart
│       └── task_api.dart
├── test/
│   ├── widget_test.dart
│   ├── appointments_page_test.dart
│   ├── objectives_page_test.dart
│   ├── association_creation_test.dart
│   ├── association_page_test.dart
│   ├── task_objective_display_test.dart
│   ├── cycle2_api_test.dart
│   └── integration/
│       ├── cycle2_real_service_test.dart
│       └── cycle2_faults_test.dart
├── android/
├── web/
├── pubspec.yaml
└── pubspec.lock
```

| Artefacto | Elementos principales | Responsabilidad actual |
|---|---|---|
| [`main.dart`](lib/main.dart) y [`app_config.dart`](lib/config/app_config.dart) | `main`, `AppConfig` | Arranque y lectura de `API_BASE_URL`, con `http://localhost:8000` por defecto. |
| [`app.dart`](lib/app.dart) | `TasksApp`, `TaskPage`, `_TaskPageState` | Composición de la aplicación; formulario, pendientes, matriz, navegación y estado local de tareas y sus objetivos. |
| [`classification_dialog.dart`](lib/features/tasks/classification_dialog.dart) | `ClassificationDialog` | Selección y guardado de importancia y urgencia. |
| [`appointments_page.dart`](lib/features/appointments/appointments_page.dart) | `AppointmentsPage`, `_AppointmentForm` | Lista y creación de citas, consulta de zona, selectores de fecha y hora y presentación del instante en su zona original. |
| [`objectives_page.dart`](lib/features/objectives/objectives_page.dart) | `ObjectivesPage`, `_ObjectiveForm` | Lista, creación y modificación de objetivos. |
| [`objective_selection_page.dart`](lib/features/objectives/objective_selection_page.dart) | `ObjectiveSelectionPage`, `ObjectiveSelection` | Consulta la lista, permite distinguir IDs y confirma una selección, incluida la ausencia de objetivo. |
| [`association_page.dart`](lib/features/objectives/association_page.dart) | `AssociationPage` | Consulta y guarda la asociación de una tarea o cita; diferencia el valor consultado de la selección pendiente. |
| [`models/`](lib/models/) | `Task`, `Appointment`, `Objective`, `ObjectivePriority`, `ServiceConfiguration` | Representaciones consumidas por el cliente y conversión desde JSON. |
| [`task_api.dart`](lib/services/task_api.dart) | `TaskApi`, `TaskApiException` | Operaciones HTTP de tareas del ciclo 1. |
| [`cycle2_api.dart`](lib/services/cycle2_api.dart) | `Cycle2Api`, `Cycle2ApiException` | Configuración, citas, objetivos, asociaciones y creación de tareas con objetivo opcional. |
| [`test/`](test/) | Pruebas de widgets, API de cliente e integración | Dobles HTTP y pruebas controladas con servicio real; véase la sección 8. |
| [`pubspec.yaml`](pubspec.yaml), `pubspec.lock` | Dependencias | Incluyen Flutter, `material_ui`, `http`, `timezone` y dependencias de prueba. |
| `web/`, `android/` | Archivos de plataforma | Soporte de ejecución para web y Android; no concentran las reglas de negocio. |

El [manifest de depuración de Android](android/app/src/debug/AndroidManifest.xml)
permite HTTP sin cifrar para desarrollo; no describe un transporte seguro para
producción.

## 3. Componentes y dependencias

```mermaid
flowchart TD
    MAIN["main()"] --> CONFIG["AppConfig"]
    MAIN --> APP["TasksApp"]
    CONFIG --> APP
    APP --> TASKS["TaskPage"]
    APP --> TAPI["TaskApi"]
    APP --> C2API["Cycle2Api"]
    TASKS --> DIALOG["ClassificationDialog"]
    TASKS --> APPTS["AppointmentsPage"]
    TASKS --> GOALS["ObjectivesPage"]
    TASKS --> SELECT["ObjectiveSelectionPage"]
    TASKS --> ASSOC["AssociationPage"]
    APPTS --> SELECT
    APPTS --> ASSOC
    ASSOC --> SELECT
    DIALOG --> TAPI
    TASKS --> TAPI
    TASKS --> C2API
    APPTS --> C2API
    GOALS --> C2API
    SELECT --> C2API
    ASSOC --> C2API
    TAPI --> MODELS["Modelos del cliente"]
    C2API --> MODELS
    TAPI --> API["Servicio HTTP"]
    C2API --> API
```

Las flechas representan uso o paso de datos, no procesos independientes. Las
páginas y diálogos combinan presentación y coordinación del estado mediante
widgets con estado y `setState`. Las dos clases API construyen peticiones y
adaptan respuestas a modelos. No hay repositorio de cliente, gestor de estado
externo ni una capa de dominio adicional.

`TasksApp` acepta opcionalmente instancias de `TaskApi` y `Cycle2Api`; cada API
acepta a su vez un `http.Client` opcional. Esto permite inyectar clientes
simulados o controlados en las pruebas. Las páginas secundarias reciben la
instancia de `Cycle2Api` compartida, sin crear otra por pantalla.

## 4. Inicio, navegación y ciclo de vida

1. `main()` obtiene `AppConfig.fromEnvironment()` y ejecuta `TasksApp`.
2. `TasksApp` crea el `MaterialApp`, construye o recibe ambas API y las pasa a
   `TaskPage`.
3. `_TaskPageState.initState()` solicita las tareas pendientes. Tras recibirlas,
   inicia consultas separadas para conocer el objetivo de cada tarea.
4. `TaskPage` abre la clasificación en un diálogo y navega a citas, objetivos,
   selección y asociación mediante `Navigator` y `MaterialPageRoute`. Los
   resultados de esas rutas indican, cuando corresponde, qué debe actualizarse.
5. Las pantallas liberan sus controladores de texto en `dispose()`. Al
   destruirse `TaskPage`, se cierran **ambas** API y sus clientes HTTP,
   incluidas las instancias inyectadas. Las pantallas secundarias no cierran
   la API compartida.

`API_BASE_URL` se fija al arrancar con `--dart-define`; el *hot reload* no cambia
ese valor. El [README](README.md) contiene los ejemplos de configuración.

## 5. Modelos y estado

### Representaciones

| Modelo | Datos y límites |
|---|---|
| `Task` | Lee `id`, `title`, `description`, `important` y `urgent`. Los tres últimos pueden ser `null`; el modelo no conserva `status`. La pantalla solicita solo tareas pendientes. |
| `Objective` | Conserva ID, nombre y `ObjectivePriority`. La prioridad se transforma entre el enum del cliente y `HIGH`, `MEDIUM` o `LOW` de la API. |
| `Appointment` | Conserva ID, título, descripción, `startInstant` como `DateTime` UTC, `startTimeZone` como identificador IANA y objetivo opcional. |
| `ServiceConfiguration` | Conserva `appointmentTimeZone`, zona configurada por el servicio para interpretar citas nuevas. |

### Estado de tareas

`_TaskPageState` mantiene `_tasks` y estados de carga, guardado, finalización y
error. Una tarea aparece en **Sin clasificar** si `important` o `urgent` es
`null`; las cuatro combinaciones booleanas se filtran en la matriz. Con al
menos 500 píxeles de ancho disponible se usan dos columnas; por debajo se
apilan las secciones.

Los objetivos de tareas se mantienen aparte en `_taskObjectives`, con
indicadores de consulta y error. La API conserva el formato anterior de
`Task`: el objetivo se consulta mediante una ruta separada. El cliente hace
**una petición por tarea cargada**; los números de solicitud evitan que una
respuesta anterior sobrescriba otra más reciente para la misma tarea. Una
tarea sin objetivo no muestra su etiqueta; un fallo de consulta se muestra
por separado y ofrece reintento.

Tras crear, clasificar o completar una tarea, la pantalla actualiza la lista
local cuando recibe confirmación. Al volver de la gestión de una asociación se
consulta de nuevo el objetivo de esa tarea; al regresar de objetivos se
refrescan los objetivos de las tareas cargadas.

El diálogo de clasificación mantiene temporalmente `unset`, `yes` o `no` y
los convierte a `bool?` al guardar. Las páginas de objetivos, citas y
asociación mantienen sus propias listas, formularios, selecciones y estados de
carga, error o guardado. Las comprobaciones `mounted` protegen las
actualizaciones asíncronas cuando el widget ya no está en el árbol.

## 6. Flujos de datos

### Tareas y sus objetivos

```mermaid
sequenceDiagram
    participant V as TaskPage
    participant T as TaskApi
    participant C as Cycle2Api
    participant S as Servicio
    V->>T: pending()
    T->>S: GET /api/v1/tasks?status=pending
    S-->>T: JSON de tareas
    T-->>V: List<Task>
    loop Por cada tarea
        V->>C: taskObjective(id)
        C->>S: GET /api/v1/tasks/id/objective
        S-->>C: objetivo o null
        C-->>V: Objective?
    end
```

Para crear una tarea **sin objetivo seleccionado**, `TaskPage` usa
`TaskApi.create`. Si se seleccionó un objetivo usa `Cycle2Api.createTask` y
envía su ID en la creación. Para consultar o cambiar una asociación existente,
`AssociationPage` obtiene el valor actual, permite elegir otro y solo envía el
`PUT` tras la acción de guardar. Desvincular se expresa con `objectiveId: null`.
La pantalla devuelve a su llamante si hubo un cambio o un resultado incierto;
la consulta posterior recupera el estado del servicio.

`ObjectiveSelectionPage` devuelve un `ObjectiveSelection` cuando se confirma.
Su campo puede ser `null` para representar **sin objetivo**; en cambio, un
resultado de navegación `null` significa que se salió sin confirmar. Los IDs
completos se muestran para distinguir objetivos con nombres iguales.

### Citas y zona horaria

1. `AppointmentsPage` consulta las citas pendientes en la ruta separada de
   citas; el servicio devuelve la lista ordenada por instante de inicio.
2. Al abrir el formulario, el cliente consulta `configuration()` y presenta la
   zona configurada. La fecha y hora locales se introducen manualmente o con
   selectores; el cliente valida el formato y envía `localStart` y
   `expectedTimeZone`.
3. El servicio interpreta la hora y valida la zona. Si devuelve
   `TIME_ZONE_CHANGED`, el formulario vuelve a consultar la configuración,
   informa del cambio y requiere una nueva confirmación. Las horas inexistentes
   o ambiguas se rechazan desde el servicio; el cliente muestra el error.
4. La respuesta conserva el instante UTC y la zona IANA original. Para mostrar
   la cita, `_displayStart` usa los datos de `timezone/data/latest_all.dart` y
   convierte el instante a esa zona, no a la del dispositivo. Si la zona no
   existe en la base del cliente, informa del problema y muestra el instante
   UTC.

La base de zonas incluida en el cliente y la del servicio pueden evolucionar
en momentos distintos; actualizar una no actualiza automáticamente la otra.
Los selectores sugieren una fecha u hora inicial, pero el servicio sigue siendo
la autoridad para interpretar la cita.

### Operaciones HTTP

Las rutas tienen el prefijo `/api/v1`. Los identificadores incluidos en rutas
se codifican con `Uri.encodeComponent`.

| API del cliente | Operaciones utilizadas | Resultado |
|---|---|---|
| `TaskApi` | `GET /tasks?status=pending`; `POST /tasks`; `PATCH /tasks/{id}/classification`; `PATCH /tasks/{id}/complete` | Lista, creación, clasificación y finalización de tareas. |
| `Cycle2Api` | `GET /configuration` | Zona configurada para crear citas. |
| `Cycle2Api` | `GET /objectives`; `POST /objectives`; `GET` y `PATCH /objectives/{id}` | Consulta, creación y modificación de objetivos. |
| `Cycle2Api` | `GET /appointments?status=pending`; `POST /appointments`; `GET /appointments/{id}` | Consulta y creación de citas. |
| `Cycle2Api` | `POST /tasks` con `objectiveId` opcional | Creación de tarea desde el flujo que incorpora objetivo. |
| `Cycle2Api` | `GET` y `PUT /tasks/{id}/objective`; `GET` y `PUT /appointments/{id}/objective` | Consulta, cambio y desvinculación de asociaciones. |

Los métodos de consulta individual de objetivos y citas están disponibles en
`Cycle2Api`, aunque las pantallas no necesitan invocarlos en todos sus
recorridos. Las rutas y reglas completas están en los contratos de
[citas](../../../proc/ciclos/ciclo-2/diseno/api/contrato-citas.md) y
[objetivos](../../../proc/ciclos/ciclo-2/diseno/api/contrato-objetivos.md).

## 7. Errores y límites de consistencia

`TaskApi._check` acepta estados HTTP `2xx` y lanza `TaskApiException` para
otros estados; no interpreta el cuerpo estructurado de error. Las pantallas de
tareas y clasificación muestran mensajes generales ante errores. En
particular, el flujo de creación sin objetivo usa `TaskApi` y no incorpora el
indicador `outcomeUnknown` de `Cycle2Api`.

`Cycle2Api._request` transforma los errores en `Cycle2ApiException`, con mensaje,
código y estado HTTP cuando están disponibles. Marca `outcomeUnknown` en
escrituras con fallo de transporte, respuesta `2xx` no interpretable o error
`5xx`, salvo el rechazo conocido `TIME_ZONE_UNAVAILABLE`. Esto expresa que la
operación **puede** haberse realizado; no demuestra que se haya guardado o
rechazado. La clase no reintenta automáticamente.

En creación de citas y objetivos, las pantallas informan del resultado incierto
y deshabilitan el guardado en el formulario hasta volver a consultar. En
asociaciones se requiere consultar de nuevo antes de volver a guardar. Para la
creación de tarea con objetivo, `TaskPage` también distingue ese resultado y
requiere recargar las tareas. Las operaciones de `TaskApi` conservan su propio
tratamiento, más general; no debe asumirse que todos los flujos tienen la misma
protección frente a una respuesta perdida.

Las lecturas distinguen fallo de consulta y lista vacía. El cliente no aporta
claves de idempotencia, sincronización entre dispositivos ni una garantía de
que todos sus datos en memoria reflejen cambios externos en tiempo real.

## 8. Pruebas y guía para localizar cambios

Las pruebas habituales incluyen:

| Pruebas | Qué ejercitan |
|---|---|
| [`widget_test.dart`](test/widget_test.dart) | Tareas, matriz, clasificación y finalización con HTTP simulado. |
| [`appointments_page_test.dart`](test/appointments_page_test.dart), [`objectives_page_test.dart`](test/objectives_page_test.dart) | Formularios y estados de citas y objetivos, incluidos ejemplos de fallo e incertidumbre. |
| [`association_creation_test.dart`](test/association_creation_test.dart), [`association_page_test.dart`](test/association_page_test.dart), [`task_objective_display_test.dart`](test/task_objective_display_test.dart) | Selección, asociación, desvinculación y presentación de objetivos con respuestas simuladas. |
| [`cycle2_api_test.dart`](test/cycle2_api_test.dart) | Peticiones, modelos y errores de `Cycle2Api` con `MockClient`. |
| [`integration/`](test/integration/) | Pruebas de widgets con API y MongoDB reales aislados, incluida una interrupción controlada. Se omiten en la ejecución habitual sin configuración explícita. |

Las pruebas simuladas no sustituyen la comprobación frente al servicio real;
las pruebas de widgets con servicio real no equivalen a probar todas las
plataformas ni a una evaluación con personas usuarias. Los procedimientos y
límites se recogen en la [matriz del ciclo 2](../../../proc/ciclos/ciclo-2/verificacion/matriz-cobertura.md)
y en sus evidencias enlazadas.

| Si se modifica… | Revisar inicialmente |
|---|---|
| Configuración de la API | `lib/config/app_config.dart`, `main.dart` y README. |
| Formulario, matriz o estado de tareas | `lib/app.dart` y pruebas de tareas y objetivos. |
| Clasificación manual | `lib/features/tasks/classification_dialog.dart` y `TaskApi`. |
| Citas o presentación temporal | `lib/features/appointments/appointments_page.dart`, `Appointment`, `Cycle2Api` y datos de `timezone`. |
| Objetivos o asociaciones | `lib/features/objectives/`, `Objective`, `Cycle2Api` y pruebas relacionadas. |
| Contrato HTTP o tratamiento de fallos | `lib/services/`, modelos, contratos de API y pruebas unitarias e integración. |

La [guía de pruebas](../../../docs/guides/testing.md) explica cómo ejecutar
`flutter analyze` y `flutter test`. Este documento describe el código revisado;
no declara que se hayan ejecutado esas comprobaciones al redactarlo.
