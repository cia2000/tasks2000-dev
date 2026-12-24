# Modelo arquitectónico de software del cliente Flutter

| Campo | Descripción |
|---|---|
| Ámbito | Organización actual del código fuente de `dev/clients/flutter/`. |
| Estado | Descripción del cliente existente, no diseño de una ampliación futura. |
| Referencia de proyecto | [Modelo arquitectónico común](../../../proc/architecture/modelo-arquitectonico.md). |
| Ejecución | [README del cliente](README.md). |

Esta guía explica dónde está cada responsabilidad y cómo circulan los datos.
Complementa el modelo arquitectónico común de `proc/architecture/`; no lo
sustituye ni define un contrato independiente para la API.

## 1. Alcance y contexto

El cliente Flutter actual permite crear y consultar tareas pendientes,
clasificarlas manualmente por importancia y urgencia, y completarlas. Se
comunica por HTTP/JSON con el servicio de datos y necesita una conexión con él.
El cliente no accede directamente a MongoDB.

Aunque el servicio ofrece operaciones de citas y objetivos, **el cliente
actual no contiene sus pantallas, modelos ni llamadas HTTP**. Tampoco
implementa almacenamiento local autónomo, sincronización, cuentas o
funcionamiento sin conexión.

```mermaid
flowchart LR
    P["Persona"] --> UI["Cliente Flutter<br/>web o Android"]
    UI -->|"HTTP / JSON"| API["Servicio de datos<br/>FastAPI"]
    API --> DB[("MongoDB")]
```

La persistencia corresponde al servicio. La lista que mantiene Flutter es una
copia en memoria utilizada para presentar la interfaz, no la fuente persistente
de datos.

## 2. Mapa del código fuente

```text
dev/clients/flutter/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── config/
│   │   └── app_config.dart
│   ├── features/tasks/
│   │   └── classification_dialog.dart
│   ├── models/
│   │   └── task.dart
│   └── services/
│       └── task_api.dart
├── test/
│   └── widget_test.dart
├── android/
├── web/
├── pubspec.yaml
└── pubspec.lock
```

| Artefacto | Elementos principales | Responsabilidad actual |
|---|---|---|
| [`lib/main.dart`](lib/main.dart) | `main` | Punto de entrada: construye la configuración y ejecuta `TasksApp`. |
| [`lib/config/app_config.dart`](lib/config/app_config.dart) | `AppConfig` | Obtiene `API_BASE_URL` mediante `String.fromEnvironment`; usa `http://localhost:8000` por defecto. |
| [`lib/app.dart`](lib/app.dart) | `TasksApp`, `TaskPage`, `_TaskPageState` | Compone la aplicación, crea o recibe el acceso a la API, mantiene el estado de la página y presenta formulario, pendientes y matriz. |
| [`lib/features/tasks/classification_dialog.dart`](lib/features/tasks/classification_dialog.dart) | `ClassificationDialog`, `_ClassificationDialogState` | Presenta y guarda la clasificación manual de una tarea. |
| [`lib/models/task.dart`](lib/models/task.dart) | `Task`, `Task.fromJson` | Representa los datos de tarea que necesita la interfaz y los construye a partir del JSON recibido. |
| [`lib/services/task_api.dart`](lib/services/task_api.dart) | `TaskApi`, `TaskApiException` | Construye peticiones HTTP, codifica y decodifica JSON, comprueba respuestas y devuelve objetos `Task`. |
| [`test/widget_test.dart`](test/widget_test.dart) | Pruebas de widgets y `MockClient` | Ejercita recorridos de interfaz con HTTP simulado. |
| [`pubspec.yaml`](pubspec.yaml), `pubspec.lock` | Dependencias y versiones | Declaran Flutter, `material_ui`, `http` y las dependencias de prueba. |
| `web/`, `android/` | Archivos de plataforma | Contienen el soporte de ejecución para web y Android; no concentran las reglas de tareas. |

Por ejemplo, el [manifest de depuración de Android](android/app/src/debug/AndroidManifest.xml)
permite HTTP sin cifrar para desarrollo. Esa configuración no describe una
solución de transporte seguro para producción.

