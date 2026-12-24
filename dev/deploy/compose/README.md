# Despliegue local con Docker Compose

Este directorio contiene la configuración para ejecutar el servicio de datos
Tasks2000 y MongoDB en contenedores durante el desarrollo. El cliente Flutter
se ejecuta por separado.

## Contenido

| Archivo | Descripción |
|---|---|
| `compose.yaml` | Define los servicios `mongodb` y `data-service`, sus puertos y el volumen persistente de MongoDB. |
| `.env.example` | Ejemplo de variables para los puertos, la base de datos y CORS. No incluye `APPOINTMENT_TIME_ZONE`. |
| `.env`, si existe | Configuración local de Compose. Revisa su contenido antes de modificarlo y no lo sobrescribas. |

`mongodb` utiliza la imagen `mongo:8.0`. `data-service` se construye a partir
de [`dev/backend/data-service/`](../../backend/data-service/). La API se conecta
a MongoDB mediante la dirección interna `mongodb:27017`.

## Puesta en marcha

Con Docker y el motor de Docker Compose disponibles, desde este directorio:

```bash
APPOINTMENT_TIME_ZONE=Europe/Madrid docker compose up --build -d
```

La zona del ejemplo es una zona IANA para crear citas; elige la que corresponda
al entorno. La API lee la zona al arrancar. Si no está configurada o es
inválida, las operaciones de tareas siguen disponibles, pero la consulta de
configuración y la creación de citas devuelven un error `503`.

Comprueba el estado y los puertos publicados:

```bash
docker compose ps
```

Con los valores predeterminados, la API está en `http://127.0.0.1:8000` y
MongoDB en `127.0.0.1:27017`. La documentación interactiva de la API está en
[`http://127.0.0.1:8000/docs`](http://127.0.0.1:8000/docs) y
[`/health/ready`](http://127.0.0.1:8000/health/ready) comprueba su conexión con
MongoDB.

## Configuración

| Variable | Valor predeterminado | Función |
|---|---|---|
| `API_PORT` | `8000` | Puerto de la API en el ordenador anfitrión. |
| `MONGODB_PORT` | `27017` | Puerto de MongoDB en el ordenador anfitrión. |
| `MONGODB_DATABASE` | `tasks2000` | Base utilizada por el servicio de datos. |
| `CORS_ORIGINS` | `http://localhost:3000` | Orígenes web permitidos, separados por comas. |
| `APPOINTMENT_TIME_ZONE` | Sin valor | Zona IANA para interpretar citas nuevas. |

Las variables pueden indicarse en el entorno o en `.env`. Si necesitas crear
este último, puedes partir de `.env.example` **solo si no existe ya** y añadir
la zona. Al cambiar la configuración, vuelve a ejecutar `docker compose up -d`
con los valores deseados para recrear el servicio cuando corresponda.

Los puertos configurables son los del anfitrión; los puertos internos siguen
siendo `8000` para la API y `27017` para MongoDB. Para conectar un cliente web
o una herramienta local, usa los puertos publicados que muestre `docker compose ps`.

## Detención y datos

```bash
docker compose stop
```

Este comando detiene los servicios sin borrar sus datos. El volumen
`mongodb_data` conserva la base; **no uses `down --volumes` para una detención
ordinaria**, ya que eliminaría el volumen. Antes de cualquier limpieza,
identifica la instancia, la base y los datos afectados y confirma que se pueden
eliminar.

La configuración proporcionada publica la API y MongoDB solo en localhost, sin
autenticación; es para desarrollo local y no es una configuración segura de
producción.

## Documentación relacionada

- [Servicio de datos y ejemplos de API](../../backend/data-service/README.md).
- [Inicialización del cliente Flutter](../../clients/flutter/README.md).
- [Guía de desarrollo](../../../docs/guides/development.md) y
  [guía de pruebas](../../../docs/guides/testing.md).
