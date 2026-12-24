# Ciclo 2: comprobación de configuración y lógica temporal

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Revisión | Cambios locales sin commit; evidencia del estado de trabajo durante la ejecución. |
| Entorno | Python 3.11.5, dependencias de `uv.lock`, MongoDB `mongo:8.0` en contenedor temporal aislado, publicado solo en localhost. |
| Resultado | `33 passed`, ninguna omitida; una advertencia de deprecación de Starlette relativa a `httpx`. |

Se ejecutó `uv run --locked --offline --extra test python -m pytest -q` con
`TEST_MONGODB_URI` apuntando a la instancia temporal. El contenedor se detuvo
con eliminación automática tras la ejecución; no se limpió la base de desarrollo.
La copia de OpenAPI coincidía con el esquema generado en esta revisión.

Las pruebas incluyen consulta HTTP de configuración, zona ausente o inválida,
continuidad de tareas con repositorio simulado, fechas válidas, formatos inválidos,
horas inexistentes y ambiguas, discrepancia de zona y uso de una referencia
capturada, además de la regresión del servicio y sus pruebas con MongoDB real.

La comparación de zona y conversión temporal se han probado como funciones
internas: **en esa ejecución no se probó su integración con creación o
persistencia de citas**, aún no implementadas entonces. No se acredita el ciclo 2 completo ni
la interacción del cliente.