## 3. Componentes y dependencias

```mermaid
flowchart TD
    MAIN["main()<br/>main.dart"] --> CONFIG["AppConfig<br/>config/app_config.dart"]
    MAIN --> APP["TasksApp<br/>app.dart"]
    CONFIG -->|"apiBaseUrl"| APP
    APP --> PAGE["TaskPage / _TaskPageState<br/>app.dart"]
    APP -->|"crea o recibe"| HTTP["TaskApi<br/>services/task_api.dart"]
    PAGE -->|"carga, crea y completa"| HTTP
    PAGE -->|"abre y recibe resultado"| DIALOG["ClassificationDialog<br/>features/tasks/"]
    DIALOG -->|"clasifica"| HTTP
    PAGE --> MODEL["Task<br/>models/task.dart"]
    DIALOG --> MODEL
    HTTP -->|"Task.fromJson"| MODEL
    HTTP -->|"paquete http<br/>HTTP / JSON"| API["Servicio de datos"]
```

Las flechas muestran uso o paso de datos, no procesos independientes. La
organización es sencilla: **la página combina presentación y coordinación del
estado**; `TaskApi` concentra el acceso HTTP, y `Task` representa los datos
consumidos por la interfaz. No hay un repositorio de cliente, gestor de estado
externo ni una capa de dominio adicional en el código actual.

`TasksApp` acepta opcionalmente un `TaskApi`; si no se proporciona, crea uno
con `config.apiBaseUrl`. `TaskApi` acepta a su vez un `http.Client` opcional.
Las pruebas aprovechan estos puntos para inyectar un cliente HTTP simulado.

## 4. Inicio y ciclo de vida

1. `main()` llama a `AppConfig.fromEnvironment()` y pasa el resultado a
   `TasksApp`.
2. `TasksApp` construye un `MaterialApp` cuya página inicial es `TaskPage`.
   Proporciona un `TaskApi` recibido o crea uno con la URL configurada.
3. Al inicializarse `_TaskPageState`, `initState()` llama a `_load()` para
   solicitar las tareas pendientes.
4. Cuando la página se destruye, `dispose()` libera los controladores de texto
   y llama a `widget.api.close()`, que cierra su cliente HTTP. Esto también
   ocurre si el `TaskApi` se ha inyectado desde fuera.

`API_BASE_URL` es un valor de compilación proporcionado con `--dart-define`.
Para cambiarlo se debe volver a arrancar el cliente; el *hot reload* no cambia
ese valor. Los ejemplos de web y Android están en el [README](README.md).

## 5. Datos, estado y presentación

### Modelo `Task`

`Task.fromJson` lee `id`, `title`, `description`, `important` y `urgent`.
`description`, `important` y `urgent` pueden ser `null`. El modelo del cliente
no conserva el campo `status` de la respuesta: la pantalla solicita al servicio
solo tareas pendientes.

### Estado de la página

`_TaskPageState` mantiene `_tasks` en memoria y utiliza `setState` para
reconstruir la interfaz tras una respuesta o un cambio de estado. También
mantiene `_loading`, `_saving`, `_completing` y `_error`, además de los
controladores del formulario.

- Una tarea se muestra en **Sin clasificar** si `important` o `urgent` es
  `null`, incluida una clasificación parcial.
- `_matrix()` filtra la lista por las cuatro combinaciones booleanas de
  importancia y urgencia. Con al menos 500 píxeles de ancho disponible usa dos
  columnas; con menos, las secciones ocupan el ancho disponible.
- Al crear o clasificar con éxito, se actualiza la lista local con la tarea
  devuelta. Al completar con éxito, se retira de esa lista.
- Tras operaciones asíncronas se comprueba `mounted` antes de actualizar la
  interfaz. Los indicadores y botones reflejan los estados de carga y guardado.

El diálogo de clasificación mantiene temporalmente sus selecciones como
`unset`, `yes` o `no`, y las convierte a `bool?` antes de llamar a la API.
Mientras guarda, deshabilita sus controles; si se confirma la operación, cierra
el diálogo devolviendo la tarea actualizada a la página.

