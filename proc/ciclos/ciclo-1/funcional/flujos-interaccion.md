# Ciclo 1: flujos de interacción

Estos flujos son propuestas de análisis vinculadas al [escenario](escenario-uso.md), al [modelo funcional común](../../../funcional/modelo-funcional.md) y al [alcance](../alcance.md). Describen acciones y respuestas esperadas, no pantallas ni componentes definitivos. Todos los criterios y pruebas permanecen pendientes.

## F1. Registrar una tarea

**Objetivo:** conservar un asunto pendiente con los datos mínimos.

| Paso | Persona usuaria | Sistema |
|---|---|---|
| 1 | Inicia el registro e introduce un título; puede añadir descripción. | Permite introducir los datos sin exigir fecha, objetivo ni clasificación. |
| 2 | Confirma el registro. | Si el título es válido, guarda la tarea como pendiente; si no se han indicado ambos valores, la mantiene sin clasificar. |
| 3 | Consulta sus pendientes. | Permite recuperar la tarea y los datos confirmados. |

**Alternativas:** con título vacío o solo espacios no se crea la tarea y se informa del dato que falta. La persona puede indicar importancia y urgencia; el diseño decidirá si lo hace durante el registro o mediante F3, sin convertirlo en dato obligatorio.

**Trazabilidad:** `CU-001` (antes `C1-CU-01`), `RF-001`, `C1-AC-01`, `C1-AC-02`.

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Persona
    participant Sistema as Prototipo Tasks2000
    Persona->>Sistema: Iniciar registro e introducir título y descripción opcional
    Persona->>Sistema: Confirmar registro
    alt Título válido
        Sistema->>Sistema: Guardar tarea pendiente sin exigir clasificación
        Sistema-->>Persona: Tarea registrada y recuperable
    else Título vacío o solo espacios
        Sistema-->>Persona: Informar de que falta el título y no crear tarea
    end
```

La clasificación manual puede realizarse mediante F3; el diagrama no fija si se ofrece en el registro o después.

## F2. Consultar pendientes

**Objetivo:** localizar tareas según su clasificación o encontrar las todavía no clasificadas.

1. La persona consulta la matriz.
2. El sistema presenta los cuatro cuadrantes con las tareas pendientes que tengan ambos valores.
3. La persona accede desde la matriz a la sección identificada de tareas sin clasificar.
4. El sistema muestra allí las pendientes sin ambos valores. Una tarea no aparece simultáneamente en un cuadrante y como sin clasificar.

Si no hay tareas, se muestra un estado vacío. Las completadas no aparecen entre las pendientes.

**Trazabilidad:** `CU-002` (antes `C1-CU-02`), `RF-012`, `C1-AC-04`, `C1-AC-05`.

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Persona
    participant Sistema as Prototipo Tasks2000
    Persona->>Sistema: Consultar matriz
    alt Existen tareas pendientes
        Sistema-->>Persona: Mostrar cuadrantes y tareas clasificadas
    else No existen tareas pendientes
        Sistema-->>Persona: Mostrar cuadrantes y estado vacío
    end
    Persona->>Sistema: Acceder a tareas sin clasificar
    Sistema-->>Persona: Mostrar sección separada de tareas sin clasificar
```

## F3. Clasificar o cambiar la clasificación

**Objetivo:** expresar manualmente importancia y urgencia.

1. La persona localiza una tarea pendiente, esté sin clasificar o ya clasificada.
2. Indica o cambia los valores importante/no importante y urgente/no urgente.
3. El sistema guarda los valores confirmados y muestra la tarea en el cuadrante correspondiente.

Mientras no se disponga de ambos valores, la tarea permanece sin clasificar. El ciclo no asigna automáticamente los valores ni exige ordenar las tareas dentro del cuadrante.

**Trazabilidad:** `CU-003` (antes `C1-CU-03`), `RF-011`, `RF-012`, `C1-AC-03`, `C1-AC-04`.

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Persona
    participant Sistema as Prototipo Tasks2000
    Persona->>Sistema: Seleccionar tarea pendiente
    Persona->>Sistema: Indicar o cambiar importancia y urgencia
    alt Ambos valores indicados y confirmados
        Sistema->>Sistema: Guardar clasificación
        Sistema-->>Persona: Mostrar tarea en cuadrante correspondiente
    else Falta algún valor
        Sistema-->>Persona: Mantener tarea sin clasificar
    end
```

## F4. Completar una tarea

**Objetivo:** reflejar que un asunto pendiente ya se ha realizado.

1. La persona localiza una tarea pendiente, clasificada o no.
2. La marca como completada.
3. El sistema registra el estado completado y deja de mostrarla en las vistas de pendientes.

La clasificación anterior o su ausencia se conserva conforme a `RF-004`; la reapertura y la consulta de completadas no se exigen en este ciclo.

**Trazabilidad:** `CU-004` (antes `C1-CU-04`), parte de `RF-004`, `C1-AC-06`.

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Persona
    participant Sistema as Prototipo Tasks2000
    Persona->>Sistema: Seleccionar tarea pendiente
    Persona->>Sistema: Marcar como completada
    Sistema->>Sistema: Registrar estado completado y conservar clasificación
    Sistema-->>Persona: Dejar de mostrarla entre pendientes
```

## F5. Recuperar datos al reabrir

**Objetivo:** continuar desde los datos confirmados en el mismo dispositivo.

1. La persona cierra el prototipo después de registrar o modificar tareas.
2. Vuelve a abrirlo en el mismo dispositivo.
3. El sistema recupera títulos, descripciones disponibles, estados y clasificaciones confirmados; una tarea sin clasificar sigue sin clasificarse.

La operación no exige una cuenta ni garantiza recuperación en otro dispositivo.

**Trazabilidad:** `CU-005` (antes `C1-CU-05`), `RNF-010`, `C1-AC-07`.

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Persona
    participant Sistema as Prototipo Tasks2000
    Persona->>Sistema: Cerrar prototipo tras confirmar cambios
    Persona->>Sistema: Volver a abrir en el mismo dispositivo
    Sistema->>Sistema: Recuperar datos confirmados
    Sistema-->>Persona: Presentar pendientes y clasificaciones recuperadas
```

La conservación del estado completado se comprueba como dato recuperado; el ciclo no exige una vista de tareas completadas.
