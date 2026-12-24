# Ciclo 2: bocetos de baja fidelidad

**Estado:** propuesta estática en Markdown validada por el promotor; no evaluada
con personas usuarias. No representa funcionalidad implementada ni obliga a
reproducir la disposición o los controles. Se utiliza como referencia para
contenido, acciones y estados móviles.

Fuentes: [alcance](../../alcance.md), [flujos](../../funcional/flujos-interaccion.md)
y [navegación propuesta](../navegacion.md). Los datos y las zonas de los ejemplos
son ficticios. El cliente debe mostrar la zona que indique el servicio, no
fijar la del ejemplo en el código.

Los recuadros representan **áreas de interacción**, no necesariamente pantallas
separadas. Un diseño alternativo puede organizar los mismos recorridos de otra
forma. Cada solución debe comprobarse a 360 × 800 píxeles según `C2-AC-11`.

## B1. Acceso a pendientes

```text
┌─────────────────────────────┐
│ Tasks2000                   │
├─────────────────────────────┤
│ Pendientes                  │
│                             │
│ [Tareas] [Citas] [Objetivos]│
│                             │
│ Tareas                      │
│ Matriz y sin clasificar     │
│ [Consultar tareas]          │
│                             │
│ Citas                       │
│ Lista ordenada por inicio   │
│ [Consultar citas]           │
└─────────────────────────────┘
```

La persona puede acceder a ambos tipos de pendientes y distinguirlos; no se
exige una lista conjunta. Las vistas de tareas conservan la matriz, la sección
sin clasificar y las acciones del ciclo 1.

**Referencias:** `CU-002`, `CU-007`, `C2-AC-03`, `C2-AC-04`.

## B2. Citas pendientes

```text
┌─────────────────────────────┐
│ ‹ Pendientes       Citas    │
├─────────────────────────────┤
│ [Nueva cita]                │
│                             │
│ Tutoría                     │
│ 15/04/2027 10:00            │
│ Europe/Madrid               │
│ Descripción: Revisión       │
│ Objetivo: Preparar curso    │
│ [Objetivo]                  │
│                             │
│ Reunión                     │
│ 16/04/2027 12:00            │
│ Europe/Madrid               │
│ Objetivo: Sin objetivo      │
│ [Objetivo]                  │
└─────────────────────────────┘
```

Las citas se ordenan por **instante**, no por el texto mostrado, y cada inicio
se presenta en su zona original. Si coinciden los instantes no se garantiza el
orden relativo. Un acceso al detalle podría mostrar la descripción y relación
si no caben en la lista. Las citas no aparecen en los cuadrantes.

**Estado vacío:** «No hay citas pendientes» y acceso a crear cita. Si no hay
ningún pendiente, informar también de esa situación desde el recorrido de
consulta. Un error de carga no debe mostrarse como lista vacía.

**Referencias:** `CU-007`, `C2-AC-03`, `C2-AC-04`, `C2-DIS-05`.

## B3. Registrar una cita

```text
┌─────────────────────────────┐
│ ‹ Citas       Nueva cita    │
├─────────────────────────────┤
│ Título *                    │
│ [_________________________] │
│ Descripción                 │
│ [_________________________] │
│ Fecha *      [seleccionar]  │
│ Hora *       [seleccionar]  │
│ Zona: Europe/Madrid         │
│ Objetivo: [Sin objetivo ▼]  │
│                             │
│       [Cancelar] [Guardar]  │
└─────────────────────────────┘
```

La zona se consulta al servicio y se muestra antes de guardar. La descripción
y el objetivo son opcionales; la selección de objetivo puede integrarse en el
formulario o resolverse mediante B6. Cancelar no confirma la creación.

**Variantes:**

- Título vacío, fecha u hora ausente o inválida: señalar el dato y no crear.
- Hora inexistente o ambigua: explicar el problema y pedir otra hora no
  ambigua, sin elegir silenciosamente una ocurrencia.
- Zona no disponible o inválida: informar y no interpretar la cita con otra.
- Objetivo inexistente o fallo de guardado: informar y no presentar la cita
  como confirmada.
