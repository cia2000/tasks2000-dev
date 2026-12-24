# Ciclo 2: plan de pruebas del servicio

| Campo | Valor |
|---|---|
| Estado | Plan propuesto; ejecución parcial registrada y cobertura revisada, con comprobaciones pendientes |
| Alcance | [Criterios del ciclo 2](../alcance.md#criterios-de-aceptación-del-incremento) |
| Fuentes | [Contrato de citas](../diseno/api/contrato-citas.md), [contrato de objetivos](../diseno/api/contrato-objetivos.md), [persistencia prevista](../diseno/persistencia.md) |
| Regresión | [Resultados del ciclo 1](../../ciclo-1/verificacion/resultados-consolidados.md) |

Este plan define pruebas **previstas**, no resultados. El servicio y un cliente
de referencia C2 se han implementado parcialmente respecto al producto completo;
la verificación integral sigue pendiente. El plan no acredita el incremento
completo.

La [matriz de cobertura](matriz-cobertura.md) relaciona cada caso con las pruebas
y evidencias disponibles e identifica las comprobaciones pendientes.

## Niveles y entorno

| Nivel | Propósito | Dependencias |
|---|---|---|
| Unitario (`U`) | Reglas de validación, conversión temporal y lógica, con dependencias controladas. | Sin MongoDB externo; configuración horaria y datos de zona controlados. |
| API (`A`) | Contrato HTTP, validación, códigos y cuerpos, con dependencias controladas. | Aplicación de prueba; dobles cuando no se pruebe persistencia real. |
| Integración (`I`) | Operaciones de API y persistencia real, consultas y reconexión. | MongoDB de pruebas aislado y configuración explícita. |
| Cliente (`C`) | Compatibilidad del cliente anterior y comprobaciones de interacción del incremento. | Cliente y servicio correspondientes; el cliente C2 puede ser una entrega del alumnado. |

Las pruebas con MongoDB requieren una instancia y base **de pruebas**,
inequívocamente identificadas y aisladas de datos que deban conservarse. La
configuración de prueba debe ser explícita y fallar de forma segura si no está
disponible; no debe usar por defecto una base de desarrollo. La preparación y
limpieza automatizadas se limitarán a recursos de prueba identificados.
Su procedimiento detallado y comprobación están pendientes; este documento no
autoriza limpiar la base actual ni otros recursos.

La entrega parte de una base vacía, sin migración. Deben probarse la
persistencia de los datos nuevos y la compatibilidad anterior, no la conservación
de los datos de prueba previos. Los ejemplos horarios se comprobarán con datos
de zona IANA disponibles y controlados en el entorno de ejecución.

## Casos previstos

Cada caso deberá concretarse en pruebas reproducibles, con datos de entrada,
precondiciones y verificaciones automatizadas o instrucciones manuales. Las
referencias indican contribución a criterios, no su cumplimiento completo.

### Regresión y aislamiento de tipos

| ID | Nivel | Caso y resultado esperado | Referencias |
|---|---|---|---|
| `P2-01` | A, I | Crear, consultar, clasificar y completar tareas mediante las peticiones del ciclo 1; comprobar estados, clasificación y estructura exacta de respuestas anteriores. Cubrir pendientes, completadas, clasificaciones completas y parciales. | `C2-AC-10`, `C1-AC-01`–`08` |
| `P2-02` | I | Crear tarea y cita pendientes: la consulta anterior de tareas devuelve solo la tarea; la consulta de citas devuelve solo la cita. | `C2-AC-03`, `C2-AC-04`, `C2-AC-10` |
| `P2-03` | A, I | Usar ID de cita en las rutas de consulta, clasificación, finalización y asociación de tareas: `404` de tarea y ningún cambio en la cita. Usar ID de tarea en las rutas de cita: `404` de cita y ningún cambio en la tarea. | `C2-AC-03`, `C2-AC-10` |
| `P2-04` | C | Ejecutar el cliente de ciclo 1 sin cambios frente a la API ampliada, con datos nuevos; revisar los recorridos y comprobaciones `C1-AC-01`–`08`. Registrar versión del cliente y entorno. | `C2-AC-10` |

### Citas y zona horaria

| ID | Nivel | Caso y resultado esperado | Referencias |
|---|---|---|---|
| `P2-05` | A, I | Crear citas válidas con y sin descripción y objetivo; comprobar `201`, título recortado, instante, zona original y recuperación. Ejemplo: `2027-04-15T10:00` en `Europe/Madrid` corresponde a `2027-04-15T08:00:00Z`. | `C2-AC-01`, `C2-AC-08` |
| `P2-06` | U, A | Omitir o enviar `null` en campos obligatorios; título en blanco, campo desconocido, fecha imposible, hora inválida, segundos, desplazamiento o `Z` en `localStart`: `422`, `VALIDATION_ERROR`, sin creación. | `C2-AC-02` |
| `P2-07` | U, A, I | Hora inexistente y hora ambigua en una zona con cambio horario: `422` con `LOCAL_TIME_NONEXISTENT` o `LOCAL_TIME_AMBIGUOUS`, respectivamente, sin crear. Por ejemplo, comprobar `2027-03-28T02:30` y `2027-10-31T02:30` en `Europe/Madrid` con la base IANA de prueba. | `C2-AC-02` |
| `P2-08` | A, I | Consultar zona; cambiar configuración antes de crear y enviar la zona anterior: `409`, `TIME_ZONE_CHANGED`, sin creación. Con zona ausente o inválida: `503`, `TIME_ZONE_UNAVAILABLE`; comprobar que las operaciones de tareas que no la necesitan siguen utilizables. | `C2-AC-01`, `C2-AC-02`, `C2-AC-10` |
| `P2-09` | U, I | Controlar un cambio de configuración durante la operación y comprobar que la comparación, interpretación y almacenamiento usan una sola referencia de zona, sin guardar una interpretación silenciosamente distinta. El método concreto depende de la implementación. | `C2-AC-01`, `C2-AC-02` |
| `P2-10` | I | Crear citas en distintas zonas configuradas; cambiar la zona y comprobar que las anteriores conservan instante y zona original. Verificar orden por instante, no por texto local; no exigir orden relativo para empates. Lista vacía: `[]`. | `C2-AC-03`, `C2-AC-04` |

### Objetivos y asociaciones

| ID | Nivel | Caso y resultado esperado | Referencias |
|---|---|---|---|
| `P2-11` | U, A, I | Crear y consultar objetivos con las tres prioridades; recortar nombre, permitir nombres duplicados con ID distintos, modificar nombre, prioridad y ambos, y consultar lista vacía. | `C2-AC-05` |
| `P2-12` | U, A | Rechazar nombre vacío, prioridad inválida, campos obligatorios omitidos o `null`, campos desconocidos y `PATCH` vacío o con `null`; `422`, `VALIDATION_ERROR`, sin cambio. No aceptar campos de jerarquía. | `C2-AC-05`, `C2-AC-06` |
| `P2-13` | A, I | En tarea y cita, consultar sin objetivo; asociar al crear y posteriormente, cambiar y desvincular con `objectiveId: null`. Comprobar respuesta, persistencia, conservación de ambos elementos y clasificación inalterada de la tarea. | `C2-AC-07`, `C2-AC-08` |
| `P2-14` | A, I | Omitir `objectiveId` en `PUT`: `422` sin desvincular. Usar objetivo inexistente al crear o cambiar: `404`, `OBJECTIVE_NOT_FOUND`, sin crear ni alterar la relación previa. | `C2-AC-07`, `C2-AC-08` |
| `P2-15` | A, I | Modificar nombre y prioridad de un objetivo y consultar las asociaciones: devuelven sus valores actuales. En modificaciones simultáneas controladas, verificar la última actualización aceptada, sin exigir control de versiones. | `C2-AC-05`, `C2-AC-07`, `C2-AC-08` |

### Persistencia, errores y funcionamiento de cliente

| ID | Nivel | Caso y resultado esperado | Referencias |
|---|---|---|---|
| `P2-16` | I | Iniciar con base de prueba vacía; crear tareas, citas, objetivos y asociaciones, reiniciar o reconectar servicio y comprobar recuperación y tipos almacenados. | `C2-AC-09`, `C2-AC-10` |
| `P2-17` | A, I | Recursos inexistentes o de otro tipo: `404` con código correspondiente. Simular indisponibilidad de MongoDB: `503`, `DATABASE_UNAVAILABLE`, y envoltura `error.code`, `message`, `details`. No afirmar que un cambio incierto se guardó ni que necesariamente no se guardó. | Contratos de API |
| `P2-18` | C | En un cliente C2 disponible, cerrar y reabrir, reconectar y recuperar citas, objetivos y asociaciones confirmados; diferenciar errores de listas vacías y no repetir automáticamente una creación sin respuesta confirmada. | `C2-AC-09` |
| `P2-19` | C | En un cliente C2 disponible, comprobar a 360 × 800 los recorridos requeridos, sin desplazamiento horizontal de página ni controles necesarios inaccesibles; comprobar presentación diferenciada y ausencia de citas en cuadrantes. | `C2-AC-03`, `C2-AC-04`, `C2-AC-11` |

Las comprobaciones de cliente requieren una implementación disponible y no se
sustituyen por pruebas de API. Si no existe cliente C2, registrar `P2-18` y
`P2-19` como pendientes; no impiden describir por separado la verificación del
servicio suministrado por el profesorado. La evaluación con personas usuarias
es independiente y no se acredita con estos casos.

## Evidencias y resultado

Para cada ejecución registrar fecha, revisión del código, entorno y versión de
la base de zonas, comandos o procedimiento, casos ejecutados, resultados y
enlaces a evidencias. Identificar pruebas omitidas o bloqueadas y su motivo;
una omisión no equivale a una prueba superada. Registrar defectos y repetir
los casos afectados tras su corrección.

El informe deberá distinguir pruebas unitarias, API, integración y cliente;
ningún criterio `C2-AC` se declarará satisfecho exclusivamente por la parte de
servicio cuando exija también interacción o comprobación móvil. La entrega de
la API no equivale al cierre del incremento de un grupo.

La [comprobación inicial de tareas](resultados-inicial-tareas.md) registra una
ejecución parcial de la batería del servicio; no sustituye la concreción y
ejecución del resto de este plan.
La [comprobación temporal](resultados-configuracion-temporal.md) registra la
consulta de zona y las reglas internas, no su integración con citas persistidas.
La [comprobación de objetivos](resultados-objetivos.md) registra las operaciones
de objetivos del servicio, no sus asociaciones ni los recorridos del cliente.
La [comprobación de asociaciones de tareas](resultados-asociacion-tareas.md)
registra su verificación parcial en el servicio.
La [comprobación de citas](resultados-citas.md) recoge su integración en el
servicio; no acredita el comportamiento de un cliente de ciclo 2.
La [ampliación de pruebas del servicio](resultados-cobertura-servicio.md)
registra la ejecución posterior de 87 pruebas y sus límites.
Las [pruebas controladas de concurrencia y reinicio](resultados-concurrencia-reinicio.md)
registran las pruebas de `P2-09`, `P2-15` y `P2-16` y la batería de 90 pruebas.
La [prueba de pérdida de respuesta](resultados-perdida-respuesta.md) registra
el escenario controlado de `P2-17` y la batería posterior de 91 pruebas.
La [regresión web del cliente C1](resultados-regresion-cliente-c1.md) registra
una ejecución real parcial frente a la API ampliada; las variantes se
completaron posteriormente en la
[ejecución reproducible](resultados-regresion-cliente-c1-reproducible.md).
La [prueba de widgets C2 con servicio real](resultados-cliente-c2-servicio-real.md)
aporta evidencia parcial de recuperación, con los límites allí indicados.
La [revisión del promotor del cliente C2](resultados-revision-promotor-cliente-c2.md)
registra su declaración global de superación de las pruebas propuestas.
La [comprobación controlada de fallos del cliente](resultados-cliente-c2-fallos-reales.md)
registra la pérdida real de una respuesta y una interrupción de consulta.

Siguen pendientes la forma exacta de identificadores, límites de longitud,
necesidad de paginación y detalles de inicialización. Sus pruebas se concretarán
cuando se acuerden esas decisiones; no se fijan aquí comportamientos nuevos.
