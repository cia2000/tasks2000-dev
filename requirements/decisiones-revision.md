# Decisiones posteriores sobre requisitos y dominio

Este documento registra las decisiones aceptadas por el docente tras la revisión `REV-01`–`REV-12`. Complementa la [especificación](requisitos.propuesta.md), el [dominio](../domain/entities/dominio.md) y el [registro histórico de revisión](revision-requisitos-dominio.md). Las decisiones no implican implementación ni pruebas realizadas.

Las reglas aquí acordadas deben desarrollarse en requisitos y criterios ejecutables antes de implementar cada capacidad. En caso de contradicción con las alternativas históricas de la revisión o con reglas anteriores del dominio, prevalecen estas decisiones. No se asignan por ello nuevas funcionalidades a la entrega obligatoria.

## Decisiones aceptadas

### REV-01 — Horarios recurrentes

La persona puede crear, consultar, modificar y eliminar horarios semanales, establecer vigencias y definir excepciones por fecha con un horario alternativo. Cada franja tendrá una categoría de un conjunto aún por definir. Los festivos se indican explícitamente; no se exige calendario externo.

### REV-02 — Precedencia y franjas nocturnas

El horario festivo prevalece desde las 00:00; una franja anterior se recorta y las horas no cubiertas quedan sin franja asignada. No se admiten vigencias solapadas. Una franja que comienza en una vigencia puede finalizar después de ella, salvo al entrar en una fecha con horario festivo. Se admiten franjas contiguas y se rechazan franjas solapadas del mismo horario. Se usa la zona horaria configurada; el tratamiento concreto de horas inexistentes o repetidas en cambios de hora se decidirá antes de implementar.

### REV-03 — Solapamientos

Comprobar al crear o modificar citas con inicio y duración conocidos y al crear o modificar franjas, respecto de las citas afectadas que puedan evaluarse. Advertir sobre solapamientos con franjas ocupadas o de descanso; las contiguas no se solapan y se permite confirmar pese al aviso. Un plazo aislado no es una reserva; si faltan datos, informar de que no se puede evaluar.

### REV-04 — Clasificación inicial

Las tareas sin clasificar se muestran en una sección identificada accesible desde la matriz, separada de los cuadrantes. Al completar, desaparecen de pendientes y conservan la clasificación o ausencia de ella; al reabrir, recuperan esa situación. La disposición visual concreta se decidirá durante el diseño y evaluación.

### REV-05 — Orden en cuadrantes

Orden lexicográfico dentro de cada cuadrante: primero tareas con plazo, por plazo más próximo; después, en caso de empate, prioridad de objetivo alta, media y baja; después, mayor duración estimada; por último, creación más antigua. En la comparación del objetivo, una tarea sin objetivo va después de las que tienen objetivo; en la de duración, una tarea sin duración va después de las que la tienen. La comparación de campos posteriores solo se aplica cuando hay empate en los anteriores. Queda por precisar el desempate si también coincide el instante de creación.

### REV-06 — Siguientes pasos

No se incluye el mecanismo de siguiente paso. `RF-023` y `AC-029` se retiran conservando sus identificadores e historial; no se infiere que haya un sustituto automático.

### REV-07 — Asociación y eliminación de objetivos

Se da por cerrada la decisión principal: asociación opcional y conservación de tareas desvinculadas al eliminar el objetivo tras informar y confirmar. Pueden añadirse pruebas si aparecen casos no cubiertos.

### REV-08 — Conversión temporal

Conversión explícita entre tarea sin fecha, tarea con plazo y cita. Solicitar y validar los datos obligatorios del nuevo tipo e informar antes de descartar datos temporales incompatibles. Al cancelar, el elemento original no cambia; al confirmar, conservar identidad, título, descripción, estado y relación con el objetivo. Los recordatorios se tratan conforme a REV-09.

### REV-09 — Recordatorios

Si un cambio de fecha invalida un aviso, pedir que se cambie o desactive antes de confirmar; los avisos que sigan siendo válidos se conservan. Al completar, desactivar los avisos activos; al reabrir, no reactivarlos automáticamente y permitir reconfigurarlos. Al eliminar el compromiso se eliminan sus recordatorios. Si falta permiso o falla la activación, informar de que el aviso no está activo; no afirmar su entrega.

### REV-10 — Automatización e IA

La persona solicita la clasificación automática. Si faltan los datos que se definan como necesarios, se informa y no se inventa una clasificación. La propuesta muestra ambos valores y solo se aplica tras confirmación; rechazarla o cancelarla conserva la clasificación anterior. Los datos de entrada y el mecanismo siguen sin decidirse.

La asistencia de planificación con IA permanece como capacidad futura independiente, sin decidir aún su operación concreta. Si se usa IA externa, aplicar transparencia previa y minimización de datos según `RF-026` y `RNF-009`.

### REV-11 — Categorías

La pertenencia es opcional y una tarea puede pertenecer a varias categorías. La persona puede crear, consultar, renombrar y eliminar categorías, y vincular y desvincular tareas. Al eliminar una categoría se pide confirmación; las tareas se conservan y se eliminan únicamente sus vínculos con esa categoría. Las categorías no modifican automáticamente objetivo, importancia, urgencia ni posición en la matriz. `RF-032` cubre la consulta; las operaciones restantes precisan requisitos y criterios.

### REV-12 — Eliminación de datos privados

La eliminación completa de cuenta queda para el futuro, pendiente de una política que defina datos activos y derivados, copias, terceros, plazos, excepciones, información y confirmación, verificación y límites. No se presenta como implementada ni se promete borrado inmediato.

## Trabajo de especificación pendiente

- Las operaciones y reglas acordadas se han trasladado a `ESP-REQ-001` v0.6, incluidos `RF-034`–`RF-037` y sus criterios. Revisar los efectos de eliminar horarios referenciados.
- `AC-016` y `AC-017` incluyen ejemplos; resolver el empate de instante de creación antes de exigir el orden completo.
- Definir las entradas y el mecanismo de `RF-033`, el comportamiento y las pruebas de `RF-027`, y, si se usa IA externa, los datos necesarios por operación.
- Concretar categorías de franjas, cambios de hora, reglas de política de eliminación y los demás detalles que este documento deja explícitamente abiertos.
- Revisar los detalles aún abiertos de diagramas, invariantes y reglas del dominio antes de implementar las capacidades correspondientes.
