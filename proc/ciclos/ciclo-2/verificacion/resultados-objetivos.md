# Ciclo 2: comprobación de objetivos del servicio

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Revisión | Cambios locales sin commit; evidencia del estado de trabajo durante la ejecución. |
| Entorno | Python 3.11.5, dependencias de `uv.lock`, MongoDB `mongo:8.0` en contenedor temporal aislado, publicado solo en localhost. |
| Resultado | `53 passed`, ninguna omitida; una advertencia de deprecación de Starlette relativa a `httpx`. |

Se ejecutó `uv run --locked --offline --extra test python -m pytest -q` con
`TEST_MONGODB_URI` apuntando a la instancia temporal. El contenedor se detuvo
con eliminación automática tras la ejecución; no se limpió la base de desarrollo.

Las pruebas abarcan creación con las tres prioridades, recorte de nombres,
nombres repetidos con identificadores distintos, consulta, actualización parcial,
persistencia tras reconexión, lista vacía, campos inválidos, `PATCH` vacío o con
`null`, identificadores inexistentes, error de base de datos y la regresión
automatizada del servicio. El esquema OpenAPI documenta los campos de entrada
del `PATCH` como opcionales, no nulos, y exige al menos uno.

Esta ejecución **no comprobó asociaciones, citas ni recorridos del cliente**.
No acredita por sí sola los criterios funcionales o el cierre del ciclo 2.
