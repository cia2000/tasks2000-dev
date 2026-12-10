# Tasks2000: propuesta de especificación de requisitos

| Campo | Valor |
|---|---|
| Identificador | `ESP-REQ-001` |
| Estado | Requisitos válidos como base del producto; detalles y criterios señalados pendientes de concreción. Ninguno se declara implementado o probado. |
| Versión | 0.3 |
| Ciclo | Selección y asignación en [plan de ciclos](plan-ciclos.md) y [backlog](backlog-requisitos.md). |
| Responsable | Equipo docente; validación y decisiones pendientes con el cliente. |
| Próxima revisión | Al revisar las reglas, los criterios y las dudas de la especificación. |
| Plantilla | [Especificación inicial](requisitos.md). |

### Cambios visibles en la versión 0.2

**Actualizados:** `RF-001`, `RF-007`, `RF-009`, `RF-012`, `RF-013`, `RF-016`, `RF-019`, `RF-021`, `RF-022` y `RF-029`, junto con sus criterios. **Añadidos:** `RF-030`–`RF-032` y sus criterios. **Pendientes de reformulación:** `RF-026`–`RF-028`, `RNF-009` y sus criterios históricos. Se mantienen los identificadores para trazabilidad; la [revisión de decisiones](revision-requisitos-dominio.md) identifica lo acordado y lo que sigue abierto.

### Cambios en la versión 0.3

Se distingue título obligatorio y descripción opcional; se separan clasificación manual (`RF-011`) y automática (`RF-033`); se añade persistencia del prototipo (`RNF-010`) y se planifican MVP y ciclos. La automatización forma parte del MVP, pero sus entradas, mecanismo y criterios concretos siguen pendientes.

## 1. Propósito, fuentes y alcance

Tasks2000 pretende ayudar a registrar, consultar y priorizar tareas y compromisos en relación con objetivos. Esta especificación cubre las necesidades documentadas de Anna y Marco, junto con las premisas de la visión. El [plan de ciclos](plan-ciclos.md) selecciona el MVP y distingue la entrega obligatoria de los incrementos voluntarios. La prioridad de producto no implica inclusión en la entrega obligatoria.

### Fuentes

- [Visión](../docs/vision/vision.md): objetivos de Anna, empatía, contexto, premisa mobile-first, matriz de Eisenhower y lista de citas. La visión presenta estas premisas como validadas para el proyecto; no se consideran por ello pruebas independientes de eficacia.
- Anna: [necesidades `N-...`](../research/users/Anna/hallazgos.md), [tareas](../research/users/Anna/README.md) y [problemas `PROB-...`](../research/users/Anna/definicion-problema.md).
- Marco: [necesidades `NM-...`](../research/users/Marco/hallazgos.md), [tareas](../research/users/Marco/README.md) y [problemas `PM-...`](../research/users/Marco/definicion-problema.md). Marco es una persona compuesta y sus necesidades son inferencias; no son todas relatos de una sola persona.
- [Comparativa de necesidades](../research/users/comparativa-Anna-Marco/comparativa-necesidades.md) y [de tareas y problemas](../research/users/comparativa-Anna-Marco/comparativa-tareas-problemas.md). La ausencia de un dato para una persona no demuestra que no tenga esa necesidad.
- [Decisiones de revisión de requisitos y dominio](revision-requisitos-dominio.md): REV-01–REV-12; los detalles no resueltos permanecen abiertos.

Los identificadores de origen no se fusionan: `N` y `PROB` corresponden a Anna; `NM` y `PM`, a Marco. Los criterios son propuestas comprobables, no resultados de pruebas. Las reglas, límites y umbrales concretos que siguen son **decisiones de esta propuesta**, sujetas a aprobación, no datos observados.

### Términos y decisiones provisionales

