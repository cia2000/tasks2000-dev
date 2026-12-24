# Trazabilidad del incremento del ciclo 1

## Alcance e interpretación

Esta matriz conecta las fuentes de investigación, los requisitos, el modelo de
dominio y los casos de uso con la implementación de referencia y las evidencias
del ciclo 1. No sustituye a la [especificación](../../requirements/requisitos.propuesta.md),
al [alcance](alcance.md) ni a la
[verificación consolidada](verificacion/resultados-consolidados.md).

La persona responsable comunicó que completó satisfactoriamente la verificación
funcional y acepta su declaración como validación suficiente para esta actividad.
Los registros individuales de condiciones y resultados no están disponibles.
Las pruebas automatizadas indicadas aportan evidencia específica, pero no
sustituyen por sí solas la comprobación completa de cada criterio. La valoración
de uso del promotor y su equipo se documenta
[por separado](evaluacion/resultados.md), con sus limitaciones.

Las referencias a necesidades son **orígenes e inferencias**, no pruebas de que
la solución satisfaga empíricamente a Anna o Marco. Anna parte de premisas
docentes y Marco es una persona ficticia compuesta; algunas fuentes docentes
externas de Marco no están disponibles en esta copia. Véase el
[índice de investigación](../../research/README.md).

## Referencias comunes

- **Investigación:** [necesidades de Anna](../../research/users/Anna/hallazgos.md),
  [problemas de Anna](../../research/users/Anna/definicion-problema.md),
  [necesidades de Marco](../../research/users/Marco/hallazgos.md) y
  [problemas de Marco](../../research/users/Marco/definicion-problema.md).
- **Dominio:** [`Task`, `Matrix` y `MatrixTask`](../../domain/entities/dominio.md);
  la correspondencia con el prototipo se describe en su sección 11.
- **Arquitectura:** [modelo consolidado](../../architecture/modelo-arquitectonico.md)
  y [vista del ciclo 1](architecture/arquitectura.md).
- **Funcional:** [casos `CU-001` a `CU-005`](../../funcional/modelo-funcional.md).
- **Implementación:** [rutas de tareas](../../../dev/backend/data-service/app/api/tasks.py),
  [servicio](../../../dev/backend/data-service/app/services/tasks.py),
  [repositorio](../../../dev/backend/data-service/app/repositories/tasks.py) y
  [cliente Flutter](../../../dev/clients/flutter/lib/app.dart).
- **Pruebas ejecutables:** [API y validaciones](../../../dev/backend/data-service/tests/unit/test_tasks.py),
  [integración MongoDB](../../../dev/backend/data-service/tests/integration/test_database.py)
  y [cliente Flutter](../../../dev/clients/flutter/test/widget_test.dart).

## Matriz

| Comprobación del ciclo | Necesidades y problemas de origen | Requisito y criterios de producto | Dominio y caso de uso | Implementación y evidencia |
|---|---|---|---|---|
| `C1-AC-01`: registrar una tarea. | `N-002`, `N-010`, `PROB-002`; `NM-01`, `NM-06`, `PM-01`. | `RF-001`, `AC-001`. | `Task`; `CU-001`. | Formulario, creación en API y persistencia; [crear y consultar](verificacion/incremento-crear-consultar.md). |
| `C1-AC-02`: rechazar título vacío. | Mismos orígenes de `RF-001`. | `RF-001`, `AC-002`. | `Task.title`; `CU-001`, alternativa A1. | Validación en formulario y modelo de API; [crear y consultar](verificacion/incremento-crear-consultar.md). |
| `C1-AC-03`: indicar y cambiar clasificación. | `N-004`, `PROB-004`; `NM-03`, `PM-03`. | `RF-011`, `AC-013`. | `MatrixTask`; `CU-003`. | Diálogo y operación de clasificación; [clasificación](verificacion/incremento-clasificacion.md). |
| `C1-AC-04`: cuadrantes, pendientes sin clasificar y estado vacío. | `N-004`, `PROB-004`; `NM-01`, `PM-02`. | `RF-012`, `AC-014` y parte de `AC-015`. | `Matrix`, `MatrixTask`; `CU-002`, `CU-003`. | Secciones derivadas en Flutter y valores persistidos; [clasificación](verificacion/incremento-clasificacion.md). |
| `C1-AC-05`: acceder a pendientes sin clasificar. | Mismos orígenes de `RF-012`. | `RF-012`, `AC-055`. | `Matrix`, `MatrixTask`; `CU-002`. | Sección separada en Flutter; [clasificación](verificacion/incremento-clasificacion.md). |
| `C1-AC-06`: completar una tarea pendiente. | `N-007`, `PROB-007`; `NM-02`, `PM-05`. | Parte de `RF-004`, `AC-006` y `AC-054`. | `Task.state`, clasificación conservada; `CU-004`. | Acción en Flutter y operación de finalización en API; [finalización](verificacion/incremento-finalizacion.md). |
| `C1-AC-07`: recuperar datos confirmados. | `N-013`, `N-006`, `PROB-001`, `PROB-006`; `NM-01`, `PM-02`. | `RNF-010`, `AC-052`. | `Task`, valores de clasificación; `CU-005`. | API y MongoDB; pruebas parciales de persistencia y declaración global, detalladas en la [verificación consolidada](verificacion/resultados-consolidados.md). |
| `C1-AC-08`: operaciones del ciclo a 360 × 800. | `N-002`, `N-006`, `PROB-002`, `PROB-006`; `NM-01`, `PM-01`; premisa mobile-first de la visión. | Parte de `RNF-001`, `AC-036`. | Transversal a `CU-001` a `CU-005`; no exige una entidad de dominio específica. | Interfaz adaptable; prueba de widget de clasificación y declaración global, detalladas en la [verificación consolidada](verificacion/resultados-consolidados.md). |

## Coberturas parciales y límites

- `RF-004` también exige reabrir tareas o citas; el ciclo 1 solo implementa
  completar tareas ordinarias.
- `RF-005` incluye consultar tareas **y citas**; en el ciclo 1 se consultan
  tareas mediante la matriz y la sección sin clasificar.
- `AC-015` incluye excluir citas de la matriz. Esa parte queda pendiente de
  comprobación cuando se incorporen citas, por lo que `RF-012` no se declara
  completamente aceptado en el backlog.
- `AC-036` incluye actualización general de tareas, fuera de este ciclo; la
  comprobación seleccionada cubre registro, consulta y cambios de clasificación
  y estado.
- El prototipo necesita conexión a la API; MongoDB conserva los datos. No hay
  cuentas, funcionamiento sin conexión ni recuperación por cuenta (`RNF-005`).
- No se declara satisfecha la prueba específica de `RNF-008`: la evaluación
  comunicada no aporta los datos necesarios para acreditarla.

La trazabilidad no cierra por sí sola el ciclo ni demuestra los requisitos
futuros. Los artefactos de investigación, dominio, requisitos y funcionales
siguen siendo comunes al proyecto y deberán evolucionar en los siguientes
incrementos.