- Tras una respuesta satisfactoria, informar de que se guardó y permitir
  encontrar la cita en B2.

**Referencias:** `CU-006`, `C2-AC-01`, `C2-AC-02`, `C2-AC-08`, `C2-DIS-05`.

## B4. Lista de objetivos

```text
┌─────────────────────────────┐
│ ‹ Pendientes    Objetivos   │
├─────────────────────────────┤
│ [Nuevo objetivo]            │
│                             │
│ Preparar curso              │
│ Prioridad: Alta             │
│ [Modificar]                 │
│                             │
│ Preparar curso              │
│ Prioridad: Media            │
│ [Modificar]                 │
└─────────────────────────────┘
```

Se admiten nombres repetidos y también podrían coincidir las prioridades.
La solución debe permitir distinguir inequívocamente los objetivos; mostrar el
identificador completo bajo demanda es una alternativa, no una obligación
visual. Los identificadores largos deben poder consultarse sin ocultar
controles ni exigir desplazamiento horizontal de página.

**Estado vacío:** «No hay objetivos» y acceso a crear uno. La ausencia de
objetivos no impide crear tareas o citas sin asociación.

**Referencias:** `CU-009`, `C2-AC-05`, `C2-DIS-02`.

## B5. Crear o modificar un objetivo

```text
┌─────────────────────────────┐
│ ‹ Objetivos   Nuevo objetivo│
├─────────────────────────────┤
│ Nombre *                    │
│ [_________________________] │
│                             │
│ Prioridad *                 │
│ ( ) Alta                    │
│ ( ) Media                   │
│ ( ) Baja                    │
│                             │
│       [Cancelar] [Guardar]  │
└─────────────────────────────┘
```

Para modificar, se muestran los valores actuales. El nombre vacío tras quitar
espacios de los extremos y una prioridad no válida se rechazan con una
explicación. Al cancelar, los datos previamente confirmados permanecen sin
cambios; si falla el guardado no se presenta el cambio como confirmado.

Los objetivos son de un único nivel. No se muestran acciones para crear
objetivos hijos ni eliminar objetivos en este ciclo.

**Referencias:** `CU-008`, `CU-010`, `C2-AC-05`, `C2-AC-06`.

## B6. Objetivo de una tarea o cita

```text
┌─────────────────────────────┐
│ Objetivo del elemento       │
├─────────────────────────────┤
│ Elemento: Tutoría           │
│ Actual: Preparar curso      │
│                             │
│ ( ) Sin objetivo            │
│ ( ) Preparar curso · Alta   │
│ ( ) Preparar curso · Media  │
│                             │
│ Ver identificadores […]     │
│       [Cancelar] [Guardar]  │
└─────────────────────────────┘
```

Es un mismo recorrido conceptual para asociar, cambiar o desvincular; se puede
usar durante la creación o posteriormente. Las opciones con nombres repetidos
deben distinguirse incluso si comparten prioridad; la consulta del identificador
completo es una posible solución.

Al seleccionar «Sin objetivo» y confirmar, se retira la relación: **no se
elimina ni el objetivo ni la tarea o cita**. La clasificación de una tarea no
cambia. Si el objetivo ya no existe o falla el guardado, se informa y no se
presenta la nueva relación como confirmada.

**Referencias:** `CU-011`, `CU-012`, `C2-AC-07`, `C2-AC-08`, `C2-DIS-02`.

## B7. Estados transversales

| Estado | Respuesta de interacción propuesta |
|---|---|
| Cargando | Indicar que la consulta está en curso. |
| Sin resultados | Mostrar el estado vacío correspondiente, distinto de un error. |
| Error de consulta | Informar del problema y ofrecer volver a intentar cuando corresponda; no afirmar que no hay datos. |
| Guardando | Indicar que la operación está en curso y evitar confirmaciones repetidas. |
| Guardado confirmado | Informar de la operación y mostrar los datos confirmados. |
| Fallo o respuesta no confirmada | Informar; no afirmar que el cambio se guardó. Permitir consultar de nuevo antes de reintentar si el resultado es incierto. |

Estos estados son propuestas de interacción, no evidencia de implementación ni
una garantía de funcionamiento sin conexión.
