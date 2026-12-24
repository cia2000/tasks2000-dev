# Alcance del ciclo 2

| Campo | Valor |
|---|---|
| Proyecto | Tasks2000 |
| Ciclo | 2 |
| Estado | Ciclo cerrado por el promotor con límites expresos; véase [acta de cierre](acta-cierre.md) |
| Carácter | Incremento voluntario de la actividad académica, posterior al ciclo 1 |
| Fuentes | [Especificación de requisitos v0.6](../../requirements/requisitos.propuesta.md), [backlog](../../requirements/backlog-requisitos.md), [plan de ciclos](../../requirements/plan-ciclos.md) |
| Proceso | Iterativo e incremental, centrado en el usuario |

## Objetivo

Ampliar la solución del ciclo 1 con citas de inicio fijo, objetivos de un único
nivel y asociaciones opcionales entre objetivos y tareas o citas, manteniendo
el comportamiento ya implementado. Los datos nuevos y sus relaciones deberán
conservarse al cerrar y reabrir el cliente y volver a conectar con el servicio.

Para la actividad académica, el profesorado proporcionará los artefactos de
diseño y un servicio de datos que cubra el alcance seleccionado; el alumnado
podrá implementar la ampliación del cliente Flutter como entrega opcional.
Las evidencias y sus límites se recogen en la [consolidación](verificacion/consolidacion-cierre.md)
y el [acta de cierre](acta-cierre.md).

## Alcance funcional

| Requisito | Alcance seleccionado | Cobertura y límites |
|---|---|---|
| `RF-002` | Crear una cita con título obligatorio, descripción opcional y fecha y hora de inicio obligatorias. | Comprobar `AC-003`; el tratamiento preciso de zona horaria se concretará durante el diseño. |
| `RF-014` | Consultar las citas pendientes en una lista separada, ordenada por inicio. Las citas no aparecen en la matriz. | Comprobar `AC-018` y la exclusión de citas de `AC-015`; para inicios iguales no se garantiza el orden relativo. |
| `RF-005` | Consultar tareas ordinarias y citas pendientes distinguiendo su tipo y mostrando los datos disponibles. | Comprobar `AC-007`; la forma de presentación se decidirá en el diseño. |
| `RF-007` | Crear y consultar objetivos de un único nivel, y modificar su nombre y prioridad alta, media o baja. | Comprobar `AC-009` y `AC-045`; no se incorporan actividades intermedias. |
| `RF-009` | Asociar o desvincular opcional y directamente una tarea ordinaria o cita de un objetivo existente. | Comprobar `AC-011` y `AC-046` para tareas, y la asociación y desvinculación de citas como comprobación del incremento. Cada elemento tiene como máximo un objetivo directo. |
| `RF-012` | Conservar la matriz y la sección de tareas sin clasificar del ciclo 1. | Al incorporar citas, comprobar además que no aparecen en los cuadrantes. |

La conservación de citas, objetivos y asociaciones al reabrir constituye una
condición del incremento; no acredita el cumplimiento completo de `RNF-005`,
que contempla recuperación mediante cuenta.

## Condiciones del incremento

- Conservar los comportamientos del ciclo 1 y los datos nuevos confirmados del
  incremento. La entrega parte de una base vacía: no se conservan ni migran
  los datos de prueba anteriores.
- Permitir registrar y consultar citas, gestionar objetivos y sus asociaciones,
  y consultar pendientes a 360 × 800 píxeles sin desplazamiento horizontal de
  página ni controles necesarios inaccesibles. Esta comprobación se limita al
  incremento y no acredita por sí sola el cumplimiento completo de `RNF-001`.
- La implementación de referencia utiliza una API y MongoDB; el cliente necesita
  conexión con el servicio. No se exige funcionamiento sin conexión ni cuentas.
- Mantener la compatibilidad del cliente y contrato anteriores; comprobarla con
  datos nuevos. Cualquier ruptura requiere documentación y validación expresa.

## Criterios de aceptación del incremento

