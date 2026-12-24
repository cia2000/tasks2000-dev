# Decisiones de diseño del ciclo 2

Este documento registra las decisiones específicas del incremento. Los modelos
comunes de dominio, funcional y arquitectura se actualizarán cuando corresponda.
Una decisión aceptada no implica que la funcionalidad esté implementada o probada.

## C2-DIS-01 — Fecha, hora y zona horaria de las citas

**Estado:** decisión de diseño validada por el promotor. `C2-DIS-05` concreta
la configuración, la presentación y la elección de pedir otra hora ante
ambigüedad. La API y la representación física están implementadas y tienen
pruebas de servicio; el recorrido de cliente C2 sigue pendiente.

### Decisión

- La persona selecciona la fecha y hora local de inicio de la cita.
- Una **zona horaria configurada en la aplicación** se utiliza para interpretar
  las nuevas citas. La zona concreta no se fija en esta decisión: debe poder
  configurarse y quedar documentada. No se exige elegir una zona en cada cita.
- La cita conserva un **instante inequívoco** y la zona horaria utilizada, para
  permitir su ordenación y una presentación coherente.
- Las citas se ordenan por el instante de inicio, no por el texto mostrado.
- Una hora local inexistente por un cambio horario se rechaza con una
  explicación. Una hora local ambigua no se resuelve silenciosamente: el cliente
  debe permitir distinguir las dos posibilidades o pedir otra hora.
- Para dos citas con el mismo instante, el orden relativo no está garantizado
  en esta versión, salvo que se acuerde posteriormente un criterio de desempate.

### Trabajo pendiente

- Completar la comprobación del intercambio entre cliente C2 y API, incluida la
  presentación de la zona y los errores temporales.
- Mantener documentadas las pruebas de servicio y sus límites, y comprobar la
  compatibilidad de la versión concreta que se entregue con el ciclo 1.

**Referencias:** [alcance del ciclo 2](../alcance.md), `RF-002`, `RF-014`,
`AC-003`, `AC-018` y [decisiones de revisión](../../../requirements/decisiones-revision.md).

## C2-DIS-02 — Objetivos y asociaciones

**Estado:** decisión de diseño validada por el promotor. La navegación es una
referencia validada; el [contrato de API](api/contrato-objetivos.md) y la
representación física están implementados en el servicio. Falta la comprobación
integral del cliente C2.

### Objetivos

- Cada objetivo tiene identificador, nombre obligatorio y prioridad alta,
  media o baja. Se eliminan los espacios iniciales y finales del nombre y se
  rechaza si queda vacío.
- Se permite crear, consultar y modificar nombre y prioridad. Los objetivos
  tienen un único nivel; no hay objetivos hijos ni actividades intermedias.
- Los nombres no tienen que ser únicos: los objetivos se distinguen por su
  identificador. Eliminar objetivos queda fuera del ciclo.

### Asociaciones

- Una tarea ordinaria o cita puede estar sin objetivo o asociada directamente
  a uno solo. La asociación puede establecerse al crear el elemento o
  posteriormente; la interacción concreta se decidirá durante el diseño.
- Se puede cambiar el objetivo o desvincularlo sin eliminar los elementos.
  Solo se admiten objetivos existentes; ante uno inexistente se rechaza la
  operación sin modificar la asociación anterior.
- Las consultas muestran los datos actuales del objetivo, incluidos cambios
  de nombre o prioridad, sin modificar el contenido ni la clasificación del
  elemento asociado.
- Asociar o desvincular no cambia automáticamente importancia, urgencia ni
  posición en la matriz durante este ciclo.

### Compatibilidad y trabajo pendiente

Las tareas nuevas sin objetivo explícito se tratarán como tareas sin objetivo.
Las operaciones y la representación física de la relación están implementadas;
la interacción del cliente C2 sigue pendiente.

**Referencias:** [alcance del ciclo 2](../alcance.md), `RF-007`, `RF-009`,
`AC-009`, `AC-011`, `AC-045`, `AC-046` y
[decisiones de revisión](../../../requirements/decisiones-revision.md).

## C2-DIS-03 — Almacenamiento común de tareas y citas

**Estado:** dirección y [representación física](persistencia.md) validadas por
el promotor e implementadas en el servicio; índices y comprobaciones integrales
pendientes.

### Decisión

- Utilizar una colección común para tareas ordinarias y citas, con un tipo
  explícito para los nuevos documentos. Esto se alinea con la entidad
  conceptual `Task` del modelo de dominio.
- Mantener objetivos como entidades diferenciadas, con asociaciones opcionales
  desde tareas y citas según `C2-DIS-02`.
- Las consultas distinguirán los tipos: las citas no deben aparecer en la
  matriz ni en la consulta de tareas ordinarias del cliente del ciclo 1.
