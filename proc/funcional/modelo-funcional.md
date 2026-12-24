# Tasks2000: modelo funcional basado en casos de uso

| Campo | Valor |
|---|---|
| Estado | Modelo incremental del ciclo 1 implementado; verificación funcional aceptada según declaración del promotor |
| Versión | 0.1 |
| Fuentes | [Especificación](../requirements/requisitos.propuesta.md), [backlog](../requirements/backlog-requisitos.md), [modelo de dominio](../domain/entities/dominio.md), [alcance del ciclo 1](../ciclos/ciclo-1/alcance.md) |
| Límite del sistema | Tasks2000 |

## Actor

**Persona usuaria:** interactúa con Tasks2000 para gestionar sus tareas. Anna es una persona representativa, no un actor técnico distinto. El ciclo 1 no exige autenticación; las cuentas forman parte de requisitos de producto posteriores.

## Catálogo de casos de uso

| ID estable | Caso de uso | Objetivo del actor | Requisitos | Alcance del ciclo 1 |
|---|---|---|---|---|
| CU-001 | Registrar tarea | Conservar una tarea pendiente con datos mínimos. | `RF-001` | Incluido; `C1-AC-01`, `C1-AC-02` |
| CU-002 | Consultar tareas pendientes en la matriz | Localizar tareas clasificadas y sin clasificar. | `RF-012` | Incluido para tareas; exclusión de citas por comprobar después; `C1-AC-04`, `C1-AC-05` |
| CU-003 | Clasificar tarea manualmente | Indicar o cambiar importancia y urgencia. | `RF-011`, `RF-012` | Incluido; `C1-AC-03`, `C1-AC-04` |
| CU-004 | Completar tarea | Reflejar que una tarea pendiente se ha realizado. | Parte de `RF-004` | Incluido para tareas; `C1-AC-06` |
| CU-005 | Recuperar tareas al reabrir | Continuar en el mismo dispositivo con los datos confirmados. | `RNF-010` | Incluido; `C1-AC-07` |

Este catálogo es la primera versión incremental del modelo común, **no una cobertura completa de los requisitos de producto**. Citas, objetivos, reapertura de tareas, edición o eliminación general, lista de completadas, orden avanzado y automatización siguen siendo capacidades de producto pendientes de modelar, no descartadas. La consulta del ciclo no acredita todo `RF-005`, y completar no acredita la reapertura de `RF-004`.

Los casos `CU-001` a `CU-005` están implementados en el alcance del ciclo 1. El
promotor comunicó que las comprobaciones funcionales se completaron
satisfactoriamente y aceptó su declaración como validación suficiente para esta
actividad. Las pruebas disponibles y la ausencia de registros individuales de
condiciones y resultados se detallan en la
[verificación consolidada](../ciclos/ciclo-1/verificacion/resultados-consolidados.md).
Esto no acredita las partes de requisitos que quedaron fuera del ciclo.

### Equivalencia de identificadores

| Identificador anterior del ciclo 1 | Identificador estable |
|---|---|
| `C1-CU-01` | `CU-001` |
| `C1-CU-02` | `CU-002` |
| `C1-CU-03` | `CU-003` |
| `C1-CU-04` | `CU-004` |
| `C1-CU-05` | `CU-005` |

## CU-001 · Registrar tarea

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El prototipo está disponible en el dispositivo. |
| Disparador | La persona quiere anotar una tarea pendiente. |
| Resultado de éxito | La tarea se guarda como pendiente con título y, si se indicó, descripción. Puede quedar sin clasificar. |

**Escenario principal**

1. La persona solicita registrar una tarea e introduce un título; puede añadir descripción.
2. El sistema permite confirmar sin exigir fecha, objetivo ni clasificación.
3. La persona confirma.
4. El sistema guarda la tarea pendiente y permite recuperarla. Si no se indican ambos valores de clasificación, permanece sin clasificar.

**Alternativas y excepciones**

- **A1. Título vacío o solo espacios:** el sistema no crea la tarea y explica qué dato falta.
- **A2. Clasificación conocida:** la persona puede indicar importancia y urgencia mediante `CU-003`. El diseño decidirá si esta interacción se ofrece durante el registro o después; no es obligatoria para guardar.

## CU-002 · Consultar tareas pendientes en la matriz

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El prototipo está disponible; puede haber o no tareas pendientes. |
| Disparador | La persona quiere localizar o revisar sus tareas pendientes. |
| Resultado de éxito | Puede consultar los cuatro cuadrantes y acceder a las pendientes sin clasificar. |

**Escenario principal**

