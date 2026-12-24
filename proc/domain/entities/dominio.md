# Tasks2000: propuesta de modelo de entidades de dominio

| Campo | Valor |
|---|---|
| Identificador | `DOM-001` |
| Versión y estado | 0.6 · Modelo conceptual común incrementado para el ciclo 2; servicio y cliente implementados para el alcance seleccionado, con límites del acta de cierre |
| Responsable | Equipo docente y equipo de análisis |
| Ciclo | Sin asignar |
| Próxima revisión | Al acordar las reglas y resolver las cuestiones abiertas del dominio. |
| Origen | [Modelo de la visión](../../../docs/vision/vision.md#modelo-de-entidades-conceptual-de-dominio-de-negocio-de-la-herramienta), [propuesta de requisitos](../../requirements/requisitos.propuesta.md) y [comparativa de Anna y Marco](../../research/users/comparativa-Anna-Marco/README.md). |
| Artefactos derivados | [Arquitectura](../../architecture/modelo-arquitectonico.md), implementación y [verificación del ciclo 1](../../ciclos/ciclo-1/verificacion/resultados-consolidados.md); capacidades posteriores pendientes. |

> Las [decisiones de revisión](../../requirements/decisiones-revision.md)
> prevalecen sobre alternativas históricas. El modelo incorpora las decisiones
> principales acordadas y conserva explícitamente los detalles pendientes.
> Una regla conceptual de producto no se considera implementada por figurar aquí.

### Cambios visibles en la versión 0.2

**Actualizado en aquella versión:** `PlanItem` se limita a objetivos de un nivel, con asociación directa opcional a `Task`; las tareas sin clasificar se conservan visibles; se sustituye la precedencia festiva candidata por la acordada desde medianoche. Se incorporan la conversión explícita de tipos temporales, la decisión ante recordatorios invalidados y el propósito de `TaskGroup` como categoría temática. Las cuestiones que entonces quedaron abiertas se resolvieron parcialmente en decisiones posteriores.

En 0.3 se aclara que el título es obligatorio y la descripción opcional para tareas y citas. La clasificación puede ser manual o automática; los datos y mecanismo de esta última quedan pendientes, sin añadir entidades especulativas.

En 0.5 se alinean los textos con `REV-05`, `REV-07` y `REV-11`, se hace
explícita la clasificación parcial y se documenta la correspondencia con el
prototipo del ciclo 1. No se amplía el alcance de ese ciclo ni se dan por
implementadas las capacidades futuras.

En 0.6 se incorpora la zona original de las citas y se precisan las reglas de
objetivos y asociaciones validadas para el ciclo 2. Se distingue el modelo de
producto de las decisiones técnicas previstas de almacenamiento e inicialización.
El servicio y el cliente han incorporado esas capacidades; el promotor ha
cerrado el incremento con los límites del [acta](../../ciclos/ciclo-2/acta-cierre.md).

Origen de los cambios: [revisión REV-01–REV-12](../../requirements/revision-requisitos-dominio.md). Los diagramas muestran la propuesta actual, no una implementación ni decisiones que se hayan dejado abiertas.


## 1. Propósito y alcance

Este documento describe **conceptos del dominio, sus atributos relevantes, relaciones y reglas** para Tasks2000. Parte de los diagramas de la visión y los contrasta con las necesidades, `ESP-REQ-001` y las decisiones aceptadas. No selecciona un MVP ni planifica ciclos: esas selecciones están en el [plan de ciclos](../../requirements/plan-ciclos.md).

Un diagrama conceptual no es una base de datos ni un conjunto de clases de implementación. Los tipos expresan el significado de los datos; no determinan tecnologías, tablas, claves externas, interfaces, APIs o algoritmos. Los atributos con `?` son opcionales. Los identificadores indican **identidad conceptual estable**, no un formato o mecanismo de generación.

Las clases y asociaciones se representan en **diagramas de clases UML mediante Mermaid**. Las multiplicidades se leen en el extremo junto a la clase: `0..1` es cero o una instancia; `0..*`, cero o más. Enlaces y multiplicidades son decisiones de esta propuesta, salvo donde se indica que proceden de la visión.

## 2. Modelo de partida y cambios propuestos

La visión considera incompleto el modelo conceptual. En sus dos diagramas aparecen:

| Elemento | En la visión | Tratamiento en esta propuesta |
|---|---|---|
| `User` | Tiene `email`; se relaciona con un plan, periodos y una matriz. | Se conserva como titular del ámbito personal; la identidad y las credenciales no se confunden con las personas ficticias Anna o Marco. |
| `Plan`, `PlanItem` | `Plan` contiene una jerarquía de `PlanItem`. Un nodo de primer nivel representa un objetivo; niveles inferiores pueden representar actividades. `PlanItem` tiene `label`, `weight` y `deadline`. | **REV-06:** un único nivel y asociación directa; prioridad alta, media o baja. |
| `Task`, `DateType` | `Task` tiene `title`, `description`, `duration`, `deadline` opcional y `dateType`: `FIXED`, `DEADLINE`, `ANYTIME`. | Se conserva una sola entidad para tareas y citas; se distinguen inicio fijo y plazo, y se añaden estado y datos necesarios para las propuestas. |
| `TaskGroup` | Tiene `label` y se relaciona con `Task`; el diagrama muestra un agregado compartido y `groups 1..*` en el extremo del grupo. | **REV-11:** categoría temática independiente; pertenencia opcional y múltiple. |
| `Matrix`, `MatrixTask` | Cada usuario tiene una matriz; cada entrada enlaza una tarea y contiene `important` y `urgent`. | Se conservan. La ubicación se deriva de los dos indicadores; no se guarda una segunda clasificación contradictoria. |
| `Period`, `Schedule` | Figuran vinculados a `User` y entre sí; los extremos, atributos y significado temporal no se desarrollan en el texto. | Se propone `Period` como vigencia entre fechas y `Schedule` como pauta recurrente de franjas semanales. Sus atributos, excepciones y multiplicidades amplían el modelo original. |

### Desviaciones deliberadas respecto al diagrama original

1. El diagrama original dibuja **composición** de `PlanItem` hacia `Task`. El modelo la cambia por una **asociación opcional**: la tarea existe aunque no se haya asociado a un objetivo. Esto matiza la visión y responde a `RF-001`, `RF-008` y `RF-009`. Conforme a `REV-07`, al eliminar un objetivo tras informar y confirmar se conservan las tareas desvinculadas; otras políticas de eliminación siguen abiertas.
2. **REV-06 y REV-07:** se simplifica el plan a un solo nivel de objetivos, sin actividades intermedias, y se asocia cada tarea directamente a cero o un objetivo.
3. **REV-11:** `TaskGroup` se interpreta como categoría temática; la pertenencia se modifica a `0..*`, opcional y múltiple.
4. El diagrama original no especifica suficientemente la identidad temporal o el estado. El modelo añade conceptos para expresar los requisitos; su presencia no implica que todos estén implementados o verificados.

## 3. Núcleo: usuario, plan y tareas

```mermaid
classDiagram
    class User {
        id: UserId
        email: Email
        timeZone: TimeZoneId
    }
    class Plan {
        id: PlanId
    }
    class PlanItem {
        id: PlanItemId
        label: Text
        weight: Priority
        deadline: DateTime?
    }
    class Task {
        id: TaskId
        title: Text
        description: Text?
        state: TaskState
        dateType: DateType
        fixedStart: DateTime?
        fixedStartZone: TimeZoneId?
        deadline: DateTime?
        duration: Duration?
        createdAt: DateTime
        progressNote: Text?
    }
    class TaskGroup {
        id: TaskGroupId
        label: Text
    }
    class TaskState {
        <<enumeration>>
        PENDING
        COMPLETED
    }
    class DateType {
        <<enumeration>>
        FIXED
        DEADLINE
        ANYTIME
    }
    class Priority {
        <<enumeration>>
        HIGH
        MEDIUM
        LOW
    }
    User "1" -- "1" Plan : owns
    User "1" -- "0..*" Task : owns
    User "1" -- "0..*" TaskGroup : owns
    Plan "1" *-- "0..*" PlanItem : contains
    PlanItem "0..1" -- "0..*" Task : classifies
    Task "0..*" -- "0..*" TaskGroup : groups
    Task --> TaskState
    Task --> DateType
    PlanItem --> Priority
```

La asociación `PlanItem`–`Task` se representa sin diamante: **borrar o desvincular un nodo no destruye por defecto la tarea**. `User`–`Task` expresa titularidad, no una decisión sobre borrado en cascada o almacenamiento. Los nombres en inglés mantienen la terminología de la visión; las etiquetas de interfaz quedan fuera de este modelo.

### 3.1 `User`

| Atributo | Significado y restricción | Origen |
|---|---|---|
| `id: UserId` | Identifica conceptualmente a la cuenta o titular. | RF-025, RF-029, RNF-003; adición. |
| `email: Email` | Dirección de contacto o identificación; aparece en el diagrama original. Su carácter obligatorio y unicidad están pendientes. | Visión, figura 1; RF-025. |
| `timeZone: TimeZoneId` | Posible zona personal para interpretar y presentar datos temporales del producto; su configuración y evolución por usuario siguen pendientes. No sustituye la zona original conservada para una cita. | RF-002, RF-019 y dudas temporales. |

La autenticación, las credenciales, el consentimiento legal y la eliminación efectiva requieren diseño y políticas adicionales; no se incluyen contraseñas ni secretos como atributos del dominio.

En el prototipo del ciclo 2 no se implementan cuentas ni una configuración de
zona por usuario: el servicio proporciona la zona configurada para crear
citas. No se decide con ello cómo funcionará una futura zona personal.

### 3.2 `Plan` y `PlanItem`

| Elemento | Atributo | Significado y restricción | Origen |
|---|---|---|---|
| `Plan` | `id: PlanId` | Identidad del plan de un usuario. Se propone exactamente un plan personal por usuario. | Visión, figura 1; RF-007. |
| `PlanItem` | `id: PlanItemId` | Identidad estable de un nodo del plan. | Adición. |
| `PlanItem` | `label: Text` | Nombre no vacío del objetivo. | Visión; RF-007. |
| `PlanItem` | `weight: Priority` | Prioridad del objetivo: `HIGH`, `MEDIUM` o `LOW`. Su contribución al orden sigue la regla acordada en REV-05. | Visión `weight`; RF-007, RF-013; REV-05. |
| `PlanItem` | `deadline: DateTime?` | Fecha y hora límite opcional del nodo; la visión solo indica `date`, por lo que la precisión es propuesta. No sustituye el plazo propio de una tarea. | Visión; N-003, NM-05. |

**Estructura acordada:** cada `PlanItem` representa un objetivo de un único nivel y pertenece a un plan; no hay nodos de actividad ni relación jerárquica entre objetivos en esta propuesta. Una tarea puede asociarse directamente a cero o un objetivo. Sin asociación, sigue existiendo y se considera sin objetivo. Al eliminar un objetivo, previa información y confirmación, sus tareas se conservan desvinculadas (REV-06 y REV-07).

**Reglas del ciclo 2:** el nombre se valida tras eliminar los espacios iniciales
y finales y no puede quedar vacío; se admiten nombres repetidos porque la
identidad del objetivo es independiente del nombre. Una tarea ordinaria o cita
puede asociarse, cambiar de objetivo o desvincularse; la consulta de la relación
presenta los datos actuales del objetivo. Estas operaciones no cambian la
clasificación de la tarea ni la posición en la matriz. El ciclo 2 no implementa
la eliminación de objetivos. Véase
[`C2-DIS-02`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-02--objetivos-y-asociaciones).

### 3.3 `Task` y `DateType`

| Atributo | Significado y restricción | Origen |
|---|---|---|
| `id: TaskId` | Identidad estable de tarea o cita. | Adición; RF-003, RF-004. |
| `title: Text` | Texto breve no vacío que identifica la tarea o cita; no se admiten solo espacios. | Visión `title`; RF-001, RF-002. |
| `description: Text?` | Detalle adicional opcional; no se confunde con el texto mínimo de identificación. | Visión; RF-003. |
| `state: TaskState` | `PENDING` o `COMPLETED`; una reapertura vuelve a `PENDING`. Archivo y eliminación no son estados incluidos en esta propuesta. | RF-004–RF-006. |
| `dateType: DateType` | `FIXED` para cita, `DEADLINE` para plazo o `ANYTIME` para tarea sin fecha. | Visión; RF-002, RF-010, RF-014. |
| `fixedStart: DateTime?` | Instante inequívoco de inicio de una cita; obligatorio para `FIXED` y ausente en los demás tipos de la tabla. | RF-002, RF-014; C2-DIS-01 y C2-DIS-05. |
| `fixedStartZone: TimeZoneId?` | Zona utilizada para interpretar la fecha y hora local de la cita y presentar su inicio original; obligatoria para `FIXED` y ausente en los demás tipos de la tabla. | RF-002, RF-014; C2-DIS-01 y C2-DIS-05. |
| `deadline: DateTime?` | Último instante deseado de una tarea con plazo; obligatorio únicamente para `DEADLINE`. | Visión `deadline`; RF-010. |
| `duration: Duration?` | Estimación positiva de duración; puede faltar. En `FIXED`, si se conoce, permite inferir el fin del intervalo, sin confundirlo con el plazo. La interpretación para tareas ordinarias es estimación de esfuerzo, no un horario reservado. | Visión `duration`; RF-010, RF-022. |
| `createdAt: DateTime` | Momento de creación. `REV-05` lo utiliza como último criterio acordado de orden; falta decidir el desempate si coincide. No se exige en el prototipo del ciclo 1. | RF-013; REV-05. |
| `progressNote: Text?` | Nota de seguimiento que se puede modificar; no implica un historial de versiones. | RF-018; NM-02, PM-05. |

**Invariantes temporales propuestos:**

| `dateType` | `fixedStart` | `fixedStartZone` | `deadline` | Interpretación |
|---|---|---|---|---|
| `FIXED` | Obligatorio | Obligatoria | Ausente | Cita con inicio fijo. La hora final solo se deriva si hay duración. |
| `DEADLINE` | Ausente | Ausente | Obligatorio | Tarea con fecha límite. No se presupone una hora reservada para ejecutarla; fuera del ciclo 2. |
| `ANYTIME` | Ausente | Ausente | Ausente | Tarea sin fecha; no se considera vencida. |

Para `FIXED`, `duration` puede faltar: **no se puede determinar el fin ni afirmar
un solapamiento de intervalos completo**. En el ciclo 2 el servicio utiliza su
zona configurada para interpretar las citas nuevas; cada cita conserva su
instante y zona original aunque cambie la configuración posterior. Las citas se
ordenan por instante y se presentan en su zona original. Si la hora local es
inexistente o ambigua, se explica el problema y se pide otra hora no ambigua.
Véase [`C2-DIS-05`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-05--configuración-y-presentación-de-la-zona-horaria).

La conversión entre tipos es una capacidad futura explícita: se solicitan los
datos necesarios y se avisa antes de descartar información temporal incompatible,
incluida la zona del inicio cuando corresponda; no se elimina silenciosamente
(REV-08). No se implementa en el ciclo 2. El tratamiento de cambios de hora de
otras capacidades temporales y los formatos físicos siguen pendientes.

### 3.4 `TaskGroup`

`TaskGroup` tiene `id: TaskGroupId` y `label: Text` no vacío. Representa una categoría que agrupa tareas del mismo titular por tema o ámbito (REV-11); no equivale a un objetivo, periodo, dependencia ni cuadrante. La pertenencia es opcional y múltiple. Al eliminar una categoría previa confirmación se eliminan sus vínculos, no las tareas; vincular o desvincular no altera objetivo ni clasificación.

## 4. Priorización: matriz y entradas

```mermaid
classDiagram
    class User {
        id: UserId
    }
    class Matrix {
        id: MatrixId
    }
    class MatrixTask {
        id: MatrixTaskId
        important: Boolean?
        urgent: Boolean?
    }
    class Task {
        id: TaskId
        dateType: DateType
        state: TaskState
    }
    User "1" -- "1" Matrix : owns
    Matrix "1" *-- "0..*" MatrixTask : contains
    MatrixTask "0..1" -- "1" Task : classifies
```

| Entidad | Atributos y significado | Origen |
|---|---|---|
| `Matrix` | `id: MatrixId`; matriz personal. Los cuatro cuadrantes son una **vista derivada**, no cuatro entidades persistentes. | Visión, figura 2; RF-012. |
| `MatrixTask` | `id: MatrixTaskId`, `important: Boolean?`, `urgent: Boolean?`; valores de clasificación, cada uno indicado o sin indicar. Solo la combinación de ambos determina un cuadrante. | Visión; RF-011, RF-012; alcance del ciclo 1. |

Cada entrada pertenece a una matriz y refiere exactamente una tarea del mismo usuario. Una tarea tiene **como máximo una entrada** en su matriz personal, no una por cuadrante. Las citas `FIXED` no tienen entrada de matriz en esta propuesta y se consultan por inicio; las tareas ordinarias completadas pueden conservar su evaluación, pero no aparecen en la matriz de pendientes.

**Clasificación inicial — REV-04:** se puede guardar una tarea sin importancia ni urgencia o con uno de los valores sin indicar; queda **pendiente sin clasificar** y debe poder consultarse sin asignarla a un cuadrante. Conceptualmente puede no existir entrada o existir una entrada con valores incompletos; `MatrixTask` es `0..1`. Cuando se indiquen ambos valores, la tarea puede situarse en su cuadrante. Al completar se conserva la clasificación o ausencia de ella; al reabrir se recupera.

Cuando ambos valores están indicados, los cuadrantes corresponden a las cuatro combinaciones de `important` y `urgent`. **REV-05:** el orden acordado es plazo, prioridad de objetivo, duración y creación, con tratamiento de ausencias especificado en [decisiones de revisión](../../requirements/decisiones-revision.md#rev-05--orden-en-cuadrantes); el empate final queda pendiente. `quadrant` es un valor derivado, no una fuente independiente de clasificación.

## 5. Tiempo, recordatorios y seguimiento

```mermaid
classDiagram
    class User {
        id: UserId
    }
    class Schedule {
        id: ScheduleId
        label: Text
    }
    class Period {
        id: PeriodId
        startDate: Date
        endDate: Date
    }
    class ScheduleSlot {
        id: ScheduleSlotId
        dayOfWeek: DayOfWeek
        startTime: LocalTime
        endTime: LocalTime
        endsNextDay: Boolean
        label: Text
        kind: SlotKind
    }
    class ScheduleException {
        id: ScheduleExceptionId
        date: Date
        reason: Text?
    }
    class Reminder {
        id: ReminderId
        remindAt: DateTime
        enabled: Boolean
        channel: ReminderChannel
    }
    class DependencyNote {
        id: DependencyNoteId
        text: Text
        status: DependencyStatus
    }
    class Task {
        id: TaskId
    }
    class SlotKind {
        <<enumeration>>
        AVAILABLE
        REST
        OCCUPIED
    }
    class DayOfWeek {
        <<enumeration>>
        MONDAY
        TUESDAY
        WEDNESDAY
        THURSDAY
        FRIDAY
        SATURDAY
        SUNDAY
    }
    class ReminderChannel {
        <<enumeration>>
        DEVICE
    }
    class DependencyStatus {
        <<enumeration>>
        PENDING
        CLARIFIED
    }
    User "1" -- "0..*" Schedule : owns
    User "1" -- "0..*" Period : defines
    Period "0..*" -- "1" Schedule : default
    Schedule "1" *-- "0..*" ScheduleSlot : contains
    Period "1" *-- "0..*" ScheduleException : includes
    ScheduleException "0..*" -- "1" Schedule : alternative
    Task "1" *-- "0..*" Reminder : has
    Task "1" *-- "0..*" DependencyNote : records
    ScheduleSlot --> SlotKind
    ScheduleSlot --> DayOfWeek
    Reminder --> ReminderChannel
    DependencyNote --> DependencyStatus
```

| Entidad | Atributos propuestos | Reglas y origen |
|---|---|---|
| `Period` | `id: PeriodId`, `startDate: Date`, `endDate: Date`. | Representa una **vigencia**, con ambas fechas incluidas; `startDate ≤ endDate`. Pertenece a un usuario y referencia un horario ordinario del mismo usuario. Las vigencias de un usuario no se solapan. RF-021, RF-036; visión, figura 1. |
| `Schedule` | `id: ScheduleId`, `label: Text`. | Define una pauta reutilizable de franjas semanales: por ejemplo «horario de curso» o «horario festivo». Pertenece a un usuario y puede usarse como horario ordinario o alternativo en varias fechas. La visión no detalla su significado ni atributos. |
| `ScheduleSlot` | `id: ScheduleSlotId`, `dayOfWeek: DayOfWeek`, `startTime: LocalTime`, `endTime: LocalTime`, `endsNextDay: Boolean`, `label: Text`, `kind: SlotKind`. | Franja que comienza en el día semanal indicado y se repite mientras su horario sea aplicable. `label` permite expresar trabajo, tareas domésticas o estudio; `kind` distingue provisionalmente `AVAILABLE`, `REST` y `OCCUPIED`. El horario es local a la zona del usuario; el significado exacto de disponibilidad y categorías queda pendiente. |
| `ScheduleException` | `id: ScheduleExceptionId`, `date: Date`, `reason: Text?`. | Para una fecha concreta de una vigencia, referencia un horario alternativo del mismo usuario. Puede representar un festivo sin incluir datos de terceros. La fecha debe estar dentro de la vigencia. Identificar automáticamente festivos o obtener calendarios externos **no se presupone**. |
| `Reminder` | `id: ReminderId`, `remindAt: DateTime`, `enabled: Boolean`, `channel: ReminderChannel`. | Recordatorio configurado para una tarea o cita con fecha; varios son una propuesta. `DEVICE` representa un canal de dispositivo sin fijar implementación. El permiso y la entrega efectiva son condiciones externas: `enabled` **no garantiza recepción**. RF-019, RF-020. |
| `DependencyNote` | `id: DependencyNoteId`, `text: Text`, `status: DependencyStatus`. | Registra una dependencia como información personal, `PENDING` o `CLARIFIED`. No crea usuarios, asignaciones ni datos de contacto de terceros. RF-024; PM-08. |

### Interpretación de la recurrencia y las excepciones

Las reglas acordadas se distinguen de los detalles que aún son candidatos:

1. Para una fecha local dentro de la vigencia, se utiliza la excepción de esa fecha si existe; en otro caso, el horario ordinario. En ambos casos se toman las franjas cuyo `dayOfWeek` coincide con el día de la fecha. Se propone como máximo una excepción por fecha y vigencia.
2. Una franja con `endsNextDay = false` debe terminar después de comenzar. Si `endsNextDay = true`, termina en el día natural siguiente: por ejemplo, el lunes de 22:00 a 06:00 termina el martes a las 06:00. Se propone una duración positiva de hasta 24 horas; las reglas para duraciones mayores y cambios de hora están pendientes.
3. **REV-02:** el horario festivo prevalece desde las 00:00; la franja iniciada el día anterior se recorta y los huecos festivos quedan sin franja asignada.
4. El periodo limita las **fechas de inicio**. Una franja que comienza el último día puede terminar al día siguiente, salvo por el recorte festivo. Para consultar un día se incluyen las franjas iniciadas el día anterior que sigan activas.
5. Se rechazan vigencias solapadas y franjas solapadas del mismo horario; se admiten franjas contiguas.

**Ejemplo del horario propuesto por el docente:** un `Period` desde el 31 de agosto hasta el 20 de diciembre referencia un `Schedule` ordinario. Para el lunes contiene franjas locales de trabajo 07:00–15:30, descanso 15:30–16:30, tareas domésticas 16:30–19:30, estudio 19:30–22:00 y sueño 22:00–06:00 del martes (`endsNextDay = true`). Para un lunes festivo dentro de esa vigencia, un `ScheduleException` para esa fecha referencia un horario alternativo con sus propias franjas de lunes. **No se han inventado las horas de ese horario festivo** ni las pautas de otros días.

**Solapamiento:** una vez materializadas las franjas aplicables en intervalos de instantes conocidos `[a,b)` y `[c,d)`, existe intersección si `a < d` y `c < b`; dos intervalos que solo comparten un extremo no se solapan. Una cita `FIXED` con `fixedStart` y `duration` permite construir su intervalo; un plazo no es el inicio de una reserva. Si falta duración, no puede concluirse un solapamiento completo. RF-022 exige informar antes de confirmar cuando sea evaluable, sin bloquear la decisión.

Se usa la zona horaria configurada y los festivos se indican explícitamente. La conversión de horas locales inexistentes o ambiguas y los turnos irregulares necesitan más detalle. Si se necesita asignar una tarea ordinaria a un intervalo, deberá estudiarse un concepto de **bloque planificado**; ni la pauta recurrente ni el plazo hacen esa asignación automáticamente.

## 6. Operativas asistidas con IA: pendiente de definición

La clasificación automática de `RF-033` genera una propuesta revisable y exige confirmación mediante `RF-028`; no presupone IA. La asistencia de planificación con IA de `RF-027` es independiente y su operativa aún no está definida.

Por tanto, **no se incorporan por ahora entidades específicas de planificación con IA**. En particular, se retiran de esta propuesta `PlanningProposal` y `ProposedChange`: su inclusión suponía una planificación y unos cambios propuestos cuya naturaleza no se ha acordado.

Antes de volver a modelar esta parte deben definirse el objetivo de la asistencia, las operaciones que puede sugerir o ejecutar, los datos utilizados, la intervención de la persona y las condiciones de privacidad. La clasificación en la matriz y el orden de tareas no implican por sí solos la asignación de tareas a intervalos temporales.

Si se usa IA externa, `RF-026` exige información previa y `RNF-009` minimización. Deben definirse los datos necesarios y las demás condiciones para cada operación antes de su implementación.

## 7. Reglas de consistencia transversales

| ID | Regla propuesta | Fundamento |
|---|---|---|
| RD-01 | Una tarea, sus grupos, su nodo de plan y su entrada de matriz, si existen, pertenecen al mismo usuario. | N-009; RNF-003; integridad conceptual. |
| RD-02 | Cada `PlanItem` es un objetivo de un único nivel; las tareas se asocian directamente de forma opcional, sin actividades intermedias. | REV-06, REV-07; RF-009. |
| RD-03 | Eliminar un objetivo requiere informar y confirmar; sus tareas se conservan desvinculadas. | REV-07; RF-008, AC-010. |
| RD-04 | Cada tarea tiene un único estado y un único tipo temporal; los campos temporales cumplen la tabla de §3.3. | RF-004, RF-010, RF-014. |
| RD-05 | Una entrada de matriz refiere una única tarea ordinaria del mismo usuario y no hay dos entradas para esa tarea en su matriz. | Visión, figura 2; RF-012. |
| RD-06 | Completar no elimina la tarea ni su clasificación, la excluye de pendientes y desactiva avisos activos; al reabrir conserva la clasificación y no reactiva avisos automáticamente. | RF-004–RF-006, RF-019; REV-04, REV-09. |
| RD-07 | Un recordatorio se programa para un instante futuro y una tarea con fecha. Si un cambio de fecha lo invalida, se pide cambiarlo o desactivarlo antes de confirmar; los válidos se conservan. Al eliminar el compromiso se eliminan sus recordatorios. | REV-09; RF-019, RF-016. |
| RD-08 | Un compromiso y una franja recurrente solo se comparan como intervalos después de determinar su fecha aplicable y sus límites. Una tarea con plazo no adquiere por ello un bloque de ejecución. | RF-022, AC-028; NM-07. |
| RD-09 | La propuesta de clasificación solo se aplica tras confirmación; si faltan datos necesarios no se inventa una clasificación. Un envío a IA externa requiere información previa y minimización. | RF-026, RF-028, RF-033, RF-037; RNF-009. |
| RD-10 | La prioridad del objetivo y el plazo pueden afectar al orden propuesto, pero no representan necesariamente todos los criterios humanos; no se deducen energía o importancia personal de datos ausentes. | RF-013; NM-03, NM-07. |

## 8. Ejemplo de instancias, no de interfaz

Una persona tiene un plan con el objetivo **«Completar un curso»** (`PlanItem`, con una prioridad de la escala alta, media o baja). La tarea ordinaria **«Leer el primer tema»** se asocia directamente a ese objetivo y tiene tipo `ANYTIME`. No hay una actividad intermedia (REV-06).

En la misma cuenta existe la cita **«Tutoría»**, `FIXED`, con fecha y hora de inicio y sin duración conocida. La cita aparece en la lista de citas; no se puede determinar su fin para comparar solapamientos completos. Otra tarea, **«Comprar material»**, no se asocia a ningún nodo y sigue siendo propiedad del usuario. Son datos ficticios para explicar el modelo, no relatos de Anna o Marco.

## 9. Trazabilidad de entidades

| Elemento | Requisitos relacionados | Fuentes de necesidad o premisa |
|---|---|---|
| `User` | RF-025, RF-029; RNF-003–RNF-005 | N-009, N-013; PROB-009; visión, figura 1. |
| `Plan`, `PlanItem` | RF-007–RF-009 | N-003, N-012; PROB-003; NM-05, PM-06; visión §§125–145. RF-023 retirado. |
| `Task`, `DateType`, `TaskState` | RF-001–RF-006, RF-010, RF-014–RF-018 | N-001, N-002, N-006–N-008; PROB-001, PROB-002, PROB-007; NM-01, NM-02, NM-04; PM-01, PM-05. |
| `Matrix`, `MatrixTask` | RF-011–RF-013 | N-004, PROB-004; NM-03, PM-03; visión §§170–187. |
| `Period`, `Schedule`, `ScheduleSlot`, `ScheduleException` | RF-021, RF-022 | N-005, N-010, PROB-005; NM-04, NM-07; PM-04, PM-07; visión, figura 1 y §94; recurrencias y excepciones recogidas en los requisitos y decisiones, con detalles aún abiertos. |
| `Reminder` | RF-019, RF-020 | N-001, N-008, PROB-008; NM-02, PM-02. |
| `DependencyNote` | RF-024 | NM-08, PM-08; hipótesis condicional. |
| Operativa con IA, sin entidades definidas | RF-026–RF-028; RNF-009 | N-009, N-011; PROB-009, PROB-010; visión §11. Relación conceptual pendiente de revisión. |
| `TaskGroup` | RF-032, RF-034, RF-035: consulta, gestión y vínculos opcionales múltiples. | Visión, figura 1; REV-11: categorías temáticas. |

Las condiciones de rendimiento, accesibilidad, protección de transporte, recuperación y calidad de uso tienen trazabilidad en la especificación, pero no se resuelven únicamente añadiendo atributos a entidades.

## 10. Decisiones y preguntas pendientes

1. **Matriz:** el diagrama propone una matriz personal por usuario; confirmar esa multiplicidad si evoluciona el producto y concretar el mecanismo de clasificación automática. Se acordaron clasificación manual y conservación al completar y reabrir.
2. **Plan:** se acordaron un solo nivel, asociación opcional, prioridad alta/media/baja y conservación de tareas al eliminar el objetivo.
3. **Datos y tipos:** precisar límites de texto, correo opcional u obligatorio, precisión de instantes, transiciones entre tipos temporales y fechas históricas. La zona de creación y presentación de citas del ciclo 2 está acordada; concretar su configuración y los formatos técnicos. Definir desempates con igual `createdAt` y la política temporal de capacidades posteriores.
4. **Horarios:** concretar el conjunto completo de categorías, efectos de eliminar horarios referenciados y cambios de hora; decidir si hacen falta bloques de ejecución de tareas ordinarias.
5. **Recordatorios:** definir canal, permisos y si se admiten múltiples avisos; `enabled` no es prueba de recepción.
6. **IA y seguridad:** definir primero qué operativa se asistirá y si requiere entidades propias; después concretar autorización, destinatario, finalidad, datos, conservación, intervención humana y posibles conflictos.
7. **`TaskGroup`:** pertenencia opcional y múltiple y operaciones de gestión acordadas; concretar detalles adicionales no especificados antes de implementar.
8. **Modelo frente a requisitos:** RF-022 compara solo intervalos completos conocidos; los momentos y categorías de aviso se acordaron en REV-03 y están recogidos en los requisitos. Mantener la coherencia al concretar las categorías restantes. RF-023 fue retirado.
9. **Privacidad y ciclo de vida:** establecer qué ocurre al eliminar cuenta, plan o tarea con sus referencias, avisos y datos derivados; no inferir políticas de eliminación efectiva de una composición UML.

Estas cuestiones no impiden usar el documento para revisar el dominio, pero
requieren resolución antes de aprobar o implementar las reglas futuras
afectadas. El alcance del ciclo 1 ya está seleccionado e implementado; sus
evidencias y limitaciones se recogen en el directorio del ciclo.

## 11. Correspondencia con el prototipo del ciclo 1

| Concepto del modelo de producto | Tratamiento en la implementación de referencia |
|---|---|
| `Task`: identidad, título, descripción y estado | La API conserva un identificador, `title`, `description` y `status`; permite crear tareas ordinarias pendientes y completarlas. La reapertura queda fuera del ciclo. |
| `MatrixTask`: importancia y urgencia | La API almacena `important` y `urgent` como booleanos o valores sin indicar dentro de la tarea. No implementa una entidad `MatrixTask` separada. |
| `Matrix`: cuadrantes y pendientes sin clasificar | El cliente deriva las secciones de los valores recuperados; no hay una entidad `Matrix` persistida. |
| Usuario, cuenta y plan | El modelo de producto contempla titularidad y plan; el prototipo local no implementa cuentas, autenticación ni objetivos. |
| Tiempo, recordatorios y orden `REV-05` | `dateType`, `createdAt`, citas, plazos, recordatorios y el orden avanzado no se implementan en este ciclo. |

Esta correspondencia describe el **alcance y la representación** del
prototipo, no una equivalencia completa con el modelo de producto. La
persistencia se realiza mediante la API y MongoDB y requiere conexión. La
validación funcional aceptada por el promotor y sus límites se documentan en la
[verificación del ciclo](../../ciclos/ciclo-1/verificacion/resultados-consolidados.md).

## 12. Correspondencia con el ciclo 2

Las siguientes decisiones describen la dirección validada y su correspondencia
con el servicio implementado. Las pruebas de servicio no acreditan por sí solas
el cliente ni la verificación integral del incremento:

| Concepto | Dirección acordada para el incremento | Decisiones |
|---|---|---|
| `Task` ordinaria o cita | Colección común, con tipo explícito para los nuevos documentos; la entrega parte de una base vacía, sin migrar los datos anteriores. | [`C2-DIS-03`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-03--almacenamiento-común-de-tareas-y-citas), [`C2-DIS-04`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-04--inicialización-desde-una-base-vacía) |
| Cita `FIXED` | Se conservarán el instante de inicio y la zona original, interpretados con la zona configurada en el servicio al crearla. | [`C2-DIS-01`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-01--fecha-hora-y-zona-horaria-de-las-citas), [`C2-DIS-05`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-05--configuración-y-presentación-de-la-zona-horaria) |
| Objetivo `PlanItem` | Objetivos diferenciados y asociación directa opcional desde tareas y citas; nombre y prioridad se consultan con sus valores actuales. | [`C2-DIS-02`](../../ciclos/ciclo-2/diseno/decisiones.md#c2-dis-02--objetivos-y-asociaciones) |
| Conversión de tipos | Capacidad de producto futura; no se implementa en el ciclo 2. | `RF-016`, `REV-08` |

La colección y la inicialización son decisiones técnicas de la implementación
de referencia, no entidades conceptuales. La [representación física prevista](../../ciclos/ciclo-2/diseno/persistencia.md)
está validada; algunos detalles del esquema, del contrato de API y de la
configuración siguen pendientes.
