# Trazabilidad del incremento del ciclo 2

> **Actualización:** la matriz siguiente refleja la revisión anterior a la
> implementación del cliente C2; sus referencias a la ausencia de cliente o
> recorridos pendientes han quedado desfasadas. Véanse la
> [revisión del promotor](verificacion/resultados-revision-promotor-cliente-c2.md),
> la [comprobación controlada de fallos](verificacion/resultados-cliente-c2-fallos-reales.md)
> y la [matriz de cobertura actualizada](verificacion/matriz-cobertura.md).
> El ciclo fue cerrado posteriormente por el promotor con los límites
> expresos del [acta](acta-cierre.md); la matriz histórica no cambia las
> pruebas parciales ni demuestra recorridos no registrados.

| Campo | Valor |
|---|---|
| Estado | Trazabilidad histórica; ciclo cerrado con los límites del [acta](acta-cierre.md) |
| Alcance | [Criterios y condiciones del ciclo 2](alcance.md) |
| Cobertura de pruebas | [Matriz `P2-01`–`P2-19`](verificacion/matriz-cobertura.md) |
| Entrega docente | [Revisión de preparación de la API](preparacion-entrega-api.md), conservada como antecedente; etapa omitida por el momento |

Esta matriz conecta los criterios seleccionados con modelos, decisiones,
implementación y pruebas. Esta matriz histórica precede al cliente C2; la
aceptación acordada y sus límites se recogen en el [acta](acta-cierre.md).

## Referencias comunes

- [Requisitos de producto](../../requirements/requisitos.propuesta.md),
  [modelo funcional `CU-001`–`CU-012`](../../funcional/modelo-funcional.md),
  [dominio común](../../domain/entities/dominio.md) y
  [arquitectura común](../../architecture/modelo-arquitectonico.md).
- [Decisiones `C2-DIS-01`–`05`](diseno/decisiones.md), contratos de
  [citas](diseno/api/contrato-citas.md) y
  [objetivos y asociaciones](diseno/api/contrato-objetivos.md), y
  [representación física](diseno/persistencia.md).
- Diseño de interacción validado como referencia: [navegación](diseno/navegacion.md)
  y [bocetos](diseno/bocetos/bocetos-baja-fidelidad.md); no se ha evaluado con
  personas usuarias.
- Implementación del servicio:
  [rutas de citas](../../../dev/backend/data-service/app/api/appointments.py),
  [rutas de objetivos](../../../dev/backend/data-service/app/api/objectives.py),
  [rutas de tareas](../../../dev/backend/data-service/app/api/tasks.py),
  [lógica temporal](../../../dev/backend/data-service/app/services/appointment_time.py),
  [servicios](../../../dev/backend/data-service/app/services/) y
  [repositorios](../../../dev/backend/data-service/app/repositories/).
  El [OpenAPI](../../../docs/api/openapi.json) es documentación auxiliar del
  contrato implementado.
