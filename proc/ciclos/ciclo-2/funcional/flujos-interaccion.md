# Ciclo 2: flujos de interacción

Estos flujos son análisis propuestos vinculados al [escenario](escenario-uso.md),
al [modelo funcional común](../../../funcional/modelo-funcional.md), al
[alcance](../alcance.md) y a las [decisiones de diseño](../diseno/decisiones.md).
Describen acciones y respuestas esperadas; no fijan pantallas, rutas de API ni
componentes definitivos. El servicio y el cliente de referencia implementan
los recorridos seleccionados; el [acta de cierre](../acta-cierre.md) recoge la
decisión del promotor y los límites de la verificación.

## F1. Registrar una cita

1. La persona solicita registrar una cita e introduce título, fecha y hora;
   puede añadir descripción y seleccionar un objetivo existente.
2. El sistema informa de la zona configurada para crear la cita.
3. La persona confirma y el sistema valida los datos.
4. Si son válidos, el sistema conserva la cita pendiente, su instante y zona
   original, y cualquier asociación confirmada.

**Alternativas:** título vacío, datos temporales ausentes o inválidos, hora
inexistente o ambigua, zona inválida, objetivo inexistente o fallo de guardado:
se informa y no se presenta la creación como confirmada. Para una hora
inexistente o ambigua se pide otra hora no ambigua. La cita puede guardarse sin
descripción ni objetivo.

**Trazabilidad:** `CU-006`, `RF-002`, `C2-AC-01`, `C2-AC-02`, `C2-DIS-01`, `C2-DIS-02`, `C2-DIS-05`.

## F2. Consultar pendientes y citas

1. La persona consulta los pendientes.
2. El sistema permite distinguir tareas ordinarias y citas y consultar los
   datos disponibles.
3. Presenta las citas pendientes en una lista separada, ordenada por instante y
   mostrando cada inicio en su zona original.
4. Mantiene la matriz y la sección de tareas sin clasificar del ciclo 1;
   las citas no aparecen en los cuadrantes.

Si no hay pendientes se presenta un estado vacío. Si dos citas comparten
instante, el orden relativo no está garantizado. Un fallo de consulta se
comunica. El diseño no presupone una pantalla única.

**Trazabilidad:** `CU-002`, `CU-007`, `RF-005`, `RF-012`, `RF-014`,
`C2-AC-03`, `C2-AC-04`.

## F3. Crear, consultar y modificar objetivos

1. La persona introduce un nombre y una prioridad alta, media o baja.
2. Al confirmar, el sistema valida y conserva un objetivo de un nivel.
3. La persona consulta los objetivos y selecciona uno.
4. Puede cambiar su nombre o prioridad; al confirmar, el sistema valida y
   conserva los nuevos datos, que se reflejan al consultar las asociaciones.

Un nombre vacío o prioridad inválida se rechazan con explicación. Pueden
existir nombres repetidos; la interacción debe permitir distinguir y
seleccionar el objetivo deseado. No se crean objetivos hijos ni actividades
intermedias. Las consultas vacías y los fallos se comunican.

**Trazabilidad:** `CU-008`–`CU-010`, `RF-007`, `C2-AC-05`, `C2-AC-06`,
`C2-DIS-02`.

## F4. Asociar, cambiar o desvincular un objetivo

1. La persona identifica una tarea ordinaria o cita y un objetivo existente.
2. Solicita asociarlo o cambiar la asociación y confirma.
3. El sistema conserva la relación y la consulta muestra los datos actuales del objetivo.
4. Si la persona decide desvincular, confirma el cambio; el sistema conserva el
   elemento y el objetivo sin la relación.

Un elemento puede permanecer sin objetivo y tener como máximo uno. Un objetivo
inexistente provoca rechazo sin modificar la asociación anterior. Los fallos de
guardado se comunican. Asociar o desvincular no modifica la clasificación ni el
cuadrante.

**Trazabilidad:** `CU-011`, `CU-012`, `RF-009`, `C2-AC-07`, `C2-AC-08`,
`C2-DIS-02`.

## F5. Recuperar datos y conservar el ciclo 1

1. La persona confirma tareas, citas, objetivos o asociaciones y cierra el cliente.
2. Vuelve a abrirlo y conecta con el servicio.
3. El sistema permite recuperar los datos y relaciones confirmados en la base
   del incremento, incluidas las tareas y su clasificación.

La entrega parte de una base vacía, sin migrar los datos anteriores; la
compatibilidad con el cliente del ciclo 1 se comprobará conforme a `C2-DIS-04`.
Este flujo no implica
funcionamiento sin conexión ni recuperación por cuenta.

**Trazabilidad:** `CU-005` y `CU-006`–`CU-012`, `C2-AC-09`, `C2-AC-10`.

Los recorridos nuevos se comprobarán también a 360 × 800 píxeles conforme a
`C2-AC-11`, sin afirmar por ello que se cumpla `RNF-001` en toda su extensión.