Los identificadores `C2-AC-...` identifican comprobaciones de este ciclo; no
sustituyen los criterios de producto. **Todos están pendientes de ejecución.**

| ID | Referencia | Comprobación |
|---|---|---|
| `C2-AC-01` | `RF-002`, `AC-003` | Con título, fecha y hora válidos se crea y recupera una cita, con o sin descripción; si se proporciona descripción, se conserva. |
| `C2-AC-02` | `RF-002`, `AC-003` | Si falta el título, la fecha o la hora, si el título contiene solo espacios o si los datos temporales no son válidos, no se crea la cita y se informa de la causa. |
| `C2-AC-03` | `RF-014`, `AC-018`; parte de `RF-012`, `AC-015` | Dos citas pendientes con distinto inicio se muestran en orden cronológico de inicio y ninguna aparece en los cuadrantes de tareas ordinarias. |
| `C2-AC-04` | `RF-005`, `AC-007` | Una tarea ordinaria y una cita pendientes pueden consultarse distinguiendo su tipo y mostrando los datos disponibles; si no hay pendientes se presenta un estado vacío. |
| `C2-AC-05` | `RF-007`, `AC-009` | Se crea y consulta un objetivo con nombre no vacío y prioridad alta, media o baja; se modifican nombre y prioridad. Se rechazan valores no válidos y se informa del problema. |
| `C2-AC-06` | `RF-007`, `AC-045` | Al crear y modificar objetivos solo se admiten objetivos de un nivel; no se crean actividades intermedias. |
| `C2-AC-07` | `RF-009`, `AC-011`, `AC-046` | Una tarea se guarda y consulta sin objetivo, puede asociarse después a uno existente y desvincularse; la consulta refleja la relación y la desvinculación no elimina ninguno de los elementos. |
| `C2-AC-08` | `RF-009`; comprobación del ciclo | Una cita puede asociarse y desvincularse de un objetivo existente; la consulta refleja la relación y la desvinculación no elimina ninguno de los elementos. |
| `C2-AC-09` | Condición del incremento | Tras confirmar citas, objetivos y asociaciones, cerrar y reabrir el cliente y volver a conectar con el servicio, se recuperan los datos y relaciones confirmados. |
| `C2-AC-10` | Regresión del ciclo 1 | En la base inicializada, las operaciones del ciclo 1 funcionan con datos nuevos y estos persisten; se revisan las comprobaciones `C1-AC-01` a `C1-AC-08` y la compatibilidad del cliente anterior. No se comprueba migración de datos anteriores. |
| `C2-AC-11` | Condición móvil del incremento | A 360 × 800 píxeles se pueden realizar los recorridos nuevos indicados en las condiciones del incremento sin desplazamiento horizontal de página ni controles necesarios inaccesibles. |

Los criterios `C2-AC-08`, `C2-AC-09` y `C2-AC-11` concretan comprobaciones de
este incremento y no se presentan como criterios de producto existentes. La
selección no acredita requisitos adicionales ni partes que hayan quedado fuera.

## Fuera del alcance

- Modificar o eliminar citas de forma general; completar o reabrir citas y
  consultar citas completadas.
- Eliminar objetivos; editar o eliminar tareas ordinarias de forma general.
- Convertir tareas en citas o viceversa.
- Jerarquías de objetivos y actividades intermedias.
- Recordatorios, horarios, vista cronológica y orden avanzado de la matriz.
- Cuentas, recuperación mediante cuenta, funcionamiento sin conexión y
  sincronización.
- Clasificación automática e IA, previstas para el ciclo 3 o posteriores según
  el [plan de ciclos](../../requirements/plan-ciclos.md).

Estas exclusiones acotan el incremento; no retiran los requisitos de producto.

## Decisiones pendientes