- Evidencia del servicio: [batería de 91 pruebas](verificacion/resultados-perdida-respuesta.md)
  y [resultados anteriores](verificacion/plan-pruebas.md#evidencias-y-resultado).
  Evidencia de cliente anterior: [regresión web `P2-04`](verificacion/resultados-regresion-cliente-c1-reproducible.md).

## Matriz de criterios

En la columna «Evidencia», `P2-…` remite a la
[matriz de cobertura](verificacion/matriz-cobertura.md), donde se identifican
las funciones de prueba y sus límites. «Parcial» significa que existe evidencia
de alguna capa, pero no se ha comprobado el recorrido integral del criterio.

| Criterio y requisito | Modelo y decisiones | Servicio y persistencia | Evidencia y límite |
|---|---|---|---|
| `C2-AC-01` · Crear y recuperar cita (`RF-002`, `AC-003`) | `CU-006`; `Task` `FIXED`; `C2-DIS-01`, `02`, `05`. | `POST /appointments`, `GET /appointments/{id}`; `AppointmentCreate`, `AppointmentService`, repositorio y MongoDB. | `P2-05`, `P2-09`, `P2-16`: creación y recuperación en API. **Parcial:** falta ejecutar el recorrido en un cliente C2. |
| `C2-AC-02` · Rechazar datos inválidos (`RF-002`, `AC-003`) | `CU-006`; `C2-DIS-01`, `05`. | Validación de `AppointmentCreate`, `appointment_time.py` y errores HTTP. | `P2-06`–`P2-09`: validaciones y zonas comprobadas en servicio. **Parcial:** falta comprobar que un cliente C2 informe y solicite corrección. |
| `C2-AC-03` · Ordenar citas y excluirlas de cuadrantes (`RF-014`, `RF-012`) | `CU-002`, `CU-007`; `C2-DIS-03`, `05`. | Listas separadas de `FIXED` y `ANYTIME`; ordenación por `startInstant`. | `P2-02`, `P2-03`, `P2-10`; `P2-04` comprueba puntualmente la exclusión en cliente C1. **Parcial:** falta la presentación y matriz de un cliente C2 (`P2-19`). |
| `C2-AC-04` · Distinguir pendientes y estado vacío (`RF-005`, `AC-007`) | `CU-007`; flujos `F2` y navegación. | `GET /tasks?status=pending` y `GET /appointments?status=pending` con respuestas separadas. | `P2-02`, `P2-10`: tipos y lista vacía en API. **Parcial:** falta distinguirlos, presentar sus datos y el estado vacío en cliente C2 (`P2-19`). |
| `C2-AC-05` · Gestionar objetivos (`RF-007`, `AC-009`) | `CU-008`–`CU-010`; `PlanItem`; `C2-DIS-02`. | `POST`/`GET /objectives`, `GET`/`PATCH /objectives/{id}`; validación y colección `objectives`. | `P2-11`, `P2-12`, `P2-15`: creación, consulta, cambios y errores en API. **Parcial:** falta el recorrido de cliente C2. |
| `C2-AC-06` · Objetivos de un nivel (`RF-007`, `AC-045`) | `CU-008`, `CU-010`; `PlanItem` de un nivel; `C2-DIS-02`. | El contrato y los modelos no admiten campos adicionales de jerarquía. | `P2-12` prueba el rechazo de campos de jerarquía. **Parcial:** no hay comprobación del recorrido completo en un cliente C2. |
| `C2-AC-07` · Asociar y desvincular tarea (`RF-009`, `AC-011`, `AC-046`) | `CU-011`, `CU-012`; asociación opcional `Task`–`PlanItem`; `C2-DIS-02`. | `POST /tasks` con objetivo opcional y `GET`/`PUT /tasks/{id}/objective`; `TaskService`. | `P2-13`, `P2-14`: relación, rechazo y conservación en API. **Parcial:** el cliente C1 no ofrece la interacción y falta un cliente C2. |
| `C2-AC-08` · Asociar y desvincular cita (`RF-009`) | `CU-011`, `CU-012`; `C2-DIS-02`. | `POST /appointments` con objetivo opcional y `GET`/`PUT /appointments/{id}/objective`; `AppointmentService`. | `P2-13`, `P2-14`: relación y conservación en API. **Parcial:** falta el recorrido en cliente C2. |
| `C2-AC-09` · Recuperar datos tras reabrir | `CU-005`–`CU-012`; `C2-DIS-04`. | Persistencia de citas, objetivos y referencias en MongoDB; base inicial vacía. | `P2-13`, `P2-16`: reconexión y reinicio del proceso de API. **Parcial:** no se ha cerrado y reabierto un cliente C2 (`P2-18`); no acredita recuperación por cuenta. |
| `C2-AC-10` · Regresión del ciclo 1 | `CU-001`–`CU-005`; `C2-DIS-03`, `04`. | Rutas y respuestas anteriores de tareas; filtro por `ANYTIME`. | `P2-01`–`P2-04`: API, aislamiento y cliente C1 web frente al servicio ampliado. **Evidencia técnica disponible:** alcance y limitaciones en `P2-04`; no declara cierre del ciclo 2 ni prueba Android. |
| `C2-AC-11` · Recorridos nuevos a 360 × 800 | Flujos `F1`–`F4`, navegación y bocetos. | Requiere cliente; no hay una operación de servicio que por sí sola acredite el criterio. | `P2-19` **pendiente**. La prueba móvil web de `P2-04` corresponde al cliente C1, no a los recorridos nuevos. |

Las rutas abreviadas de la tabla tienen el prefijo `/api/v1`. Los casos de uso
y criterios son del sistema: la presencia de una ruta implementada no implica
que exista o esté verificada la interacción completa.

## Límites transversales

- `P2-17` permanece parcial para el comportamiento de un cliente C2 ante una
  respuesta perdida. La [prueba del servicio](verificacion/resultados-perdida-respuesta.md)
  demuestra un escenario de incertidumbre, no idempotencia.
- `P2-18` y `P2-19` están pendientes de un cliente C2. No se requiere
  implementar un cliente de referencia C2 para que el profesorado entregue la
  API, pero tampoco se puede declarar cerrado el incremento del alumnado sin
  sus evidencias.
- Las pruebas y la regresión web se ejecutaron sobre **cambios locales sin
  commit**. Las huellas registradas ayudan a identificar fuentes, pero no
  sustituyen una revisión íntegra e inmutable ni un informe detallado por caso.
- La estrategia de entrega parte de una base vacía; no existe migración para
  conservar los datos anteriores. La limpieza de cualquier base concreta
  requiere identificación y confirmación separada.
- La persistencia del incremento no acredita recuperación mediante cuenta
  (`RNF-005`), y la comprobación móvil acotada no acredita todo `RNF-001`.