1. Una **tarea** tiene título no vacío, descripción opcional, estado pendiente o completada y, opcionalmente, objetivo, duración estimada y datos temporales. Una **cita** tiene título no vacío, descripción opcional y fecha y hora de inicio fija; aquí se gestiona como un tipo de tarea para simplificar el lenguaje, sin imponer el modelo interno.
2. Una tarea ordinaria puede tener **plazo** o no tener fecha; un plazo expresa el último momento deseado para completarla, no una cita. Para citas, el inicio fijo es obligatorio. Una tarea sin fecha no se considera vencida.
3. Para preservar el registro de asuntos todavía no clasificados, la asociación a un objetivo es **opcional en esta propuesta**. Esto matiza la formulación inicial de la visión y debe aprobarse. Un objetivo tiene nombre y prioridad; se propone que una tarea tenga como máximo un objetivo directo.
4. Una tarea puede guardarse **sin clasificar** y debe permanecer visible entre los pendientes hasta que se indiquen importancia y urgencia. Se ha acordado definir reglas completas de orden que consideren plazo, duración y prioridad del objetivo; la fórmula, escala, datos ausentes y empates siguen pendientes. La regla anterior de prioridad primero no se considera aprobada.
5. Las citas se muestran en una lista aparte ordenada por inicio; no se clasifican por urgencia en la matriz. La regla se propone por la distinción de la visión entre citas y tareas.
6. La eliminación de un objetivo se propone con **desvinculación sin borrar las tareas**, tras confirmación. Los avisos se proponen configurables y desactivables; no se garantiza su entrega si el canal o los permisos no están disponibles.
7. Se trabaja con **un único nivel de objetivos**, sin actividades intermedias; la asociación de tareas es directa y opcional. `TaskGroup` representa categorías temáticas independientes de objetivos y matriz; su cardinalidad y operaciones aún no están acordadas.
8. Un horario es una pauta semanal recurrente durante una vigencia, con excepciones que permiten usar un horario alternativo. El horario festivo prevalece desde las 00:00 de su fecha; el tratamiento de huecos y otras fronteras permanece pendiente. Solo se evalúan solapamientos de intervalos completos conocidos.
9. La asignación automática de importancia y urgencia forma parte del MVP (`RF-033`); quedan pendientes sus datos de entrada y mecanismo, que podrá utilizar reglas o IA. Los requisitos históricos de asistencia con IA siguen pendientes de reformulación y no presuponen planificación temporal.

## 2. Requisitos funcionales

Los requisitos se consideran válidos como base del producto; las etiquetas históricas «Borrador» indican que su redacción detallada o criterios pueden necesitar concreción, no que deban volverse a justificar desde cero. Las excepciones expresamente suspendidas o candidatas mantienen ese carácter. La prioridad expresa importancia de producto, no el ciclo de entrega.

