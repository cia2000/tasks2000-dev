# Revisión puntual: requisitos y modelo de dominio

> Actualización posterior: las decisiones sobre título, descripción, clasificación automática, MVP y ciclos se recogen en `ESP-REQ-001` v0.4 y en el [plan de ciclos](plan-ciclos.md). Las entradas de esta revisión conservan su contexto histórico. Posteriormente a REV-10 se reformularon `RF-026`–`RF-028` y `RNF-009`: la clasificación automática requiere confirmación y la asistencia de planificación con IA se mantiene como capacidad futura independiente.

> Decisión posterior sobre REV-11: `RF-032` y su criterio `AC-050` se aceptan como consulta de categorías y tareas vinculadas; se añade `AC-053` para la lista de categorías. La cardinalidad y las operaciones de gestión siguen pendientes.

> Decisiones posteriores sobre REV-01–REV-12: consultar [decisiones-revision.md](decisiones-revision.md), que prevalece sobre las alternativas y estados históricos de este documento. En particular, se retira `RF-023` y se acuerdan las reglas de orden y de gestión de categorías. Los detalles que aún requieren especificación se indican allí.

| Campo | Valor |
|---|---|
| Identificador | `REV-REQ-DOM-001` |
| Estado | **Borrador para decisión docente** |
| Versión | 0.2 |
| Alcance | Registrar discrepancias, decisiones y su aplicación a requisitos y dominio; sin seleccionar MVP ni planificar ciclos. |
| Fuentes | [Propuesta de requisitos `ESP-REQ-001` v0.2](requisitos.propuesta.md), [modelo de dominio `DOM-001` v0.2](../domain/entities/dominio.md) y [visión](../../docs/vision/vision.md). |
| Próxima revisión | Tras acordar cada decisión y actualizar las referencias afectadas. |

## Cómo leer y utilizar esta revisión

- Una **contradicción** significa que dos afirmaciones no pueden cumplirse simultáneamente bajo el mismo supuesto. Una **laguna** indica que falta definir un comportamiento; una **diferencia de alcance** indica que un artefacto contempla algo que otro no especifica. Una **decisión candidata** es una alternativa todavía no aprobada.
- El horario como pauta que se repite durante una vigencia y puede tener otro horario en festivos responde a la intención expresada por el docente. **Los detalles** sobre precedencia de excepciones, solapamientos, cambios de hora y datos de festivos siguen abiertos.
- Anna aporta premisas de la visión y necesidades inferidas; Marco es una persona ficticia compuesta. Las alternativas no son conclusiones demostradas por entrevistas.
- Las decisiones acordadas se han reflejado en `ESP-REQ-001` y `DOM-001` v0.2; las cuestiones parciales siguen abiertas. Los IDs `REV-...` identifican cuestiones, no requisitos.
- Al decidir, registrad la opción y la fecha, actualizad requisitos, criterios y modelo afectados, y marcad la cuestión resuelta solo tras comprobar la coherencia. Conservad los IDs existentes; cread otros solo si surge un elemento nuevo.

## Índice de revisión

