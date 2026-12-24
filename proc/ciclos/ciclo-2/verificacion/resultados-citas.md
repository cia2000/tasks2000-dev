# Ciclo 2: comprobación de citas del servicio

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Revisión | Cambios locales sin commit; evidencia del estado de trabajo durante la ejecución. |
| Entorno | Python 3.11.5, dependencias de `uv.lock`, MongoDB `mongo:8.0` en contenedor temporal aislado, publicado solo en localhost. |
| Resultado | `68 passed`, ninguna omitida; una advertencia de deprecación de Starlette relativa a `httpx`. |

Se ejecutó `uv run --locked --offline --extra test python -m pytest -q` con
`TEST_MONGODB_URI` apuntando a la instancia temporal. El contenedor se detuvo
con eliminación automática tras la ejecución; no se limpió la base de desarrollo.

Las pruebas abarcan creación, consulta y persistencia de citas, representación
UTC y zona original, lista vacía y orden por instante, zonas configuradas
diferentes, hora inexistente o ambigua, zona esperada distinta, objetivo
inexistente sin creación, asociación, cambio, desvinculación, consulta de valores
actuales del objetivo y aislamiento entre tareas y citas. Se comprobó con un
doble que un cambio de configuración durante la operación no altera la zona
capturada para interpretar y guardar. La batería incluye la regresión del servicio.

Esta ejecución **no comprueba un cliente Flutter de ciclo 2 ni sus recorridos
móviles**, y no acredita por sí sola el cierre del incremento. No se probaron
exhaustivamente todas las zonas y transiciones IANA ni todas las condiciones de
fallo o concurrencia externas a las operaciones previstas.