| ID | Requisito propuesto | Necesidades y problemas de origen | Prioridad y justificación | Estado |
|---|---|---|---|---|
| <a id="rf-001"></a>RF-001 | El sistema debe permitir registrar una tarea ordinaria con título no vacío y descripción opcional, sin exigir fecha, objetivo, importancia ni urgencia. | N-002, N-010; PROB-002; NM-01, NM-06; PM-01; REV-04 | Alta: capturar con datos mínimos. | Válido |
| <a id="rf-002"></a>RF-002 | El sistema debe permitir registrar una cita con título no vacío, descripción opcional y fecha y hora de inicio. | N-002, N-008; PROB-002, PROB-008; NM-01; PM-01; visión §75 | Alta: conservar compromisos de hora fija. | Válido |
| <a id="rf-003"></a>RF-003 | El sistema debe permitir modificar los datos de una tarea o cita y eliminarla tras confirmación. | N-007; PROB-007; NM-04; PM-04 | Alta: mantener compromisos al día. | Borrador |
| <a id="rf-004"></a>RF-004 | El sistema debe permitir marcar una tarea o cita como completada y devolverla al estado pendiente. | N-007; PROB-007; NM-02; PM-05 | Alta: reflejar y corregir el estado. | Borrador |
| <a id="rf-005"></a>RF-005 | El sistema debe permitir consultar las tareas y citas pendientes con su título, descripción cuando exista, tipo, fecha y estado disponibles. | N-001, N-006; PROB-001; NM-01, NM-02; PM-02 | Alta: recuperar lo pendiente. | Válido |
| <a id="rf-006"></a>RF-006 | El sistema debe permitir consultar por separado las tareas y citas completadas. | N-006; PROB-006 | Media: recuperar resultados anteriores. | Borrador |
| <a id="rf-007"></a>RF-007 | El sistema debe permitir crear, consultar y modificar objetivos de un único nivel con nombre y prioridad. | N-003, N-012; PROB-003; REV-06 | Alta: mantener los objetivos de Anna. | Borrador |
| <a id="rf-008"></a>RF-008 | El sistema debe permitir eliminar un objetivo tras informar sobre las tareas asociadas y solicitar confirmación. | N-012; PROB-003 | Media: gestionar cambios sin pérdida inadvertida. | Borrador |
| <a id="rf-009"></a>RF-009 | El sistema debe permitir asociar directamente una tarea o cita a un objetivo existente y desvincularla sin eliminar ninguno; la asociación es opcional. | N-003, N-012; PROB-003, PROB-004; REV-06, REV-07 | Alta: relacionar compromisos y objetivos. | Borrador |
| <a id="rf-010"></a>RF-010 | El sistema debe permitir establecer o eliminar el plazo y la duración estimada de una tarea ordinaria. | N-004, N-008; PROB-004, PROB-008; NM-03, NM-07; PM-03, PM-07; visión §§3, 92 | Alta: disponer de datos de planificación. | Borrador |
| <a id="rf-011"></a>RF-011 | El sistema debe permitir a la persona indicar y cambiar manualmente la importancia y la urgencia de una tarea ordinaria. | N-004; PROB-004; NM-03; PM-03; visión §75 | Alta: aplicar la premisa de la matriz sin automatización. | Válido |
| <a id="rf-012"></a>RF-012 | El sistema debe presentar las tareas ordinarias pendientes clasificadas en los cuatro cuadrantes según la importancia y la urgencia indicadas, y permitir consultar por separado las pendientes sin clasificar. | N-004; PROB-004; NM-01; PM-02; visión §75; REV-04 | Alta: clasificar sin ocultar pendientes. | Borrador |
| <a id="rf-013"></a>RF-013 | El sistema debe ordenar las tareas pendientes dentro de cada cuadrante mediante reglas que consideren plazo, duración y prioridad del objetivo. La fórmula, datos ausentes, escala y desempates requieren definición. | N-003, N-004; PROB-004; NM-03; PM-03; visión §§36, 92; REV-05 | Alta: apoyar la decisión sobre qué hacer primero. | Borrador; regla pendiente |
| <a id="rf-014"></a>RF-014 | El sistema debe presentar las citas pendientes por separado de la matriz, ordenadas por fecha y hora de inicio. | N-008; PROB-008; NM-03; PM-03; visión §75 | Alta: distinguir compromisos fijos. | Borrador |
| <a id="rf-015"></a>RF-015 | El sistema debe permitir consultar los compromisos con fecha en una vista cronológica para un periodo elegido. | N-005, N-008; PROB-005, PROB-008; NM-04; PM-04 | Media: comprender la distribución temporal. | Borrador |
| <a id="rf-016"></a>RF-016 | El sistema debe permitir cambiar o quitar la fecha o el plazo de un compromiso y convertir explícitamente entre tarea sin fecha, tarea con plazo y cita, solicitando los datos necesarios y avisando antes de descartar información incompatible. | N-005, N-007; PROB-005, PROB-007; NM-04; PM-04; REV-08 | Alta: reorganizar pendientes. | Borrador |
| <a id="rf-017"></a>RF-017 | El sistema debe permitir consultar las tareas pendientes sin fecha para facilitar su revisión y retomada. | N-001; PROB-001; NM-02, NM-04, NM-05; PM-05, PM-06 | Media: evitar que lo desplazado quede fuera de revisión. | Borrador |
| <a id="rf-018"></a>RF-018 | El sistema debe permitir registrar y modificar una nota de seguimiento de una tarea pendiente. | NM-02, NM-04; PM-05 | Media: conservar contexto para retomarla. | Borrador |
| <a id="rf-019"></a>RF-019 | El sistema debe permitir configurar, modificar y desactivar recordatorios para compromisos con fecha u hora; si un cambio de fecha invalida un aviso, debe mostrarlo y pedir que se cambie o desactive antes de confirmar. | N-001, N-008; PROB-001, PROB-008; NM-02; PM-02; REV-09 | Alta: apoyar el recuerdo oportuno. | Borrador |
| <a id="rf-020"></a>RF-020 | El sistema debe informar cuando no sea posible activar un recordatorio por falta de autorización o disponibilidad del canal. | N-001, N-008; PROB-008; NM-02; PM-02 | Alta: evitar una falsa expectativa de aviso. | Borrador |
| <a id="rf-021"></a>RF-021 | El sistema debe permitir definir y consultar horarios semanales recurrentes de franjas, con fechas de vigencia y excepciones para aplicar horarios alternativos. | N-005, N-010; PROB-005; NM-04, NM-07; PM-04, PM-07; visión §94; REV-01, REV-02 | Media: representar restricciones y margen personal. | Borrador |
| <a id="rf-022"></a>RF-022 | El sistema debe advertir antes de confirmar de los solapamientos evaluables entre franjas aplicables y compromisos con intervalo completo conocido, permitiendo confirmar igualmente; si faltan datos para evaluar el intervalo, debe indicarlo. | N-005; PROB-005; NM-04, NM-07; PM-04, PM-07; REV-03 | Media: hacer visible un conflicto sin decidir por la persona. | Borrador; eventos y categorías pendientes |
| <a id="rf-023"></a>RF-023 | El sistema debe permitir identificar un siguiente paso de un objetivo y consultarlo entre los pendientes. | N-003; PROB-003; NM-05; PM-06 | Media: ayudar a avanzar en objetivos sin plazo inmediato. | Borrador |
| <a id="rf-024"></a>RF-024 | El sistema debe permitir registrar una dependencia externa o acuerdo pendiente como nota de una tarea y señalar si está pendiente o aclarado. | NM-08; PM-08; NM-04; PM-04 | Baja: explorar coordinación sin exigir agenda compartida. | Borrador |
| <a id="rf-025"></a>RF-025 | El sistema debe permitir a la persona acceder a sus propios datos mediante identificación y cerrar la sesión. | N-009, N-013; PROB-009, PROB-001 | Alta: limitar acceso y recuperar datos. | Borrador |
| <a id="rf-026"></a>RF-026 | Anteriormente: explicar los datos que se enviarían a un servicio externo antes de solicitar asistencia de planificación basada en IA. **Redacción suspendida**, dependiente de la operativa que se defina. | N-009, N-011; PROB-009, PROB-010; visión §11; REV-10 | Media: transparencia antes de compartir datos. | Pendiente de reformulación |
| <a id="rf-027"></a>RF-027 | Anteriormente: solicitar asistencia de planificación con IA y revisar una propuesta. **Redacción suspendida**; no se asume una planificación temporal. | N-011; PROB-010; visión §11; REV-10 | Baja: exploración de IA. | Pendiente de reformulación |
| <a id="rf-028"></a>RF-028 | Anteriormente: confirmar los cambios propuestos por IA antes de aplicarlos. **Redacción suspendida** hasta conocer qué operativa y cambios existirían. | N-011, N-009; PROB-010, PROB-009; visión §11; REV-10 | Baja: control humano. | Pendiente de reformulación |
| <a id="rf-029"></a>RF-029 | El sistema debe permitir consultar los datos personales de la cuenta. La operación de eliminación y sus condiciones quedan pendientes de política. | N-009; PROB-009; REV-12 | Media: control sobre información personal. | Borrador; eliminación pendiente |
| <a id="rf-030"></a>RF-030 | El sistema debe permitir consultar las franjas recurrentes aplicables en una fecha dentro de una vigencia, usando el horario alternativo cuando exista una excepción. | N-005, N-010; PROB-005; NM-04; PM-04; REV-01 | Media: comprender el horario aplicable. | Borrador |
| <a id="rf-031"></a>RF-031 | El horario festivo debe prevalecer desde las 00:00 de la fecha festiva sobre cualquier franja iniciada el día anterior. | N-005; PROB-005; NM-04; PM-04; REV-02 | Media: aplicar la excepción festiva. | Borrador; huecos y representación pendientes |
| <a id="rf-032"></a>RF-032 | **Candidato para revisión:** el sistema permitiría consultar las categorías temáticas disponibles y las tareas vinculadas a cada categoría. La operación es una propuesta, no una decisión de REV-11. | visión, figura 1; `TaskGroup`; REV-11 | Media: explorar acceso a agrupaciones. | Borrador; operaciones y cardinalidad pendientes |
| <a id="rf-033"></a>RF-033 | El sistema debe asignar automáticamente importancia y urgencia a las tareas ordinarias. Los datos de entrada y el mecanismo de asignación quedan pendientes de definición. | N-004, N-011; PROB-004, PROB-010; NM-03; PM-03; visión §§11, 75; decisión docente | Alta para el MVP; no exigido en el ciclo 1. | Válido; operativa y criterios pendientes |