| ID | Cuestión | Naturaleza | Referencias principales | Estado |
|---|---|---|---|---|
| [REV-01](#rev-01-horarios-recurrentes-y-festivos) | Horarios recurrentes y festivos | Diferencia de alcance | RF-021, AC-026; `Period`, `Schedule`, `ScheduleSlot`, `ScheduleException` | Aplicada; detalles pendientes |
| [REV-02](#rev-02-precedencia-y-franjas-nocturnas) | Precedencia y franjas nocturnas | Regla pendiente | RF-021, RF-022; §5 dominio | Parcial: precedencia festiva acordada |
| [REV-03](#rev-03-solapamientos-y-tareas-con-plazo) | Solapamientos y tareas con plazo | Alcance y datos insuficientes | RF-022, AC-027, AC-028; `Task`, `ScheduleSlot` | Aplicada; detalles pendientes |
| [REV-04](#rev-04-clasificación-inicial-de-la-matriz) | Clasificación inicial de la matriz | Contradicción condicionada | RF-001, RF-011, RF-012, AC-001, AC-014; `MatrixTask` | Aplicada; detalles pendientes |
| [REV-05](#rev-05-regla-de-orden-y-escala-de-prioridad) | Regla de orden y escala de prioridad | Decisión candidata | RF-007, RF-011–RF-013, AC-016, AC-017; `PlanItem.weight` | Dirección acordada; reglas pendientes |
| [REV-06](#rev-06-jerarquía-de-objetivos-y-actividades) | Jerarquía de objetivos y actividades | Diferencia de alcance | RF-007–RF-009, RF-023; `PlanItem` | Aplicada; detalle pendiente |
| [REV-07](#rev-07-asociación-y-eliminación-de-objetivos) | Asociación y eliminación de objetivos | Matiz de la visión y laguna | RF-001, RF-008, RF-009, AC-010, AC-011; RD-03 | Aplicada |
| [REV-08](#rev-08-tipos-temporales-y-conversión) | Tipos temporales y conversión | Laguna | RF-002, RF-010, RF-016, AC-020; `DateType` | Aplicada; detalles pendientes |
| [REV-09](#rev-09-ciclo-de-vida-de-recordatorios) | Ciclo de vida de recordatorios | Laguna | RF-004, RF-016, RF-019, RF-020; RD-06, RD-07 | Parcial: cambio de fecha acordado |
| [REV-10](#rev-10-operativas-asistidas-con-ia) | Operativas asistidas con IA | Diferencia de alcance | RF-026–RF-028, AC-032–AC-034; §6 dominio | Dirección acordada; reformulación pendiente |
| [REV-11](#rev-11-significado-de-taskgroup) | Significado de `TaskGroup` | Diferencia con el modelo original | Visión, figura 1; `TaskGroup` | Propósito acordado; reglas pendientes |
| [REV-12](#rev-12-datos-privados-y-eliminación) | Datos privados y eliminación | Laguna transversal | RF-003, RF-008, RF-025, RF-029, RNF-003, RNF-009 | Dirección acordada; política pendiente |

## REV-01. Horarios recurrentes y festivos

**Origen y necesidad.** Anna necesita reorganizar su tiempo y Marco se enfrenta en su escenario a cambios de horario: `N-005`, `N-010`, `PROB-005`, `NM-04`, `NM-07`, `PM-04` y `PM-07`. El docente ha descrito un horario semanal con vigencia, franjas de trabajo, descanso, tareas y estudio, y otro horario para festivos.

**Situación actual.** `RF-021` solo dice «registrar periodos de disponibilidad y descanso»; `AC-026` comprueba un periodo aislado. El dominio §5 propone vigencia `Period`, horario reutilizable `Schedule`, franja semanal `ScheduleSlot` y `ScheduleException`, pero esas operaciones y reglas aún no están expresadas en requisitos.

**Alternativas.**

1. **Describir directamente horarios recurrentes, vigencias y excepciones.** Cubre la pauta indicada por el docente; exige precisar creación, consulta y modificación de reglas y casos de calendario.
2. **Registrar únicamente intervalos aislados y repetirlos manualmente.** Mantiene la interpretación inicial de `RF-021`, pero no expresa ni mantiene la recurrencia deseada como tal; no refleja bien la intención docente.
3. **Registrar un patrón semanal sin vigencia ni excepciones.** Reduce reglas, pero no permite expresar fielmente el ejemplo del curso y los festivos.

**Consecuencias y decisión.** La alternativa 1 parece la más coherente con la intención expresada; queda por decidir el detalle de las operaciones y qué categorías tienen las franjas. No supone selección de MVP.

**Si se acepta la 1:** revisar `RF-021` y crear o separar requisitos para mantener vigencias, franjas y excepciones; sustituir o ampliar `AC-026` con repetición semanal, inicio y fin de vigencia y horario alternativo. Revisar `RF-015` y `RF-022` para consulta y comparación. Mantener trazabilidad a N-005, N-010, NM-04 y NM-07.

**Decisión acordada:** representar horarios mediante pautas semanales recurrentes, con fechas de vigencia y excepciones que apliquen un horario alternativo. La precedencia y el tratamiento de franjas nocturnas se deciden en REV-02. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-02. Precedencia y franjas nocturnas

**Situación actual.** Dominio §5 propone que la excepción sustituya las franjas que *comienzan* en la fecha excepcional y que una franja de 22:00–06:00 siga hasta el día siguiente. También propone que la vigencia limite las fechas de inicio. `RF-021`, `RF-022` y `AC-026`–`AC-028` no establecen estas reglas; el criterio de «final anterior al inicio» debe distinguir un error de una franja que termina al día siguiente.

**Alternativas.**

1. **Precedencia por fecha de inicio:** la franja que empieza antes continúa aunque el día siguiente sea festivo o termine la vigencia. La excepción sustituye las franjas que empiezan en su fecha.
2. **Precedencia desde medianoche:** el horario del nuevo día sustituye o recorta lo que provenga del día anterior. Puede alterar una franja de sueño ya comenzada y exige definir cómo se muestra el corte.
3. **Resolución explícita ante conflicto:** conservar ambas franjas como candidatas y pedir una decisión cuando se solapen. Evita elegir una regla general, pero añade intervención.

Son decisiones distintas la precedencia del festivo, el final de la vigencia y las vigencias simultáneas; no se deben dar por resueltas con una sola regla. Falta decidir zona horaria, horas inexistentes o repetidas al cambiar la hora, origen de festivos y qué hacer con vigencias o franjas superpuestas.

**Si se acepta la 1:** precisar los requisitos y revisar dominio §5 para cada caso; sustituir la regla simplificada de `AC-026`. Añadir criterios con sueño lunes 22:00–martes 06:00, martes festivo, inicio en el último día de vigencia, franjas contiguas y conflicto entre vigencias. No inventar horarios festivos ni asumir un calendario externo.

**Decisión parcial acordada:** el horario festivo prevalece desde las 00:00 de su fecha sobre una franja iniciada el día anterior. El ejemplo de sueño de lunes 22:00 a martes 06:00 no conserva automáticamente su tramo del martes cuando este es festivo. Queda por concretar cómo representar el recorte o sustitución y qué ocurre en las horas no cubiertas por el horario festivo. **Pendiente:** final de vigencia, vigencias superpuestas, cambios de hora y origen de festivos; no se deducen de esta decisión. **Responsable:** docente/cliente. **Fecha:** 2026-11-27.

## REV-03. Solapamientos y tareas con plazo

**Situación actual.** `RF-022` pide avisar de solapamientos con «compromisos con fecha y hora» y `AC-028` reconoce que sin duración o fin no se puede evaluar. `Task.deadline` es un límite, no una reserva de ejecución; solo una cita con inicio y duración tiene intervalo completo en el modelo. Un horario recurrente debe materializarse en una fecha antes de comparar.

**Alternativas.**

1. **Comparar solo intervalos completos conocidos:** citas con inicio y duración y franjas del horario. Informar cuando no se pueda evaluar; un plazo aislado no es un conflicto horario.
2. **Añadir bloques planificados para tareas ordinarias:** registrar inicio y duración de ejecución para poder compararlos. Amplía el dominio y requiere definir creación, cambios y cancelaciones.
3. **Tratar el plazo como instante puntual:** podría advertir sobre una coincidencia con un instante, pero no demostraría que el trabajo necesario para completar la tarea se solapa.

**Impacto.** La alternativa 1 es la menor interpretación coherente con los datos actuales; la 2 cubre otra necesidad posible, pero no debe suponerse por la matriz o la IA. Precisar si se avisa en creación, modificación de una cita, cambio de horario o todos ellos; decidir qué categorías de franja constituyen conflicto y si se permite confirmar.

**Si se acepta la 1:** delimitar `RF-022`; revisar `AC-027` y `AC-028`, añadir comparación con franja recurrente, borde contiguo, duración desconocida y tarea solo con plazo. Mantener `RD-08`. Si se elige la 2, definir requisitos y entidad para bloques antes de atribuirles comportamiento.

**Decisión acordada:** comparar únicamente intervalos completos conocidos, como citas con inicio y duración conocidos, con las franjas aplicables del horario. Un plazo aislado no representa un intervalo de ejecución; si faltan datos para evaluar un solapamiento, debe indicarse. No se añade por esta decisión una asignación temporal de tareas ordinarias. **Pendiente:** momentos de comprobación y categorías de franja que generan aviso. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-04. Clasificación inicial de la matriz

**Situación actual.** `RF-001` permite crear una tarea con descripción sin fecha ni objetivo; **no dice** que la importancia y urgencia se puedan omitir. `RF-012` pretende mostrar pendientes ordinarias en cuadrantes. Dominio §4 admite una tarea sin `MatrixTask`; esa representación entra en conflicto con que *toda* tarea pendiente deba figurar en un cuadrante si efectivamente se permite guardar sin clasificación. `AC-001` no aclara ese supuesto.

**Alternativas.**

1. **Clasificación obligatoria al crear:** no se confirma la tarea hasta elegir importancia y urgencia. Mantiene la matriz completa, pero aumenta los datos iniciales.
2. **Valores iniciales explícitos:** registrar con valores conocidos y mostrarlos para su revisión. Reduce pasos, pero puede inducir una clasificación no deseada; faltan valores y consentimiento.
3. **Estado sin clasificar:** permitir guardar sin ambos valores y mostrar la tarea en una lista o sección identificada hasta clasificarla. Conserva la captura mínima, pero requiere precisar la consulta fuera de los cuatro cuadrantes.

**Impacto.** La necesidad de captura de bajo esfuerzo (`N-002`, `NM-01`, `NM-06`) debe compararse con el propósito de la matriz. No se debe asignar silenciosamente un cuadrante ni afirmar que RF-001 ya permite omitir clasificación.

**Al decidir:** revisar `RF-001`, `RF-005`, `RF-011`, `RF-012`, `AC-001`, `AC-013`–`AC-015` y la multiplicidad de `MatrixTask` en dominio §4. Añadir criterios para creación, visibilidad y clasificación posterior. Revisar también qué ocurre al completar y reabrir.

**Decisión acordada:** permitir guardar una tarea sin decidir su importancia y urgencia y mostrarla como pendiente sin clasificar hasta que la persona indique ambos valores. No se asignará silenciosamente un cuadrante. **Pendiente:** ubicación concreta de esa consulta y comportamiento al completar o reabrir. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-05. Regla de orden y escala de prioridad

**Situación actual.** La visión prevé una matriz y la influencia de la prioridad del objetivo, el plazo y otros parámetros; no define una fórmula completa. `RF-013` y `AC-016` proponen que la prioridad del objetivo prevalezca sobre el plazo en un mismo cuadrante; dominio §4 deriva ese orden. La visión muestra `weight: int`, mientras el dominio propone `HIGH`, `MEDIUM`, `LOW`.

**Alternativas.**

1. **Mantener la regla candidata actual:** cuadrante → prioridad del objetivo → plazo → creación; es determinista, pero una tarea con plazo lejano y objetivo alto precedería a otra con plazo inmediato y objetivo medio.
2. **Dar preferencia al plazo dentro del cuadrante:** reduce ese efecto, pero cambia la regla y requiere decidir el lugar de tareas sin plazo.
3. **Definir una función o reglas más completas:** considerar duración, plazo, peso del objetivo y otras restricciones. Puede representar mejor la intención, pero necesita semántica, casos de empate y ejemplos verificables; no debe inventarse como regla validada.

**Decisiones relacionadas:** escala entera o categorías; prioridad del objetivo raíz o de actividades; tratamiento de tarea sin objetivo, sin plazo y con tiempos de creación iguales. La clasificación de importancia/urgencia y el orden *dentro* del cuadrante son decisiones relacionadas pero no idénticas.

**Al decidir:** revisar `RF-007`, `RF-010`–`RF-013`, `AC-012`–`AC-017`, dominio §§3.2 y 4, `Priority`, `weight` y `RD-10`. Añadir ejemplos con plazos y pesos en conflicto, ausencias y empates.

**Dirección acordada:** definir reglas completas de orden que consideren plazo, duración y prioridad del objetivo, con ejemplos y tratamiento de datos ausentes y empates. La elección no fija todavía una fórmula, escala, precedencia ni tratamiento concreto; la regla actual de `RF-013` no se considera aprobada. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** dirección reflejada en las versiones 0.2; definición de la regla pendiente.

## REV-06. Jerarquía de objetivos y actividades

**Situación actual.** La visión describe `Plan → PlanItem` con varios niveles: objetivos en la raíz y actividades en niveles inferiores. El dominio incorpora esa jerarquía y permite asociar tareas solo a nodos hoja. `RF-007`–`RF-009` hablan de objetivos y de asociación a un objetivo, sin especificar gestión de actividades; `RF-023` no define cuántos siguientes pasos puede haber.

**Alternativas.**

1. **Gestionar la jerarquía:** permitir crear y mantener actividades bajo objetivos y vincular tareas a nodos hoja; requiere reglas para profundidad, movimiento y cambios de hoja a rama.
2. **Usar solo objetivos de un nivel:** facilita la asociación directa, pero simplifica expresamente la jerarquía planteada en la visión.
3. **Conservar la jerarquía como concepto futuro sin operaciones definidas:** mantiene el modelo de referencia, pero no constituye un comportamiento especificado ni debe darse por implementado.

**Al decidir:** revisar `RF-007`–`RF-009`, `RF-023`, `AC-009`–`AC-011`, `AC-029` y dominio §3.2/RD-02. Definir si la consulta muestra el objetivo raíz derivado y cómo se limita o no el número de siguientes pasos.

**Decisión acordada:** trabajar con un único nivel de objetivos y asociarles tareas directamente, sin gestionar actividades intermedias en esta propuesta. Es una simplificación expresa de la jerarquía multinivel de la visión; la obligatoriedad de la asociación y el efecto de eliminar un objetivo se deciden en REV-07. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-07. Asociación y eliminación de objetivos

**Situación actual.** La visión relaciona tareas y nodos del plan mediante composición; la propuesta admite tareas sin objetivo (`RF-001`) y el dominio sustituye esa composición por asociación opcional. `RF-008` y `AC-010` proponen conservar y desvincular tareas al eliminar un objetivo, pero no indican qué sucede con actividades descendientes ni sus tareas.

**Alternativas.**

1. **Asociación opcional y conservar tareas:** al eliminar una rama se informa de las actividades y tareas afectadas y se desvinculan las tareas. Preserva pendientes, pero modifica la composición original.
2. **Asociación obligatoria y eliminación conjunta:** se aproxima a una dependencia fuerte, pero contradice `RF-001` y aumenta el riesgo de perder tareas; exigiría confirmación explícita y una decisión de conservación.
3. **Impedir eliminar mientras existan descendientes o tareas:** evita una pérdida automática, a costa de exigir una gestión previa.

La obligatoriedad de asociación y el efecto de eliminación pueden decidirse por separado; estas combinaciones ilustran consecuencias, no agotan todas las opciones.

**Al decidir:** revisar `RF-001`, `RF-008`, `RF-009`, `AC-001`, `AC-010`, `AC-011`, dominio §2, §3.2, `RD-02` y `RD-03`. Probar objetivo sin tareas, con tareas directas, con actividades y tareas descendientes, cancelación y confirmación; comprobar consistencia con la ordenación sin objetivo.

**Decisión acordada:** asociar una tarea a un objetivo será opcional. Al eliminar un objetivo se informará y solicitará confirmación; sus tareas se conservarán desvinculadas. No se gestionarán actividades intermedias conforme a REV-06. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-08. Tipos temporales y conversión

**Situación actual.** El dominio distingue `FIXED`, `DEADLINE` y `ANYTIME`, con campos mutuamente excluyentes. `RF-016` permite cambiar o quitar fecha o plazo y `AC-020` dice que para quitar fecha de una cita hay que cambiar antes su tipo; no se define expresamente la operación de conversión ni qué ocurre con los datos anteriores.

**Alternativas.**

1. **Permitir conversión explícita:** elegir el nuevo tipo, solicitar los datos necesarios y advertir antes de descartar los que no aplican.
2. **Prohibir conversiones:** eliminar un elemento y crear otro, con consecuencias para continuidad, notas y avisos que habría que definir.
3. **Ampliar el modelo para coexistencia de tipos:** permitir, por ejemplo, una cita asociada además a un plazo. Cambia los invariantes actuales y necesita una justificación de negocio.

**Al decidir:** revisar `RF-002`, `RF-003`, `RF-010`, `RF-016`, `AC-003`, `AC-012`, `AC-020`, `Task`, `DateType` y `RD-04`. Probar transiciones entre los tres tipos, cancelación, preservación de datos y valores inválidos; coordinar con REV-09.

**Decisión acordada:** permitir la conversión explícita entre tarea sin fecha, tarea con plazo y cita; solicitar los datos necesarios y avisar antes de descartar información incompatible. Los efectos sobre recordatorios se deciden en REV-09. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-09. Ciclo de vida de recordatorios

**Situación actual.** `RF-019` permite configurar, modificar y desactivar avisos para compromisos fechados; dominio `RD-07` señala que hay que revisar su validez al cambiar o quitar la fecha, pero no define qué ocurre. `RD-06` deja pendiente la actuación al completar. `enabled` no garantiza la recepción y `RF-020` contempla fallos de activación.

**Alternativas.**

1. **Suspender ante cambio incompatible:** mantener la configuración pero desactivar el aviso e informar; la persona decide cómo reconfigurarlo.
2. **Recalcular automáticamente con desplazamiento relativo:** útil si se expresa como «antes del plazo», pero el modelo actual solo guarda un instante absoluto y necesita ampliarse.
3. **Exigir decisión al modificar:** mostrar los avisos afectados y pedir conservar, cambiar o desactivar antes de confirmar; hay que definir cancelación y fallos de permisos.

**Al decidir:** revisar `RF-004`, `RF-016`, `RF-019`, `RF-020`, `AC-006`, `AC-020`, `AC-023`–`AC-025`, `Reminder`, `RD-06` y `RD-07`. Añadir casos para quitar fecha, moverla antes del aviso, completar, reabrir, permiso denegado y fallo de entrega. No confundir solicitar entrega con recepción efectiva.

**Decisión parcial acordada:** cuando un cambio de fecha deje inválido un recordatorio, mostrar los avisos afectados y pedir a la persona que decida si cambiarlos o desactivarlos antes de confirmar. **Pendiente:** comportamiento de los avisos válidos y al completar, reabrir o eliminar, así como fallos de permisos y entrega. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-10. Operativas asistidas con IA

**Situación actual.** La visión plantea explorar IA y Anna declara dificultades para formular instrucciones. `RF-026`–`RF-028` suponen asistencia de planificación y propuestas de cambios; el modelo retiró `PlanningProposal` y `ProposedChange` porque aún no se ha definido una planificación temporal ni una operación concreta que la IA deba asistir.

**Alternativas.**

1. **Definir asistencia en una operación concreta:** por ejemplo, ayudar a expresar una tarea o sugerir valores de clasificación; cada operativa debe definirse y justificarse antes de modelarla.
2. **Definir generación de una planificación temporal:** especificar primero qué se planifica, qué datos usa, cuál es la intervención humana y si se crean intervalos. La ubicación en un cuadrante no implica por sí sola esa planificación.
3. **Mantener solo la intención de explorar IA como cuestión abierta:** retirar o marcar como pendientes de reformulación los comportamientos específicos hasta definirlos.

La información previa al envío, minimización y confirmación de cambios son salvaguardas propuestas; no justifican por sí mismas una operativa de planificación ni exigen conservar conversaciones.

**Al decidir:** revisar `RF-026`–`RF-028`, `RNF-009`, `AC-032`–`AC-034`, `AC-044` y dominio §6/RD-09. Según la alternativa, precisar, sustituir o retirar requisitos conservando los IDs y el motivo; solo después decidir si se necesitan entidades.

**Decisión acordada:** mantener abierta la intención de explorar IA y dejar pendientes de reformulación los requisitos específicos hasta que se defina la operativa. No se da por decidida una planificación temporal ni se añaden entidades de IA por esta decisión. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** requisitos y criterios marcados pendientes de reformulación en la versión 0.2.

## REV-11. Significado de `TaskGroup`

**Situación actual.** La figura 1 de la visión incluye `TaskGroup` y muestra `groups 1..*` en el extremo del grupo. El dominio propone una clasificación opcional `0..*` y la mantiene sin requisito funcional propio. No se ha definido si representa etiquetas, agrupaciones de trabajo u otro concepto.

**Alternativas.**

1. **Definir grupos funcionales:** acordar propósito, cardinalidad y operaciones; redactar requisitos solo si el concepto responde a una necesidad o premisa confirmada.
2. **Conservarlo como elemento no resuelto de la visión:** no atribuirle comportamientos hasta aclarar su semántica.
3. **Retirarlo de la propuesta actual:** registrar que se aparta del modelo de partida y conservar la decisión y su motivo para futuras revisiones.

**Al decidir:** revisar dominio §§2, 3.4 y 9; si se especifican operaciones, añadir necesidades o decisión de origen, requisitos y criterios sin confundir grupo con objetivo, horario o colaboración.

**Decisión acordada:** `TaskGroup` representará categorías para agrupar tareas por temas o ámbitos, independientemente de sus objetivos y de la matriz. **Pendiente:** si la pertenencia es obligatoria, si una tarea puede tener varias categorías y qué operaciones se requieren; no se dan por aprobadas las multiplicidades candidatas del dominio. **Responsable:** docente/cliente. **Fecha:** 2026-11-27. **Aplicación:** reflejada en las versiones 0.2; detalles sin decidir permanecen abiertos.

## REV-12. Datos privados y eliminación

**Situación actual.** `RF-029` permite eliminar datos de la cuenta y `RNF-003` restringe el acceso; el dominio incluye referencias entre tareas, objetivos, notas y avisos, y posiblemente datos para IA. Ni una composición UML ni `AC-035` determinan plazos, tratamiento de copias, integridad de referencias o eliminación efectiva.

**Alternativas para elaborar la política.**

1. **Definir eliminación efectiva por categorías y plazos:** incluye datos activos, derivados y copias; requiere concretar excepciones y verificación.
2. **Definir retirada de acceso seguida de eliminación diferida:** exige informar con claridad de qué permanece, por qué y hasta cuándo; no equivale a borrado inmediato.
3. **Mantener pendiente hasta analizar normativa y tratamiento:** no afirmar que la eliminación o privacidad están resueltas mientras no exista una política acordada.

**Al decidir:** revisar `RF-003`, `RF-008`, `RF-025`, `RF-029`, `RNF-003`, `RNF-004`, `RNF-009`, `AC-005`, `AC-010`, `AC-031`, `AC-035`, `AC-038`, `AC-039`, `AC-044` y dominio §§3, 5, 6 y 10. Definir qué ocurre con recordatorios, referencias y datos enviados a terceros; evitar imponer una solución técnica antes del análisis.

**Decisión acordada:** dejar pendiente la política de eliminación y su verificación hasta analizar las condiciones aplicables. No se considera resuelto el borrado efectivo, los plazos ni el tratamiento de copias o terceros; `RF-029` y `AC-035` requieren revisión posterior. **Responsable:** docente/cliente. **Fecha:** 2026-11-27.

## Registro de decisiones

| Cuestión | Decisión | Fecha | Efectos y enlaces actualizados | Estado |
|---|---|---|---|---|
| REV-01 | Pautas semanales recurrentes con vigencia y excepciones mediante horarios alternativos. | 2026-11-27 | Reflejado en RF-021, RF-030, AC-026, AC-048 y dominio §5. | Aplicada; detalles pendientes |
| REV-02 | El horario festivo prevalece desde medianoche sobre franjas iniciadas el día anterior. | 2026-11-27 | Reflejado en RF-031, AC-049 y dominio §5; pendientes recorte, huecos y demás reglas. | Aplicación parcial |
| REV-03 | Comparar solo intervalos completos conocidos; informar si faltan datos. | 2026-11-27 | Reflejado en RF-022 y dominio §5; momentos y categorías por decidir. | Aplicada; detalles pendientes |
| REV-04 | Guardar tareas sin clasificar y mostrarlas como pendientes hasta indicar importancia y urgencia. | 2026-11-27 | Reflejado en RF-001, RF-012, AC-001, AC-014 y dominio §4. | Aplicada; detalles pendientes |
| REV-05 | Definir reglas completas que consideren plazo, duración y prioridad del objetivo. | 2026-11-27 | RF-013 actualizado; AC-016 y AC-017 pendientes de reformulación. Fórmula, escala y empates abiertos. | Aplicación parcial |
| REV-06 | Un único nivel de objetivos; tareas asociadas directamente, sin actividades intermedias. | 2026-11-27 | Reflejado en RF-007, RF-009, AC-045, AC-046 y dominio §3; alcance de RF-023 pendiente. | Aplicada; detalle pendiente |
| REV-07 | Asociación opcional; al eliminar un objetivo confirmado se conservan y desvinculan sus tareas. | 2026-11-27 | Reflejado en RF-001, RF-008, RF-009, AC-010 y RD-03. | Aplicada |
| REV-08 | Conversión explícita entre tipos, solicitando datos y avisando antes de descartar información incompatible. | 2026-11-27 | Reflejado en RF-016, AC-020 y dominio §3.3; detalles de cada transición pendientes. | Aplicada; detalles pendientes |
| REV-09 | Ante un aviso invalidado por un cambio de fecha, pedir que se cambie o desactive antes de confirmar. | 2026-11-27 | Reflejado en RF-019, AC-047 y RD-07; pendientes otros eventos. | Aplicación parcial |
| REV-10 | Mantener abierta la exploración de IA; dejar los requisitos específicos pendientes de reformulación. | 2026-11-27 | RF-026–RF-028, RNF-009 y criterios marcados pendientes; dominio sin entidades de IA. | Aplicada; operativa pendiente |
| REV-11 | `TaskGroup` representará categorías temáticas, independientes de objetivos y matriz. | 2026-11-27 | Propósito reflejado en dominio §3.4; RF-032 y AC-050 son candidatos, no operaciones aprobadas. Cardinalidad pendiente. | Aplicación parcial |
| REV-12 | Mantener pendiente la política de eliminación y su verificación hasta analizar las condiciones aplicables. | 2026-11-27 | RF-029 y AC-035 limitados a consulta; eliminación, derivados y copias pendientes. | Política pendiente |

### Procedimiento tras cada decisión

1. Registrar la decisión concreta y su alcance en la fila correspondiente; si se resuelven partes por separado, añadir filas sin reutilizar IDs.
2. Actualizar la redacción y los criterios pertinentes de `ESP-REQ-001`, manteniendo IDs o registrando sustituciones y motivos.
3. Ajustar diagramas, atributos, multiplicidades y reglas de `DOM-001`; no modificar el modelo original de la visión sin una decisión específica.
4. Revisar necesidades de origen, referencias cruzadas y casos alternativos; anotar aquello que aún no pueda decidirse.
5. Indicar nueva versión y estado real de los artefactos afectados. No marcar como validado o verificado algo que solo se ha redactado.
