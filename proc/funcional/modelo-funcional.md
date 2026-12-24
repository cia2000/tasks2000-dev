# Tasks2000: modelo funcional basado en casos de uso

| Campo | Valor |
|---|---|
| Estado | Ciclos 1 y 2 cerrados por decisión del promotor, con los límites de sus actas; [cierre C2](../ciclos/ciclo-2/acta-cierre.md) |
| Versión | 0.2 |
| Fuentes | [Especificación](../requirements/requisitos.propuesta.md), [backlog](../requirements/backlog-requisitos.md), [modelo de dominio](../domain/entities/dominio.md), [alcance del ciclo 1](../ciclos/ciclo-1/alcance.md) y [alcance del ciclo 2](../ciclos/ciclo-2/alcance.md) |
| Límite del sistema | Tasks2000 |

## Actor

**Persona usuaria:** interactúa con Tasks2000 para gestionar sus tareas. Anna es una persona representativa, no un actor técnico distinto. El ciclo 1 no exige autenticación; las cuentas forman parte de requisitos de producto posteriores.

## Catálogo de casos de uso

| ID estable | Caso de uso | Objetivo del actor | Requisitos | Ciclo y comprobaciones |
|---|---|---|---|---|
| CU-001 | Registrar tarea | Conservar una tarea pendiente con datos mínimos. | `RF-001` | Incluido; `C1-AC-01`, `C1-AC-02` |
| CU-002 | Consultar tareas pendientes en la matriz | Localizar tareas clasificadas y sin clasificar. | `RF-012` | Incluido para tareas; exclusión de citas por comprobar después; `C1-AC-04`, `C1-AC-05` |
| CU-003 | Clasificar tarea manualmente | Indicar o cambiar importancia y urgencia. | `RF-011`, `RF-012` | Incluido; `C1-AC-03`, `C1-AC-04` |
| CU-004 | Completar tarea | Reflejar que una tarea pendiente se ha realizado. | Parte de `RF-004` | Incluido para tareas; `C1-AC-06` |
| CU-005 | Recuperar tareas al reabrir | Continuar en el mismo dispositivo con los datos confirmados. | `RNF-010` | Incluido; `C1-AC-07` |
| CU-006 | Registrar cita | Conservar una cita de inicio fijo. | `RF-002` | C2; `C2-AC-01`, `C2-AC-02` |
| CU-007 | Consultar pendientes | Consultar tareas y citas pendientes distinguiendo sus tipos. | `RF-005`, `RF-014` | C2; `C2-AC-03`, `C2-AC-04` |
| CU-008 | Crear objetivo | Registrar un objetivo de un nivel. | `RF-007` | C2; `C2-AC-05`, `C2-AC-06` |
| CU-009 | Consultar objetivos | Revisar los objetivos disponibles y sus datos. | `RF-007` | C2; `C2-AC-05` |
| CU-010 | Modificar objetivo | Cambiar nombre o prioridad de un objetivo. | `RF-007` | C2; `C2-AC-05`, `C2-AC-06` |
| CU-011 | Asociar o cambiar objetivo | Relacionar una tarea o cita con un objetivo existente. | `RF-009` | C2; `C2-AC-07`, `C2-AC-08` |
| CU-012 | Desvincular objetivo | Quitar la relación sin eliminar los elementos. | `RF-009` | C2; `C2-AC-07`, `C2-AC-08` |

Este catálogo es un modelo incremental común, **no una cobertura completa de
los requisitos de producto**. Los casos `CU-006` a `CU-012` modelan el alcance
del ciclo 2 implementado en servicio y cliente. Su aceptación para esta
actividad se basa en la declaración global del promotor y está sujeta a los
límites del [acta](../ciclos/ciclo-2/acta-cierre.md). Reapertura,
edición o eliminación general, lista de completadas, orden avanzado y
automatización siguen pendientes de modelar. La consulta del ciclo 1 no acredita
todo `RF-005`, y completar no acredita la reapertura de `RF-004`.

Los casos `CU-001` a `CU-005` están implementados en el alcance del ciclo 1. El
promotor comunicó que las comprobaciones funcionales se completaron
satisfactoriamente y aceptó su declaración como validación suficiente para esta
actividad. Las pruebas disponibles y la ausencia de registros individuales de
condiciones y resultados se detallan en la
[verificación consolidada](../ciclos/ciclo-1/verificacion/resultados-consolidados.md).
Esto no acredita las partes de requisitos que quedaron fuera del ciclo.

La conservación de citas, objetivos y asociaciones al reabrir se exige como
condición transversal de C2 (`C2-AC-09`), sin convertir `CU-005` en una lista
de completadas ni afirmar recuperación mediante cuenta.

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
- **A2. Tareas completadas:** no aparecen entre las pendientes. Las citas no
  aparecen en los cuadrantes; su exclusión se comprobará en el ciclo 2.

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