1. La persona solicita consultar la matriz.
2. El sistema presenta los cuatro cuadrantes con las tareas pendientes que tengan ambos valores.
3. La persona accede desde la matriz a la sección identificada de tareas sin clasificar.
4. El sistema presenta las tareas pendientes sin ambos valores, separadas de los cuadrantes.

**Alternativas**

- **A1. Sin tareas:** el sistema muestra un estado vacío.
- **A2. Tareas completadas:** no aparecen entre las pendientes. La exclusión de citas se comprobará cuando se incorporen en un ciclo posterior.

Una tarea clasificada aparece en un solo cuadrante; no aparece también como sin clasificar.

## CU-003 · Clasificar tarea manualmente

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existe una tarea ordinaria pendiente, clasificada o sin clasificar. |
| Disparador | La persona quiere indicar o cambiar su importancia y urgencia. |
| Resultado de éxito | Los valores confirmados se conservan y la tarea aparece en el cuadrante correspondiente. |

**Escenario principal**

1. La persona identifica la tarea pendiente.
2. Indica o cambia manualmente sus valores: importante/no importante y urgente/no urgente.
3. El sistema guarda los valores confirmados.
4. Al consultar las pendientes, la tarea aparece en el cuadrante que corresponde a la combinación.

**Alternativa:** mientras no se disponga de ambos valores, la tarea permanece sin clasificar. El sistema no asigna un cuadrante silenciosamente. La clasificación automática y el orden avanzado dentro del cuadrante quedan fuera del ciclo 1 y se modelarán posteriormente.

## CU-004 · Completar tarea

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existe una tarea pendiente, clasificada o sin clasificar. |
| Disparador | La persona ha terminado la tarea y quiere reflejarlo. |
| Resultado de éxito | La tarea queda registrada como completada y no aparece en las vistas de pendientes. |

**Escenario principal**

1. La persona identifica la tarea pendiente.
2. Solicita marcarla como completada.
3. El sistema registra el estado completado y deja de mostrarla entre los pendientes.

La clasificación anterior o su ausencia se conserva. No se exige consultar una lista de completadas ni reabrirlas en este ciclo.

## CU-005 · Recuperar tareas al reabrir

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existen datos confirmados en el prototipo del dispositivo. |
| Disparador | La persona vuelve a abrir el prototipo en el mismo dispositivo. |
| Resultado de éxito | Puede continuar con los datos confirmados anteriormente. |

**Escenario principal**

1. La persona cierra el prototipo después de confirmar datos o cambios.
2. Lo vuelve a abrir en el mismo dispositivo.
3. El sistema recupera los títulos, descripciones disponibles, estados y clasificaciones confirmados.
4. Las tareas sin clasificar permanecen sin clasificar y las completadas conservan su estado.

Este caso no exige cuentas, servidor ni sincronización y no acredita `RNF-005`.
La implementación de referencia utiliza una API y MongoDB: recuperar o
modificar datos requiere que el cliente pueda conectarse al servicio. No se
ofrece funcionamiento sin conexión.

## Condiciones transversales y dominio

Los flujos seleccionados deben poder realizarse a 360 × 800 píxeles conforme a `C1-AC-08`. La persistencia entre aperturas se aplica a los cambios confirmados de los casos anteriores. Las descripciones anteriores son de análisis y no imponen pantallas, controles ni arquitectura.

El [modelo de dominio común](../domain/entities/dominio.md) contempla título, descripción opcional, estado y clasificación opcional; la combinación de importancia y urgencia determina el cuadrante. La implementación de referencia cubre estos conceptos en el alcance seleccionado para el ciclo 1.

## Anexo: diagrama de casos de uso

El diagrama representa los casos de uso modelados hasta ahora para Tasks2000; se ampliará en ciclos posteriores. La notación gráfica se expresa con Mermaid: los nodos ovalados representan casos de uso; el recuadro representa el límite del sistema. Las líneas indican participación, no relaciones UML «include» o «extend».

```mermaid
flowchart LR
    actor["Persona usuaria"]
    subgraph sistema["Tasks2000"]
        CU01(["CU-001<br/>Registrar tarea"])
        CU02(["CU-002<br/>Consultar pendientes en la matriz"])
        CU03(["CU-003<br/>Clasificar tarea manualmente"])
        CU04(["CU-004<br/>Completar tarea"])
        CU05(["CU-005<br/>Recuperar tareas al reabrir"])
    end
    actor --- CU01
    actor --- CU02
    actor --- CU03
    actor --- CU04
    actor --- CU05
```

La descripción normativa de cada caso, sus alternativas y límites se encuentra en las fichas anteriores.