## 6. Flujos de datos

### Carga y creación

```mermaid
sequenceDiagram
    actor P as Persona
    participant V as TaskPage
    participant H as TaskApi
    participant S as Servicio de datos
    V->>H: pending() al iniciar
    H->>S: GET /api/v1/tasks?status=pending
    S-->>H: JSON de tareas
    H-->>V: List<Task>
    V-->>P: Sin clasificar y matriz
    P->>V: Introducir título y descripción
    V->>V: Validar título
    V->>H: create(title, description)
    H->>S: POST /api/v1/tasks
    S-->>H: JSON de tarea creada
    H-->>V: Task
    V->>V: Añadir tarea y actualizar interfaz
```

### Clasificación y finalización

1. Al pulsar **Clasificar**, `TaskPage` abre `ClassificationDialog` con la
   tarea y el mismo `TaskApi`.
2. Al guardar, el diálogo llama a `classify`, que envía
   `PATCH /api/v1/tasks/{id}/classification`. Si tiene éxito, devuelve la tarea
   a `TaskPage`, que sustituye la anterior en `_tasks`.
3. Al pulsar **Completar**, la página llama a `complete`, que envía
   `PATCH /api/v1/tasks/{id}/complete`. Si se confirma, la página retira la
   tarea de `_tasks`; si falla, la conserva visible y muestra un mensaje.

Las operaciones HTTP que utiliza el cliente son estas cuatro:

| Método de `TaskApi` | Petición | Resultado utilizado |
|---|---|---|
| `pending()` | `GET /api/v1/tasks?status=pending` | Lista de `Task`. |
| `create(title, description)` | `POST /api/v1/tasks` | `Task` creada. |
| `classify(id, important, urgent)` | `PATCH /api/v1/tasks/{id}/classification` | `Task` actualizada. |
| `complete(id)` | `PATCH /api/v1/tasks/{id}/complete` | `Task` completada; la página la retira de pendientes. |

Los identificadores incluidos en rutas se codifican con `Uri.encodeComponent`.
La URL base y las rutas de servicio no son navegación de pantallas del cliente.

## 7. Errores y límites de consistencia

`TaskApi._check` acepta respuestas HTTP `2xx` y lanza `TaskApiException` para
otros estados. Actualmente no interpreta el cuerpo estructurado de error de la
API. La página y el diálogo capturan errores y muestran mensajes generales de
interfaz; también pueden recibir errores de conexión o decodificación.

La creación y clasificación actualizan el estado local después de una respuesta
satisfactoria. Si la finalización falla o no se confirma, la tarea permanece
visible y se solicita volver a cargar. Una respuesta de red perdida no demuestra
por sí sola si el servidor guardó o no la operación.

## 8. Pruebas y guía para localizar cambios

[`test/widget_test.dart`](test/widget_test.dart) utiliza `MockClient` del paquete
`http` para simular respuestas. Cubre validación y creación, error de conexión,
clasificación a tamaño móvil, presentación de clasificaciones completas y
parciales, finalización y fallo de finalización. Estas pruebas no conectan con
la API o MongoDB reales y no sustituyen una prueba de integración ni una
evaluación con personas usuarias.

Para orientarse al modificar el cliente:

| Cambio | Punto inicial de revisión |
|---|---|
| URL de la API | `lib/config/app_config.dart` y la configuración de arranque. |
| Contenido de la página, estado o matriz | `lib/app.dart`. |
| Interacción de clasificación | `lib/features/tasks/classification_dialog.dart`. |
| Campos que la interfaz lee de una tarea | `lib/models/task.dart`. |
| Rutas, cuerpos o respuestas HTTP de tareas | `lib/services/task_api.dart` y el contrato de la API. |
| Recorridos de interfaz existentes | `test/widget_test.dart`; ampliar pruebas junto a cualquier cambio. |

La [guía de pruebas](../../../docs/guides/testing.md) explica cómo ejecutar
`flutter analyze` y `flutter test`. Este documento describe el código revisado;
no declara que se hayan ejecutado esas comprobaciones al redactarlo.
