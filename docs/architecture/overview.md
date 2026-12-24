# Arquitectura inicial de Tasks2000

> **Material auxiliar, no normativo.** El artefacto arquitectónico de referencia
> del proyecto es el [modelo consolidado](../../proc/architecture/modelo-arquitectonico.md);
> la [vista del ciclo 1](../../proc/ciclos/ciclo-1/architecture/arquitectura.md)
> recoge el alcance de ese incremento. Este resumen puede quedar desactualizado.

La solución está en preparación. El cliente Flutter para web y Android se comunicará
con una API FastAPI; esta será el único componente de aplicación que accederá a
MongoDB mediante PyMongo. Docker Compose ejecuta la API y MongoDB; durante el
desarrollo la API también puede ejecutarse fuera de Docker.

El cliente depende de la conexión al servicio. No se ha implementado modo sin
conexión, autenticación ni sincronización. MongoDB utiliza un volumen persistente.
La configuración proporcionada es exclusivamente para desarrollo local.

La API incluye comprobaciones de disponibilidad:
`GET /health/live` verifica la API y `GET /health/ready` comprueba la conexión
con MongoDB. El incremento actual permite crear, consultar, clasificar y
completar tareas, y mostrar las pendientes en la matriz.
FastAPI publica el OpenAPI de lo implementado en `/openapi.json` y la interfaz
interactiva en `/docs`; se mantiene una copia versionada en `docs/api/openapi.json`.
