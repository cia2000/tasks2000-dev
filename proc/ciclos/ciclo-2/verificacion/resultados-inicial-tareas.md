# Ciclo 2: comprobación inicial de tareas

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Revisión | Cambios locales sin commit; esta evidencia corresponde al estado de trabajo de la ejecución, no a una revisión inmutable. |
| Ámbito | Adaptación inicial de tareas `ANYTIME` y regresión automatizada del servicio. |
| Entorno | Python 3.11.5, dependencias de `uv.lock`, MongoDB `mongo:8.0` en contenedor temporal aislado, publicado solo en localhost. |
| Resultado | `15 passed`, ninguna omitida; una advertencia de deprecación de Starlette relativa a `httpx`. |

## Ejecución

Se inició un contenedor MongoDB dedicado, sin conectar con la base de desarrollo,
y se ejecutó la batería del servicio con `TEST_MONGODB_URI` apuntando a su
puerto local asignado, usando el entorno aislado y las dependencias del bloqueo:

```text
uv run --locked --offline --extra test python -m pytest -q
15 passed, 1 warning in 0.92s
```

La ejecución incluyó las seis pruebas de integración que antes se habían omitido.
Cada prueba utilizó una base con nombre exclusivo. Al terminar se detuvo el
contenedor temporal iniciado para esta ejecución; estaba configurado para su
eliminación automática. No se limpió ni modificó la base de desarrollo.

## Alcance de la evidencia

La batería comprueba, entre otros aspectos, creación de tareas con tipo
`ANYTIME`, estructura de respuesta anterior, consulta y clasificación,
finalización, persistencia al recrear el cliente de prueba y exclusión de un
documento `FIXED` de la lista y de las rutas de consulta, clasificación y
finalización de tareas. Las pruebas unitarias comprueban además los filtros del
repositorio y el cuerpo de respuesta HTTP.

Esto **no acredita el ciclo 2 completo** ni la compatibilidad del cliente Flutter
anterior en ejecución. No cubre rutas de citas u objetivos, no implementadas en
el momento de esta ejecución,
ni los recorridos móviles, evaluación de uso o todos los casos del
[plan de pruebas](plan-pruebas.md). Tampoco es una prueba de migración: la
entrega parte de una base vacía.