## 3. Requisitos no funcionales

Los valores de prueba son **umbrales propuestos**, no medidas obtenidas de Anna o Marco ni compromisos aprobados. Las pruebas concretas de ejemplo no sustituyen un plan integral.

| ID | Requisito propuesto | Necesidades y problemas de origen | Prioridad y justificación | Estado |
|---|---|---|---|---|
| <a id="rnf-001"></a>RNF-001 | Las tareas de registro, consulta y actualización deben poder completarse a 360 × 800 píxeles sin desplazamiento horizontal de página ni controles inaccesibles. | N-002, N-006; PROB-002, PROB-006; NM-01; PM-01; visión mobile-first | Alta: uso móvil de referencia. | Borrador |
| <a id="rnf-002"></a>RNF-002 | Los flujos de registro y consulta deben ser operables mediante teclado y mostrar el foco en cada control interactivo. | N-002, N-006; PROB-002, PROB-006; notas de accesibilidad | Alta: acceso sin ratón. | Borrador |
| <a id="rnf-003"></a>RNF-003 | Los datos privados de una cuenta solo deben ser accesibles o modificables por su titular autorizado. | N-009; PROB-009 | Alta: confidencialidad y control. | Borrador |
| <a id="rnf-004"></a>RNF-004 | La comunicación de datos privados entre cliente y servicio, y entre servicios que procesen esos datos, debe usar transporte cifrado y autenticado. | N-009; PROB-009; riesgo de privacidad | Alta: protección en tránsito. | Borrador |
| <a id="rnf-005"></a>RNF-005 | Las tareas, citas, objetivos y cambios confirmados deben conservarse tras cerrar sesión y volver a acceder con la misma cuenta. | N-013, N-006; PROB-001, PROB-006; NM-01; PM-02 | Alta: recuperación fiable. | Borrador |
| <a id="rnf-006"></a>RNF-006 | Ante un fallo al guardar, el sistema debe informar de que el cambio no se confirmó y conservar en la sesión los datos introducidos para permitir reintentar. | N-013, N-010; PROB-002; NM-06; PM-01 | Alta: evitar pérdida silenciosa y repetición innecesaria. | Borrador |
| <a id="rnf-007"></a>RNF-007 | En el entorno de referencia acordado para pruebas, el percentil 95 del tiempo entre solicitar la consulta y mostrar hasta 100 pendientes debe ser de 2 segundos o menos, excluida la latencia de red simulada. | N-006, N-010; PROB-001; NM-06; PM-02 | Media: consulta con esfuerzo temporal acotado. | Borrador |
| <a id="rnf-008"></a>RNF-008 | En una prueba moderada con al menos 5 participantes del público objetivo, al menos 4 deben registrar y recuperar una tarea de ejemplo sin ayuda del evaluador; el protocolo y la muestra deben documentarse. | N-002, N-010; PROB-002; NM-01, NM-06; PM-01 | Media: comprobar una señal de facilidad de uso. | Borrador |
| <a id="rnf-009"></a>RNF-009 | Anteriormente: limitar el envío de datos de agenda a IA a los datos mostrados antes de confirmar. La salvaguarda se conserva como intención, pendiente de reformulación con la operativa. | N-009, N-011; PROB-009, PROB-010; REV-10 | Alta si se incluye IA: minimización de datos. | Pendiente de reformulación |
| <a id="rnf-010"></a>RNF-010 | Las tareas ordinarias y su estado y clasificación confirmados deben conservarse al cerrar y volver a abrir el prototipo en el mismo dispositivo. | N-013, N-006; PROB-001, PROB-006; NM-01; PM-02 | Alta para el ciclo 1; no sustituye la recuperación por cuenta de RNF-005. | Válido |

