# Ciclo 2: representación física prevista

| Campo | Valor |
|---|---|
| Estado | Representación validada e implementada en el servicio; verificaciones integrales pendientes |
| Alcance | [Ciclo 2](../alcance.md) |
| Decisiones | [Almacenamiento común e inicialización](decisiones.md#c2-dis-03--almacenamiento-común-de-tareas-y-citas) |
| Referencia arquitectónica | [Modelo común](../../../architecture/modelo-arquitectonico.md) |

Esta representación describe el diseño implementado en el servicio, no acredita
el estado de una base concreta. Los nombres físicos son independientes de los
campos públicos de la API.

## Colecciones y campos

Se mantiene la colección `tasks` para tareas ordinarias y citas, y se usa
`objectives` para objetivos:

| Documento | Representación prevista |
|---|---|
| Tarea en `tasks` | Campos actuales `_id`, `title`, `description`, `status`, `important` y `urgent`, más `type: "ANYTIME"` y referencia opcional `objectiveId`. |
| Cita en `tasks` | `_id`, `type: "FIXED"`, `title`, `description`, `status`, `startInstant`, `startTimeZone` y referencia opcional `objectiveId`. |
| Objetivo en `objectives` | `_id`, `name` recortado y `priority` `HIGH`, `MEDIUM` o `LOW`. |

Se prevén identificadores MongoDB `ObjectId` para los objetivos y referencias
a ellos; las tareas actuales ya utilizan `_id` de ese tipo. Los identificadores
públicos se presentan como cadenas opacas; las reglas exactas de validación de
las nuevas rutas siguen pendientes.

La ausencia de referencia a objetivo, o su valor `null`, representa «sin
objetivo». Al crear sin objetivo se omite el campo; al desvincular se guarda
`null`. La referencia es
la fuente de la relación: se consultan los datos actuales del objetivo, sin
utilizar como fuente de verdad una copia de nombre y prioridad.

El inicio de una cita se almacenará como fecha BSON en UTC y su zona original
como texto con identificador IANA. El servicio transformará los valores a los
formatos del [contrato de citas](api/contrato-citas.md). Las citas no adquieren
por ello las operaciones de clasificación o finalización de tareas.

## Consultas y compatibilidad

- Las operaciones de tareas, incluidas consulta por identificador,
  clasificación y finalización, deberán limitarse a `ANYTIME`; las de citas
  actuarán sobre `FIXED`. La lista de citas pendientes se ordenará por instante.
- Las respuestas de tareas conservarán los campos del ciclo 1; los campos
  físicos adicionales no se expondrán accidentalmente.
- Antes de guardar una asociación se comprobará que el objetivo existe. Si no
  existe, se rechaza el cambio y se conserva la relación anterior.
- Se considerarán índices para las consultas de pendientes y la ordenación de
  citas. Su definición y comprobación con MongoDB quedan pendientes.

Los repositorios filtran por tipo tanto las listas como las operaciones
individuales. La separación se ha comprobado en las pruebas del servicio.

## Inicialización y pruebas

Conforme a [C2-DIS-04](decisiones.md#c2-dis-04--inicialización-desde-una-base-vacía),
esta entrega parte de una base vacía, sin migrar los datos de prueba anteriores.
No se ha limpiado ninguna base; cualquier limpieza requiere identificar instancia,
base y alcance y una confirmación separada. Los datos nuevos confirmados deben
persistir.

Quedan por definir y ejecutar pruebas de inicialización, persistencia, consultas,
aislamiento entre tipos y regresión del cliente y API del ciclo 1 con datos nuevos.
