# Ciclo 2: propuesta de navegación

| Campo | Valor |
|---|---|
| Estado | Propuesta de interacción validada por el promotor; no implementada ni evaluada con personas usuarias |
| Alcance | [Ciclo 2](../alcance.md) |
| Fuentes | [Escenario](../funcional/escenario-uso.md), [flujos funcionales](../funcional/flujos-interaccion.md), [decisiones de diseño](decisiones.md) |
| Complemento | [Bocetos de baja fidelidad](bocetos/bocetos-baja-fidelidad.md) |

## Propósito y límites

Esta propuesta permite recorrer las capacidades nuevas sin sustituir el
comportamiento del ciclo 1. Los nombres de destinos ayudan a explicar la
navegación: **no imponen que cada destino sea una pantalla, pestaña o diálogo
separado**. El alumnado podrá diseñar otra solución que respete el alcance y
los criterios de aceptación.

El promotor ha validado esta propuesta y sus bocetos como referencia de diseño.
Los bocetos son estáticos, no describen una implementación existente ni
acreditan una evaluación con personas usuarias. Las decisiones de interacción
concretas deben revisarse junto con el contrato de la API.

## Mapa de navegación propuesto

```mermaid
flowchart TD
    Inicio["Inicio / acceso a pendientes"]
    Tareas["Tareas: matriz y sin clasificar"]
    NuevaTarea["Registrar tarea"]
    Citas["Citas pendientes"]
    NuevaCita["Registrar cita"]
    Objetivos["Objetivos"]
    CrearObjetivo["Crear objetivo"]
    EditarObjetivo["Modificar objetivo"]
    Asociacion["Consultar, asociar,<br/>cambiar o desvincular objetivo"]

    Inicio --> Tareas
    Inicio --> Citas
    Inicio --> Objetivos
    Tareas --> NuevaTarea
    Tareas --> Asociacion
    NuevaTarea -.->|"objetivo opcional"| Asociacion
    Citas --> NuevaCita
    Citas --> Asociacion
    NuevaCita -.->|"objetivo opcional"| Asociacion
    Objetivos --> CrearObjetivo
    Objetivos --> EditarObjetivo
```

La relación punteada indica selección opcional durante el registro; no exige
una pantalla adicional. En otro diseño puede integrarse el selector en el
formulario. La navegación debe permitir volver sin presentar cambios cancelados
como guardados.

## Recorridos

### Registrar y consultar una cita

1. Desde pendientes, la persona accede a las citas e inicia el registro.
2. Introduce título, fecha y hora; puede añadir descripción y objetivo.
3. Antes de guardar puede ver la zona configurada que interpretará el inicio.
4. Al confirmar, si la operación se guarda, se comunica el resultado y la cita
   queda disponible en la lista separada, ordenada por instante.
5. Si faltan datos o la hora es inexistente o ambigua, se explica el problema
   y se solicita corregirlo. Si la zona no está disponible o el guardado falla,
   no se presenta la cita como confirmada.

**Referencias:** `CU-006`, `CU-007`, `C2-AC-01`–`04`, `C2-DIS-05`.

### Consultar pendientes

Desde el acceso a pendientes se pueden consultar tareas y citas diferenciadas.
Las tareas conservan la matriz y la sección sin clasificar del ciclo 1; las
citas se consultan en una lista separada y nunca aparecen en los cuadrantes.
La persona debe poder identificar el tipo y consultar los datos disponibles.

No se determina si existe una lista conjunta adicional. Si no hay pendientes,
la solución comunica el estado vacío; un fallo de consulta se diferencia de
una lista vacía.

**Referencias:** `CU-002`, `CU-007`, `C2-AC-03`, `C2-AC-04`.

### Gestionar objetivos

Desde objetivos, la persona consulta la lista, crea un objetivo o selecciona uno
para modificar nombre y prioridad. Debe poder distinguir objetivos distintos con
el mismo nombre. Un identificador completo visible bajo demanda es una posible
forma de diferenciarlos; no se presupone que una abreviatura sea única.

El nombre obligatorio y la prioridad alta, media o baja se validan antes de
presentar la operación como guardada. No se ofrece eliminar objetivos ni crear
niveles hijos.

**Referencias:** `CU-008`–`CU-010`, `C2-AC-05`, `C2-AC-06`, `C2-DIS-02`.

### Asociar, cambiar y desvincular

Desde una tarea o cita, la persona consulta el objetivo actual o su ausencia.
Puede seleccionar un objetivo existente, cambiarlo o elegir dejar el elemento
sin objetivo; el cambio requiere confirmación. Desvincular no elimina el
elemento ni el objetivo y no cambia la clasificación de la tarea.

Si un objetivo deja de estar disponible o el guardado falla, se informa y no se
presenta una nueva asociación como confirmada. La selección por nombre debe
permitir distinguir duplicados.

**Referencias:** `CU-011`, `CU-012`, `C2-AC-07`, `C2-AC-08`, `C2-DIS-02`.

## Condiciones de interacción

- Los recorridos nuevos deben poder comprobarse a 360 × 800 píxeles conforme a
  `C2-AC-11`, sin desplazamiento horizontal de página ni controles necesarios
  inaccesibles. El contenido largo, incluidos identificadores, debe ajustarse
  o poder consultarse sin ocultar controles.
- Las citas se muestran en su zona original; la zona configurada para crear
  nuevas citas procede del servicio.
- Deben distinguirse carga, estado vacío y error. Un fallo de conexión no
  significa que no haya datos ni que un cambio se haya guardado.
- La persistencia requiere conexión con el servicio. No se propone modo sin
  conexión, sincronización ni recuperación mediante cuenta.
- Conservar las operaciones del ciclo 1. Completar o editar citas, eliminar
  objetivos y convertir tipos quedan fuera del alcance del ciclo 2.
