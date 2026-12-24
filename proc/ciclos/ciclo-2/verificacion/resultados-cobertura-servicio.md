# Ciclo 2: ampliación de pruebas del servicio

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Revisión | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con código y pruebas locales sin commit; no es una revisión íntegra inmutable. |
| Entorno | Python 3.11.5, FastAPI 0.168.0, PyMongo 4.20.3, dependencias de `uv.lock`; MongoDB `mongo:8.0` en contenedor temporal aislado. |
| Resultado | **87 pruebas superadas**, ninguna omitida; una advertencia de deprecación de Starlette relacionada con `httpx`. |
| Evidencia de cobertura | [Matriz de cobertura](matriz-cobertura.md) |

Se ejecutó desde `dev/backend/data-service/`:

```text
TEST_MONGODB_URI=<URI del MongoDB temporal> \
UV_PROJECT_ENVIRONMENT=/tmp/opencode/tasks2000-c2-venv \
uv run --locked --offline --extra test python -m pytest -q

87 passed, 1 warning in 3.90s
```

La URI apuntaba a un contenedor MongoDB dedicado, publicado únicamente en
localhost. Las pruebas usaron bases de nombre exclusivo y datos de prueba. El
contenedor se detuvo y eliminó al terminar; no se utilizó ni limpió la base de
desarrollo. Tras ajustar una aserción para no depender de un orden de tareas no
garantizado, se repitió la batería completa y se obtuvo el resultado anterior.

## Comprobaciones añadidas

En [`test_cycle2_coverage.py`](../../../../dev/backend/data-service/tests/integration/test_cycle2_coverage.py):

| Prueba | Caso | Comprobación |
|---|---|---|
| `test_task_classification_and_completion_preserve_exact_cycle1_response` | `P2-01` | Estructura y valores exactos de las respuestas de creación, clasificación y finalización. |
| `test_all_cross_type_routes_reject_without_changing_either_item` | `P2-03` | Rutas individuales y asociaciones de ambos tipos devuelven el `404` adecuado para el otro tipo y no cambian los documentos. |
| `test_zone_change_and_invalid_configuration_leave_tasks_working` | `P2-08` | Consulta de zona, cambio de configuración, rechazo con la zona anterior y continuidad de tareas con zona ausente o inválida, usando MongoDB real. |
| `test_appointments_sort_by_instant_when_local_order_is_opposite` | `P2-10` | Una cita de Madrid a las 10:00 locales (`08:00Z`) precede a una cita UTC a las 09:00 (`09:00Z`), aunque el orden de los textos locales sea inverso. |
| `test_unlink_persists_without_deleting_task_appointment_or_objective` | `P2-13` | Tras desvincular tarea y cita, ambos elementos y el objetivo siguen existiendo; la desvinculación y clasificación se recuperan al reconectar. |

En [`test_appointments.py`](../../../../dev/backend/data-service/tests/unit/test_appointments.py):

- `test_required_fields_omitted_or_null_are_rejected_without_write` y
  `test_invalid_local_format_is_rejected_by_http_without_write` completan
  variantes HTTP de `P2-06` con repositorio simulado.
- `test_write_error_cannot_distinguish_failure_before_and_after_write` simula
  un error de persistencia antes de escribir y otro después de registrar una
  escritura en un doble. En ambos casos la API responde `503
  DATABASE_UNAVAILABLE` con la envoltura acordada.

Esta última prueba **no demuestra una pérdida real de respuesta ni una
escritura confirmada en MongoDB**: muestra que, bajo los dos escenarios
simulados, el cliente no puede deducir el resultado solo a partir de ese `503`.
La recuperación de una respuesta incierta sigue requiriendo comprobación del
cliente. No se modificó el código de producción para estas pruebas.

## Identificación y límites

La huella SHA-256 del listado ordenado de huellas de los archivos `*.py` bajo
`app/` y `tests/`, ejecutado desde el directorio del servicio con
`find app tests -type f -name '*.py' -print0 | sort -z | xargs -0 sha256sum | sha256sum`,
fue `fe685b78d7240cfbeb2dd0a00c15f17303ad92754983227aa9e081f5e5793b03`.
No se conservó un informe detallado por prueba; el resumen y las funciones de
prueba identificadas son la evidencia de esta ejecución.

Quedan pendientes las pruebas controladas de concurrencia y reinicio real
`P2-09`, `P2-15` y `P2-16`, así como los límites de `P2-17` y las pruebas de
cliente C2. Esta ejecución no acredita por sí sola el cierre del ciclo.