## 4. Criterios de aceptación

Cada criterio se vincula a un requisito. Las fechas y prioridades de los ejemplos se interpretan en la zona horaria configurada; las reglas de zona horaria, compatibilidad y despliegue aún deben aprobarse. Todas las pruebas están **pendientes**.

### 4.1 Funcionales

| ID | Requisito | Criterio verificable propuesto |
|---|---|---|
| AC-001 | RF-001 | Dado un título no vacío, sin descripción, fecha, objetivo, importancia ni urgencia, al confirmar se crea una tarea pendiente recuperable y sin clasificar. Si se proporciona descripción, también se conserva. |
| AC-002 | RF-001 | Con título vacío o solo espacios, al intentar guardar no se crea la tarea y se explica el dato que falta, exista o no descripción. |
| AC-003 | RF-002 | Con título no vacío, fecha y hora válidas, se crea una cita que conserva esos datos, con o sin descripción; si se proporciona descripción, se conserva. Si falta el título, la fecha o la hora, no se crea y se informa de la causa; un título de solo espacios se rechaza. |
| AC-004 | RF-003 | Al modificar y confirmar un título o una descripción se muestra el cambio; si se cancela, se mantienen los datos anteriores. El título vacío o de solo espacios se rechaza y la descripción puede quedar vacía. |
| AC-005 | RF-003 | Al solicitar eliminar, se pide confirmación; si se cancela, el elemento permanece; si se confirma, deja de aparecer en las consultas habituales. |
| AC-006 | RF-004 | Al completar un elemento pendiente aparece como completado; al devolverlo a pendiente vuelve a mostrarse entre los pendientes sin duplicarse. |
| AC-007 | RF-005 | Con una tarea sin fecha y una cita futura pendientes, la consulta muestra ambas con su tipo y los datos temporales disponibles; sin pendientes se muestra un estado vacío. |
| AC-008 | RF-006 | Con un elemento completado y otro pendiente, la consulta de completados muestra solo el completado; al no haber ninguno muestra un estado vacío. |
| AC-009 | RF-007 | Se puede crear un objetivo con nombre y prioridad alta, consultarlo y modificar nombre y prioridad; se rechaza un nombre vacío indicando el motivo. |
| AC-010 | RF-008 | Ante un objetivo asociado, se informa de las tareas afectadas; al cancelar no cambia nada; al confirmar el objetivo desaparece y las tareas permanecen sin asociación. |
| AC-011 | RF-009 | Al asociar una tarea a un objetivo existente, la consulta muestra la relación; al desvincularla, ambos elementos permanecen y la relación desaparece. |
| AC-012 | RF-010 | Se guarda un plazo válido y una duración estimada positiva; al quitarlos desaparecen de la consulta sin borrar la tarea. Una duración cero o negativa se rechaza con explicación. |
| AC-013 | RF-011 | Se guardan y se pueden cambiar las opciones binaras importante/no importante y urgente/no urgente de una tarea ordinaria. |
| AC-014 | RF-012 | Con tareas de las cuatro combinaciones, cada una aparece solo en su cuadrante correspondiente; una tarea sin ambos valores aparece como pendiente sin clasificar y, al indicar ambos, pasa al cuadrante correspondiente. |
| AC-015 | RF-012 | Las tareas completadas y las citas no aparecen en los cuadrantes de pendientes; si no hay tareas, la matriz muestra estado vacío. |
| AC-016 | RF-013 | **Pendiente de reformulación:** el criterio anterior daba prioridad al objetivo sobre el plazo; REV-05 exige definir primero reglas completas que consideren plazo, duración y prioridad del objetivo. |
| AC-017 | RF-013 | **Pendiente de reformulación:** los criterios de orden con datos ausentes y empates requieren una regla acordada; no se da por aprobado el desempate anterior. |
| AC-018 | RF-014 | Con dos citas pendientes, la de inicio anterior aparece primero en la lista de citas; ninguna aparece como tarea ordinaria de la matriz. |
| AC-019 | RF-015 | Al seleccionar un periodo, se muestran los compromisos fechados cuyo inicio o plazo cae en él; si no hay ninguno se indica que está vacío. |
| AC-020 | RF-016 | Al convertir explícitamente una cita en tarea sin fecha se informa de los datos incompatibles antes de descartarlos; al confirmar se conserva la tarea sin fecha y al cancelar permanece la cita original. Para convertir en cita se solicitan fecha y hora. |
| AC-021 | RF-017 | Una tarea pendiente sin fecha aparece en la consulta de tareas sin fecha; al asignarle fecha o completarla deja de aparecer en esa consulta. |
| AC-022 | RF-018 | Al guardar y posteriormente modificar una nota de seguimiento de una tarea pendiente, la consulta muestra el último texto confirmado; cancelar conserva el anterior. |
| AC-023 | RF-019 | Con canal autorizado, se programa un recordatorio futuro; al llegar el momento se solicita su entrega. Si un cambio de fecha lo invalida, antes de confirmar se muestra el aviso y se pide cambiarlo o desactivarlo. |
| AC-024 | RF-019 | El sistema rechaza una fecha de recordatorio inválida o pasada y explica el motivo; el compromiso original no se elimina. |
| AC-025 | RF-020 | Si se deniega el permiso del canal al activar el aviso, se informa que no está activo y la tarea permanece guardada. |
| AC-026 | RF-021 | Dada una vigencia del 31 de agosto al 20 de diciembre, una franja semanal de lunes 22:00 a martes 06:00 se consulta en los lunes aplicables; una franja nocturna explícita no se rechaza solo porque la hora final sea anterior a la inicial. |
| AC-027 | RF-022 | Si un compromiso con intervalo horario solapa un descanso registrado, antes de confirmar se muestra el conflicto; la persona puede confirmar o cancelar. Al cancelar no se guarda el cambio. |
| AC-028 | RF-022 | Si los intervalos no se solapan, o el compromiso carece de duración o fin, no se afirma que exista un solapamiento; en el segundo caso se informa de que no puede evaluarse. |
| AC-029 | RF-023 | Al identificar una tarea pendiente como siguiente paso de un objetivo, se muestra la relación al consultar el objetivo y la tarea en pendientes; al completar la tarea deja de mostrarse como paso pendiente. |
| AC-030 | RF-024 | Una dependencia puede guardarse como pendiente, consultarse y marcarse aclarada sin modificar automáticamente la tarea de otra cuenta. |
| AC-031 | RF-025 | Con credenciales válidas se accede a la cuenta propia; al cerrar sesión ya no se pueden consultar sus datos privados sin volver a identificarse. Credenciales inválidas no conceden acceso. |
| AC-032 | RF-026 | **Pendiente de reformulación:** la transparencia previa al envío se concretará cuando se defina la operativa de IA. |
| AC-033 | RF-027 | **Pendiente de reformulación:** no se presupone una propuesta de planificación temporal. |
| AC-034 | RF-028 | **Pendiente de reformulación:** no se presuponen cambios concretos hasta definir la operativa. |
| AC-035 | RF-029 | La persona autenticada puede consultar sus datos de cuenta. La eliminación, su confirmación y su verificación quedan pendientes de una política acordada. |
| AC-045 | RF-007 | Al crear o modificar objetivos solo se admiten objetivos de un nivel; no se crean actividades intermedias. |
| AC-046 | RF-009 | Puede guardarse y consultarse una tarea sin objetivo y, más adelante, asociarla directamente a un objetivo o desvincularla. |
| AC-047 | RF-019 | Si un cambio de fecha invalida un recordatorio, se muestran los avisos afectados y se pide cambiarlo o desactivarlo antes de confirmar; cancelar mantiene fecha y avisos anteriores. |
| AC-048 | RF-030 | Una franja de lunes se muestra en los lunes comprendidos en la vigencia; en un lunes con excepción se consultan las franjas aplicables del horario alternativo. |
| AC-049 | RF-031 | Si una franja ordinaria comenzó el lunes a las 22:00 y el martes es festivo, la pauta festiva prevalece a partir del martes a las 00:00; la representación de las horas sin cobertura permanece pendiente. |
| AC-050 | RF-032 | **Criterio candidato:** dada una categoría existente con dos tareas vinculadas, al consultarla se muestran ambas; una categoría sin tareas muestra un estado vacío. Su aplicabilidad depende de aprobar la operación. |
| AC-051 | RF-033 | **Pendiente de concreción:** definir ejemplos de entradas, resultados esperados y tratamiento de datos insuficientes una vez acordada la operativa. La automatización no se considera verificada hasta disponer de criterios ejecutables. |