En el ciclo 2, la recuperación de citas, objetivos y asociaciones confirmadas
se comprueba como condición transversal `C2-AC-09`. No se exige añadir una
vista de completadas ni se acredita la recuperación mediante cuenta.

## CU-006 · Registrar cita

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El servicio está disponible y la zona horaria de la aplicación es válida. |
| Disparador | La persona desea guardar un compromiso de inicio fijo. |
| Resultado de éxito | La cita queda pendiente y recuperable, con título, inicio inequívoco, zona original y descripción y objetivo si se indicaron. |

**Escenario principal**

1. La persona solicita registrar una cita e introduce título, fecha y hora; puede añadir descripción y asociar un objetivo existente.
2. El sistema informa de la zona configurada que utilizará para interpretar el inicio.
3. La persona confirma.
4. El sistema valida los datos, guarda la cita pendiente y conserva su instante de inicio y zona original.

**Alternativas y excepciones**

- Título vacío o solo espacios, fecha u hora ausentes o inválidas: no se crea la cita y se indica el problema.
- Hora local inexistente o ambigua: no se crea la cita; se explica el problema y se pide otra hora no ambigua.
- Zona no configurada o inválida: el sistema informa y no interpreta silenciosamente el inicio con otra zona.
- Objetivo no existente o fallo de guardado: no se confirma la operación y se informa; no se atribuye una asociación inexistente.
- Si no se indica objetivo ni descripción, la cita puede guardarse igualmente.

**Trazabilidad:** `RF-002`, `RF-009`, `C2-AC-01`, `C2-AC-02`, `C2-AC-08`, `C2-DIS-01`, `C2-DIS-02`, `C2-DIS-05`.

## CU-007 · Consultar pendientes

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El servicio está disponible; puede haber o no pendientes. |
| Disparador | La persona desea revisar tareas y citas pendientes. |
| Resultado de éxito | Puede distinguir sus tipos, consultar sus datos disponibles y acceder a las citas por orden de inicio. |

**Escenario principal**

1. La persona solicita consultar los pendientes.
2. El sistema permite consultar tareas y citas distinguiendo su tipo y sus datos disponibles.
3. Presenta las citas pendientes en una lista separada, ordenada por instante de inicio, con fecha y hora en la zona original de cada cita.
4. La persona puede consultar las tareas ordinarias mediante la matriz y la sección sin clasificar de `CU-002`.

**Alternativas:** si no hay pendientes se muestra un estado vacío. Las citas no
aparecen en los cuadrantes. Si dos citas tienen el mismo instante, el orden
relativo no está garantizado. Un fallo de consulta se comunica a la persona.
No se determina si la presentación conjunta requiere una pantalla o varias.

**Trazabilidad:** `RF-005`, `RF-014`, `RF-012`, `C2-AC-03`, `C2-AC-04`, `C2-DIS-05`.

## CU-008 · Crear objetivo

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El servicio está disponible. |
| Disparador | La persona desea registrar un objetivo. |
| Resultado de éxito | Se conserva un objetivo de un nivel con identificador, nombre y prioridad. |

1. La persona introduce un nombre y una prioridad alta, media o baja.
2. Confirma la creación.
3. El sistema elimina los espacios de los extremos del nombre, valida los datos y guarda el objetivo.

**Alternativas:** un nombre vacío tras recortar espacios o una prioridad no
válida se rechazan con explicación. Se admiten nombres repetidos; los objetivos
se distinguen por su identificador. Un fallo de guardado se comunica sin afirmar
que se haya confirmado. No se crean objetivos hijos ni actividades intermedias.

**Trazabilidad:** `RF-007`, `C2-AC-05`, `C2-AC-06`, `C2-DIS-02`.

## CU-009 · Consultar objetivos

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | El servicio está disponible; puede no haber objetivos. |
| Disparador | La persona quiere revisar o seleccionar un objetivo. |
| Resultado de éxito | Puede consultar los objetivos disponibles con sus datos actuales y distinguirlos al seleccionarlos, incluso si comparten nombre. |

1. La persona solicita consultar los objetivos.
2. El sistema muestra los objetivos disponibles con nombre y prioridad actuales.
3. La persona puede identificar el objetivo que desea consultar o seleccionar.

**Alternativas:** si no hay objetivos, se informa mediante un estado vacío. Un
fallo de consulta se comunica. La forma concreta de distinguir nombres repetidos
se decidirá durante el diseño de interacción.

**Trazabilidad:** `RF-007`, `C2-AC-05`, `C2-DIS-02`.

## CU-010 · Modificar objetivo

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existe un objetivo y el servicio está disponible. |
| Disparador | La persona desea cambiar su nombre o prioridad. |
| Resultado de éxito | Los nuevos datos confirmados se conservan y se muestran al consultar el objetivo y sus asociaciones. |

