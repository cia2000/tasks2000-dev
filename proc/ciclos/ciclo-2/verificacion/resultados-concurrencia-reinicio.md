# Ciclo 2: pruebas controladas de concurrencia y reinicio

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Casos | `P2-09`, `P2-15` y `P2-16` del [plan de pruebas](plan-pruebas.md) |
| Revisión | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con código y pruebas locales sin commit; no es una revisión íntegra inmutable. |
| Entorno | Python 3.11.5, FastAPI 0.168.0, PyMongo 4.20.3, dependencias de `uv.lock`; MongoDB `mongo:8.0` en contenedor temporal aislado. |
| Resultado | Tres pruebas controladas superadas por separado y **90 pruebas superadas** en la batería completa; ninguna omitida. Una advertencia de deprecación de Starlette relacionada con `httpx`. |

Las pruebas nuevas están en
[`test_controlled_lifecycle.py`](../../../../dev/backend/data-service/tests/integration/test_controlled_lifecycle.py).
Se ejecutaron con `TEST_MONGODB_URI` apuntando a un contenedor MongoDB dedicado,
publicado solo en localhost. Cada prueba usó una base con nombre exclusivo y
eliminó los documentos de prueba identificados. El contenedor se detuvo y
eliminó al terminar; no se utilizó ni limpió la base de desarrollo.

## Resultados

| Caso | Prueba | Resultado y límite |
|---|---|---|
| `P2-09` | `test_appointment_zone_snapshot_survives_controlled_change_with_mongodb` | Una petición capturó `Europe/Madrid` y se detuvo antes de consultar el objetivo; se sustituyó artificialmente la configuración compartida por `UTC`, se reanudó y se comprobó en MongoDB la zona original y el instante `08:00Z`. Una petición posterior con la zona anterior recibió `409` sin crear otra cita. |
| `P2-15` | `test_concurrent_objective_updates_follow_write_order_not_response_order` | Se retuvo la respuesta de una primera escritura después de que MongoDB la aplicara; una segunda actualización se escribió y respondió antes. Al liberar la primera respuesta, el valor persistido siguió siendo el de la segunda escritura. |
| `P2-16` | `test_new_data_survives_actual_api_process_restart` | Con MongoDB activo, se crearon tarea clasificada, cita, objetivo y asociaciones; se detuvo el proceso de API, se arrancó otro y se recuperaron datos y relaciones. También se comprobaron los tipos `ANYTIME` y `FIXED` almacenados. |

En `P2-09` el cambio durante la petición es una **intervención de prueba** sobre
la configuración compartida: no demuestra que exista recarga dinámica de zona,
ya que el servicio normal la lee al arrancar. En `P2-15` el orden conocido es
el de las escrituras aplicadas; la prueba fuerza que el orden de respuestas HTTP
sea distinto. Cubre esa intercalación controlada, no todas las carreras posibles.
En `P2-16` se reinicia el proceso de API, no MongoDB ni el anfitrión.

## Ejecución y límites

Desde `dev/backend/data-service/`, con la URI de la instancia aislada:

```text
TEST_MONGODB_URI=<URI del MongoDB temporal> \
UV_PROJECT_ENVIRONMENT=/tmp/opencode/tasks2000-c2-venv \
uv run --locked --offline --extra test python -m pytest -q

90 passed, 1 warning in 5.57s
```

La huella SHA-256 del listado ordenado de huellas de los archivos `*.py` bajo
`app/` y `tests/`, obtenido desde el directorio del servicio con
`find app tests -type f -name '*.py' -print0 | sort -z | xargs -0 sha256sum | sha256sum`,
fue `9ada4ebd19618f4cc23517eb8bba503e2dac255fd3df6aeba31b04ccc1a710e9`.
No se conservó un informe detallado por prueba; el resumen y las funciones
identificadas son la evidencia de esta ejecución.

En esta ejecución el fallo de escritura anterior/posterior solo se había
simulado con un doble. Posteriormente se comprobó una
[pérdida real de respuesta](resultados-perdida-respuesta.md); `P2-17` sigue
parcial respecto a su tratamiento por un cliente C2. Las comprobaciones de
cliente C2 y el cierre integral del incremento también siguen pendientes.