### 4.2 No funcionales

| ID | Requisito | Criterio verificable propuesto |
|---|---|---|
| AC-036 | RNF-001 | En una ventana de 360 × 800 píxeles se crea, consulta y actualiza una tarea sin desplazar horizontalmente la página y con todos los controles necesarios alcanzables. |
| AC-037 | RNF-002 | Solo con teclado se completa registro y consulta; durante cada paso el foco activo es visible. La prueba no certifica toda la accesibilidad. |
| AC-038 | RNF-003 | En una prueba con dos cuentas, la segunda no puede leer, modificar ni eliminar tareas u objetivos privados de la primera, tampoco mediante un identificador directo. |
| AC-039 | RNF-004 | En el entorno de pruebas, los intercambios de datos privados usan conexiones cifradas con autenticación del servicio; una conexión sin protección se rechaza y no transporta esos datos. |
| AC-040 | RNF-005 | Tras crear y modificar tarea, cita y objetivo, cerrar sesión y volver a entrar, los datos y estados confirmados se mantienen. |
| AC-041 | RNF-006 | Al simular un fallo de guardado, se indica que no se confirmó; los valores introducidos permanecen disponibles en la sesión y pueden reenviarse sin duplicación al recuperar el servicio. |
| AC-042 | RNF-007 | Con 100 solicitudes de consulta de una cuenta con 100 pendientes, en el entorno de referencia acordado y excluyendo la latencia simulada, al menos 95 respuestas se muestran en 2 segundos o menos; se registra el método. |
| AC-043 | RNF-008 | Según un protocolo documentado, al menos 4 de 5 participantes completan sin ayuda el registro y la recuperación de una tarea; se documentan también fallos, contexto y limitaciones de la muestra. |
| AC-044 | RNF-009 | **Pendiente de reformulación:** la prueba de minimización se concretará cuando se definan la operativa y los datos que, en su caso, se envíen. |
| AC-052 | RNF-010 | Tras crear una tarea, clasificarla y cerrar y volver a abrir el prototipo en el mismo dispositivo, se recuperan su título, descripción si existe, estado y clasificación confirmados; una tarea sin clasificar permanece recuperable sin clasificación. |