1. **Fecha, hora y zona horaria:** se ha validado una zona configurada en la
   aplicación, la conservación de instante y zona, y el tratamiento general de
   horas inexistentes o ambiguas, así como formatos del contrato. La consulta de
   configuración y su integración con citas persistidas están implementadas;
   queda la verificación completa, incluida la del cliente; véase
   [C2-DIS-01](diseno/decisiones.md#c2-dis-01--fecha-hora-y-zona-horaria-de-las-citas)
   y [C2-DIS-05](diseno/decisiones.md#c2-dis-05--configuración-y-presentación-de-la-zona-horaria).
2. **Compatibilidad:** se ha sustituido la migración por inicialización desde
   una base vacía, manteniendo el contrato del cliente del ciclo 1. Quedan por
   definir y verificar la inicialización y la regresión; véase
   [C2-DIS-04](diseno/decisiones.md#c2-dis-04--inicialización-desde-una-base-vacía).
3. **Empate de citas:** según `C2-DIS-01`, el orden relativo no está garantizado
   si tienen el mismo instante, salvo decisión posterior.
4. **Interacción y contrato:** la navegación y los bocetos han sido validados
   como referencia, así como la dirección de los contratos de
   [citas](diseno/api/contrato-citas.md) y
   [objetivos y asociaciones](diseno/api/contrato-objetivos.md), incluidos los
   formatos, validaciones y errores allí señalados. Siguen pendientes los límites
   de longitud, la forma exacta de identificadores y la necesidad de paginación.

Las reglas de objetivos y asociaciones validadas se recogen en
[C2-DIS-02](diseno/decisiones.md#c2-dis-02--objetivos-y-asociaciones).
La dirección de almacenamiento común para tareas y citas, sin implementar aún
su conversión, se recoge en
[C2-DIS-03](diseno/decisiones.md#c2-dis-03--almacenamiento-común-de-tareas-y-citas).

## Condición de entrega y cierre

El promotor omitió por el momento la preparación de la entrega y posteriormente
confirmó el [cierre del ciclo con límites expresos](acta-cierre.md). La revisión
de preparación se conserva como antecedente; no se ha preparado una entrega.

Para facilitar el incremento al alumnado deben estar disponibles el alcance y
los artefactos de diseño validados, la API de los ciclos 1 y 2 implementada y
documentada, pruebas de API, integración y regresión superadas, instrucciones
reproducibles y la definición de los entregables. No se requiere que el cliente
de referencia implemente el ciclo 2 para proporcionar el material, siempre que
el servicio permita al alumnado desarrollarlo.

La entrega docente de esos materiales **no equivale por sí sola al cierre de un
incremento implementado por un grupo**. Para cerrar ese incremento se aplican
las condiciones del [plan de ciclos](../../requirements/plan-ciclos.md):
prototipo ejecutable, criterios seleccionados comprobados, evidencia localizable,
evaluación de uso y registro de resultados, limitaciones y mejoras.

## Artefactos funcionales

- [Modelo funcional común](../../funcional/modelo-funcional.md): casos
  `CU-001` a `CU-012`, con el alcance y estado de cada ciclo.
- [Escenario del ciclo 2](funcional/escenario-uso.md).
- [Flujos de interacción del ciclo 2](funcional/flujos-interaccion.md).
- [Propuesta de navegación](diseno/navegacion.md) y
  [bocetos de baja fidelidad](diseno/bocetos/bocetos-baja-fidelidad.md),
  validados como propuesta por el promotor, sin evaluación de uso.
- [Arquitectura prevista del ciclo 2](architecture/arquitectura.md) y
  [modelo arquitectónico común](../../architecture/modelo-arquitectonico.md).
- Contratos propuestos de [configuración horaria y citas](diseno/api/contrato-citas.md)
  y [objetivos y asociaciones](diseno/api/contrato-objetivos.md).
- [Representación física](diseno/persistencia.md), validada e implementada en
  el servicio; verificaciones integrales pendientes.
- [Plan de pruebas del servicio](verificacion/plan-pruebas.md), propuesto y
  ejecutado parcialmente, con [matriz de cobertura](verificacion/matriz-cobertura.md).
- [Trazabilidad del incremento](trazabilidad.md) y
  [revisión de preparación de la entrega de API](preparacion-entrega-api.md).
- [Consolidación de evidencias y propuesta de cierre](verificacion/consolidacion-cierre.md).
