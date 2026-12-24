# Ciclo 2: pérdida de una respuesta de creación

| Campo | Resultado |
|---|---|
| Caso | Parte de `P2-17`, según el [plan de pruebas](plan-pruebas.md) |
| Fecha | 2026-12-24 |
| Revisión | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con código y pruebas locales sin commit; no es una revisión íntegra inmutable. |
| Entorno | Python 3.11.5, FastAPI 0.168.0, PyMongo 4.20.3, dependencias de `uv.lock`; MongoDB `mongo:8.0` en contenedor temporal aislado. |
| Resultado | Prueba específica superada y batería completa con **91 pruebas superadas**, ninguna omitida; una advertencia de deprecación de Starlette relacionada con `httpx`. |

## Procedimiento y resultado

La prueba
[`test_lost_create_response_leaves_result_uncertain_without_retry`](../../../../dev/backend/data-service/tests/integration/test_controlled_lifecycle.py)
inició un proceso real de API y utilizó una base nueva en el MongoDB aislado.
Un intermediario TCP local, exclusivo de la prueba, recibió una petición de
creación de cita y la trasladó a la API:

1. La API devolvió `201` al intermediario, que leyó la respuesta completa.
2. El intermediario cerró la conexión sin entregar bytes de respuesta al
   cliente de prueba. Este recibió una excepción de desconexión HTTP, no el
   `201`; los reintentos del transporte estaban desactivados.
3. Sin repetir la creación, se consultó la API directamente: la cita aparecía
   una vez en pendientes y podía recuperarse por ID. MongoDB contenía un
   documento `FIXED` con el título único de la prueba.

El intermediario instrumentado vio el `201` y el ID para verificar el
experimento; **un cliente que pierde la respuesta no dispone necesariamente de
esa información**. El resultado demuestra la incertidumbre de ese escenario
concreto, no que cualquier desconexión implique que la cita se haya guardado.
La prueba no implementa ni verifica el comportamiento de un cliente Flutter C2
ante la incertidumbre, y no acredita una garantía de idempotencia.

## Ejecución y límites

Desde `dev/backend/data-service/`, con `TEST_MONGODB_URI` apuntando a un
contenedor temporal publicado solo en localhost, se ejecutó primero la prueba
específica y después toda la batería:

```text
TEST_MONGODB_URI=<URI del MongoDB temporal> \
UV_PROJECT_ENVIRONMENT=/tmp/opencode/tasks2000-c2-venv \
uv run --locked --offline --extra test python -m pytest -q

91 passed, 1 warning in 6.34s
```

La API, el intermediario y MongoDB se limitaron a recursos de prueba. El proceso
de API y el intermediario se cerraron y los documentos identificados por un
título único se eliminaron de la base aislada; el contenedor se detuvo y eliminó
al finalizar. No se usó ni limpió la base de desarrollo.

La huella SHA-256 del listado ordenado de huellas de los archivos `*.py` bajo
`app/` y `tests/`, obtenido desde el directorio del servicio con
`find app tests -type f -name '*.py' -print0 | sort -z | xargs -0 sha256sum | sha256sum`,
fue `07d5ee613c80bbf99abe5eb629db7544f811284a08ffe8377c104e4aaf6ee076`.
No se conservó un informe detallado por prueba; el resumen y la función
identificada son la evidencia de esta ejecución.

La [matriz de cobertura](matriz-cobertura.md) mantiene `P2-17` **parcial** en
lo relativo al comportamiento de un cliente C2 ante el resultado incierto.