## 5. Trazabilidad y cobertura

Los enlaces de las fuentes permiten continuar desde cada ID hacia tareas y evidencias. Las relaciones siguientes resumen la cobertura, sin sustituir las columnas de origen. No se presupone que un requisito satisfaga por completo una necesidad.

| Necesidades | Requisitos relacionados | Observaciones y cobertura pendiente |
|---|---|---|
| N-001, N-002, N-013; NM-01, NM-02 | RF-001, RF-002, RF-005, RF-017–RF-020; RNF-005, RNF-006 | Registrar, recuperar, revisar y recordar son etapas distintas. Recordatorios no garantizan la consulta ni el inicio de la tarea. |
| N-003, N-012 | RF-007–RF-009, RF-013, RF-023 | La asociación opcional y la política al borrar objetivos requieren aprobación. |
| N-004; NM-03 | RF-010–RF-014 | La clasificación y el orden son reglas propuestas desde la visión; no representan todos los criterios posibles de Marco. |
| N-005, N-007, N-010; NM-04, NM-06 | RF-003, RF-004, RF-016, RF-018, RF-021, RF-022; RNF-006, RNF-008 | La facilidad de reorganizar un plan completo aún necesita una evaluación específica; cambiar fechas y avisar de conflictos no equivale a replanificación automática. |
| N-006 | RF-005, RF-006; RNF-001, RNF-002, RNF-005 | Consulta de estados; retención y sincronización entre dispositivos pendientes. |
| N-008 | RF-002, RF-010, RF-014–RF-016, RF-019, RF-020 | Las reglas de zona horaria y entregabilidad requieren definición. |
| N-009 | RF-025, RF-026, RF-028, RF-029; RNF-003, RNF-004, RNF-009 | Se cubren aspectos propuestos; amenazas, conservación, recuperación y cumplimiento normativo requieren análisis propio. |
| N-011 | RF-026–RF-028; RNF-009 | Identificadores conservados, pendientes de reformulación; operativa, proveedor y calidad pendientes. |
| NM-05 | RF-017, RF-023 | Facilitan revisar próximos pasos; no garantizan que la persona empiece o progrese. |
| NM-07 | RF-010, RF-021, RF-022 | Permiten registrar duración y descanso; no miden energía ni determinan capacidad real. |
| NM-08 | RF-024 | Solo registro personal de una dependencia; no se deduce ni compromete una agenda multiusuario. |