- La conversión entre tarea y cita se contempla como capacidad futura de
  `RF-016`, pero **no se implementa ni se acredita en el ciclo 2**. Al
  diseñarla se deberán conservar la identidad y los datos exigidos por ese
  requisito y resolver el tratamiento de los datos temporales incompatibles.
- La solución debe mantener la compatibilidad con el cliente del ciclo 1.
  La preservación de los datos de prueba anteriores deja de ser condición,
  según la sustitución acordada en `C2-DIS-04`.

### Trabajo pendiente

- Mantener la trazabilidad de tipos, validaciones y consultas con sus pruebas,
  sin asumir que una representación conceptual dicta por sí sola el esquema físico.
- Completar la comprobación integral de exclusión de citas y persistencia en
  el cliente C2; la separación de rutas y la persistencia tienen pruebas de API.

**Referencias:** [alcance del ciclo 2](../alcance.md), [modelo de dominio](../../../domain/entities/dominio.md),
`RF-002`, `RF-012`, `RF-014`, `RF-016`, `AC-015` y `AC-018`.

## C2-DIS-04 — Inicialización desde una base vacía

**Estado:** sustitución validada por el promotor. Se han probado bases aisladas
vacías y regresión web C1; la preparación reproducible del paquete de entrega
sigue pendiente. No se ha limpiado la base de desarrollo.

### Decisión

- Para esta entrega, iniciar el ciclo 2 desde una base vacía en lugar de migrar
  las tareas existentes. El promotor ha indicado que los datos actuales son de
  prueba y desechables; no se garantiza conservarlos ni conservar sus ID.
- Crear las tareas nuevas como `ANYTIME` y las citas nuevas como `FIXED`.
  `DEADLINE` y la conversión entre tipos quedan fuera del ciclo.
- Mantener válidas las peticiones del cliente del ciclo 1 y los campos de
  respuesta que utiliza. Su consulta de tareas ordinarias no devolverá citas.
- Los datos nuevos confirmados deben persistir conforme al alcance; esta
  decisión no autoriza borrados periódicos ni pérdida posterior de datos.

La estrategia anterior de copia y migración idempotente queda **sustituida**.
No se proporciona una vía de actualización conservando datos anteriores: una
instalación que los necesite requiere una estrategia independiente.

### Trabajo pendiente

- Comprobar el procedimiento de inicialización de la versión candidata a
  entregar desde un entorno limpio.
- Conservar y repetir cuando corresponda la regresión del cliente y API
  anteriores con datos nuevos y una revisión identificable.
- Identificar la instancia, base y alcance concretos y solicitar confirmación
  separada antes de cualquier limpieza efectiva. Esta decisión no la ejecuta
  ni autoriza el borrado de otras bases, colecciones o volúmenes.

**Referencias:** [alcance del ciclo 2](../alcance.md),
[C2-DIS-03](#c2-dis-03--almacenamiento-común-de-tareas-y-citas), `RF-001`,
`RF-012`, `RF-016` y `AC-015`.

## C2-DIS-05 — Configuración y presentación de la zona horaria

**Estado:** decisión validada; configuración y lógica temporal integradas en
las citas persistidas y comprobadas parcialmente en el servicio.

### Decisión

- El servicio de datos será la fuente de la zona configurada para crear citas;
  la zona se indicará al arrancar el servicio, sin fijarla en el código.
- El cliente podrá consultar y mostrar la zona que se utilizará antes de
  guardar. El servicio validará la fecha y hora local en esa zona.
- Cada cita conservará un instante inequívoco de inicio y la zona utilizada al
  crearla. Las consultas darán información suficiente para presentar la fecha
  y hora en la zona original; la ordenación se hará por instante.
- Un cambio posterior de zona configurada se aplicará a las citas nuevas. No
  alterará el instante ni la zona original de las citas existentes.
- Si una hora local es inexistente o ambigua por un cambio horario, se explicará
  el problema y se pedirá otra hora no ambigua. No se escogerá silenciosamente
  una de las ocurrencias.
- Si falta la zona configurada o no es válida, el servicio informará del
  problema y no interpretará silenciosamente las citas con otra zona.

### Trabajo pendiente

- Completar la verificación integral, incluida la interacción del cliente, de la
  configuración `APPOINTMENT_TIME_ZONE` y la validación temporal.
- Preparar ejemplos verificables y pruebas para horas válidas, inexistentes y
  ambiguas, cambios de configuración y citas de distintas zonas.

**Referencias:** [C2-DIS-01](#c2-dis-01--fecha-hora-y-zona-horaria-de-las-citas),
[alcance del ciclo 2](../alcance.md), `RF-002`, `RF-014`, `AC-003` y `AC-018`.