1. La persona identifica el objetivo y cambia el nombre, la prioridad o ambos.
2. Confirma los cambios.
3. El sistema valida los datos y los conserva.

**Alternativas:** nombre vacío o prioridad inválida: se informa y no se confirma
el cambio. Si el objetivo ya no existe o falla el guardado, se informa sin
afirmar que se ha confirmado. Cambiar el objetivo no modifica el contenido ni
la clasificación de las tareas o citas asociadas.

**Trazabilidad:** `RF-007`, `C2-AC-05`, `C2-AC-06`, `C2-DIS-02`.

## CU-011 · Asociar o cambiar objetivo

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existe una tarea ordinaria o cita y el servicio está disponible. |
| Disparador | La persona quiere relacionar el elemento con un objetivo o cambiar el objetivo asociado. |
| Resultado de éxito | El elemento queda asociado directamente a un único objetivo existente; la consulta muestra los datos actuales del objetivo. |

1. La persona identifica el elemento y selecciona un objetivo existente.
2. Confirma la asociación o el cambio.
3. El sistema conserva la relación y permite consultarla.

**Alternativas:** la asociación puede establecerse al crear el elemento o
posteriormente, según el diseño de interacción. Si el objetivo no existe, la
operación se rechaza sin modificar la asociación anterior. Si falla el guardado
se informa y no se presenta el cambio como confirmado. La asociación no altera
la clasificación ni el cuadrante.

**Trazabilidad:** `RF-009`, `C2-AC-07`, `C2-AC-08`, `C2-DIS-02`.

## CU-012 · Desvincular objetivo

| Campo | Descripción |
|---|---|
| Actor | Persona usuaria |
| Precondición | Existe una tarea ordinaria o cita asociada a un objetivo y el servicio está disponible. |
| Disparador | La persona desea retirar la asociación. |
| Resultado de éxito | La relación desaparece; el elemento y el objetivo se conservan. |

1. La persona identifica el elemento asociado y solicita desvincularlo.
2. Confirma el cambio.
3. El sistema conserva el elemento sin objetivo y permite consultar la ausencia de relación.

**Alternativa:** si falla el guardado se informa y no se presenta el cambio como
confirmado. Desvincular no altera la clasificación ni el cuadrante.

**Trazabilidad:** `RF-009`, `C2-AC-07`, `C2-AC-08`, `C2-DIS-02`.

## Condiciones transversales y dominio

Los flujos seleccionados del ciclo 1 deben poder realizarse a 360 × 800 píxeles conforme a `C1-AC-08`; los recorridos nuevos del ciclo 2 se comprueban según `C2-AC-11`. La persistencia entre aperturas se aplica a los cambios confirmados según el alcance de cada ciclo. Las descripciones anteriores son de análisis y no imponen pantallas, controles ni rutas de API.

El [modelo de dominio común](../domain/entities/dominio.md) contempla título, descripción opcional, estado y clasificación opcional; la combinación de importancia y urgencia determina el cuadrante. La implementación de referencia cubre estos conceptos en el alcance seleccionado para el ciclo 1.

## Anexo: diagrama de casos de uso

El diagrama representa los casos modelados para los ciclos 1 y 2, no su estado
de implementación. La notación gráfica se expresa con Mermaid: los nodos
ovalados representan casos de uso; el recuadro representa el límite del sistema.
Las líneas indican participación, no relaciones UML «include» o «extend».

```mermaid
flowchart LR
    actor["Persona usuaria"]
    subgraph sistema["Tasks2000"]
        CU01(["CU-001<br/>Registrar tarea"])
        CU02(["CU-002<br/>Consultar pendientes en la matriz"])
        CU03(["CU-003<br/>Clasificar tarea manualmente"])
        CU04(["CU-004<br/>Completar tarea"])
        CU05(["CU-005<br/>Recuperar tareas al reabrir"])
        CU06(["CU-006<br/>Registrar cita"])
        CU07(["CU-007<br/>Consultar pendientes"])
        CU08(["CU-008<br/>Crear objetivo"])
        CU09(["CU-009<br/>Consultar objetivos"])
        CU10(["CU-010<br/>Modificar objetivo"])
        CU11(["CU-011<br/>Asociar o cambiar objetivo"])
        CU12(["CU-012<br/>Desvincular objetivo"])
    end
    actor --- CU01
    actor --- CU02
    actor --- CU03
    actor --- CU04
    actor --- CU05
    actor --- CU06
    actor --- CU07
    actor --- CU08
    actor --- CU09
    actor --- CU10
    actor --- CU11
    actor --- CU12
```

La descripción normativa de cada caso, sus alternativas y límites se encuentra en las fichas anteriores.