Quedan pendientes los enlaces a decisiones de diseño, implementación y pruebas ejecutadas cuando esos artefactos existan. La validez de los requisitos no implica implementación ni pruebas superadas.

## 6. Dudas y supuestos pendientes

1. **Compatibilidad:** concretar los dispositivos, navegadores y condiciones que deben cubrir los requisitos de uso. La planificación de alcance, MVP y ciclos se mantiene en el plan y el backlog enlazados.
2. **Regla de prioridad:** definir reglas completas con plazo, duración y prioridad del objetivo, incluidos datos ausentes y empates. Se acordó permitir tareas sin clasificar; no se ha decidido una fórmula.
3. **Datos y tipos:** límite y formato de descripciones, cardinalidad de objetivos, conversión entre tarea y cita, duración de citas, estados adicionales, archivo y recuperación de elementos eliminados.
4. **Fechas y planificación:** zona horaria, horario de verano, periodos que cruzan medianoche, límites de consulta, detección de conflictos con duración desconocida y si se desea replanificación asistida o solo cambios manuales.
5. **Avisos:** canal, permisos, antelación, repetición, tratamiento fuera de línea o con dispositivo apagado y qué garantía de entrega puede comprometerse. RF-019 solicita una entrega, no garantiza que la persona la perciba.
6. **Privacidad y seguridad:** método de identidad, autorización, conservación y eliminación efectiva —incluidas copias de respaldo—, cifrado en reposo, amenazas, datos mínimos, normativa aplicable y procedimiento de recuperación de cuenta. RF-029 no especifica por sí solo plazos legales.
7. **IA:** definir primero la operativa y después revisar RF-026–RF-028, RNF-009 y sus criterios. Ninguna planificación temporal ni entidad de propuesta se presupone.
8. **Calidad:** navegadores y dispositivos de referencia, pruebas de accesibilidad más amplias, configuración de rendimiento, disponibilidad, respaldo, sincronización y funcionamiento sin red. Los valores de RNF-001, RNF-007 y RNF-008 son objetivos propuestos que deben acordarse.
9. **Coordinación y tiempo personal:** confirmar si basta con registrar dependencias, si alguna colaboración necesita intercambio entre cuentas y cómo tratar descanso y energía sin imponer horarios ni sustituir decisiones personales.
10. **Categorías y otras ideas:** `TaskGroup` representa categorías temáticas; obligatoriedad, cardinalidad y operaciones de gestión no se han decidido. Delegación, agenda multiusuario, informes, burndown, localización y planificación automática siguen sin especificación suficiente.
