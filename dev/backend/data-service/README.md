# Servicio de datos

Véanse las [instrucciones de desarrollo](../../../docs/guides/development.md),
la [guía de pruebas](../../../docs/guides/testing.md) y el
[modelo arquitectónico consolidado](../../../proc/architecture/modelo-arquitectonico.md).

## Ejemplo: añadir un router

`app/api/reports.py` contiene un router didáctico integrado en
`app/main.py` mediante `app.include_router(reports_router)`. Su operación
`GET /api/v1/reports` devuelve siempre `[]`: **no consulta ni implementa
informes reales** y no modifica datos. Se puede explorar desde `/docs`.

Para añadir otro conjunto de rutas, crea un módulo en `app/api/`, define un
`APIRouter` con su prefijo y etiqueta, importa su `router` con un nombre
distintivo en `app/main.py` e inclúyelo dentro de `create_app()`. Si la
funcionalidad necesita lógica, validación o persistencia, incorpora las capas
y pruebas que correspondan. Actualiza también el contrato OpenAPI siguiendo
la guía de pruebas.
