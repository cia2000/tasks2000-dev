# Desarrollo de Tasks2000

Este directorio reúne la implementación de referencia y su configuración de
desarrollo. El servicio de datos proporciona una API HTTP para tareas, citas y
objetivos. El cliente Flutter de referencia implementa los recorridos de tareas
del ciclo 1 y los seleccionados del ciclo 2: citas pendientes, objetivos de un
nivel y asociaciones opcionales entre objetivos y tareas o citas.

Los ciclos se han cerrado por decisión del promotor con los límites recogidos
en sus actas; los detalles del ciclo 2 están en
[`proc/ciclos/ciclo-2/acta-cierre.md`](../proc/ciclos/ciclo-2/acta-cierre.md).
La implementación no incluye la clasificación automática ni el MVP completo.

## Contenido

| Directorio | Contenido |
|---|---|
| [`backend/data-service/`](backend/data-service/README.md) | API Python/FastAPI, acceso a MongoDB, pruebas y ejemplos de sus puntos de entrada. |
| [`clients/flutter/`](clients/flutter/README.md) | Cliente Flutter para web y Android, con sus instrucciones de inicialización y pruebas. |
| [`deploy/compose/`](deploy/compose/README.md) | Configuración Docker Compose para el servicio de datos y MongoDB. El cliente se ejecuta por separado. |

El modelo arquitectónico de referencia está en
[`proc/architecture/`](../proc/architecture/modelo-arquitectonico.md). Las
guías de `docs/` y los README de implementación son material de apoyo.

## Requisitos

- Docker y Docker Compose con el motor arrancado, para ejecutar la API y MongoDB
  mediante el procedimiento rápido.
- Flutter disponible en `PATH`, con Dart compatible con `^3.14.2`. El cliente se
  generó con Flutter 3.50.2. Ejecuta `flutter doctor` para revisar el entorno.
- Chrome para el cliente web; para Android, además, el SDK de Android y un
  emulador configurado o un dispositivo físico.
- Python 3.11 o posterior si se quiere ejecutar o probar la API fuera de Docker.

Los comandos de esta página utilizan Bash en Linux o macOS. Cada bloque indica
desde qué directorio se ejecuta; en Windows hay que adaptar rutas y sintaxis.

## Inicio rápido: servicio y cliente web

### 1. Arrancar el servicio de datos

Desde **`dev/`**, inicia la API y MongoDB con Compose:

```bash
APPOINTMENT_TIME_ZONE=Europe/Madrid \
  docker compose -f deploy/compose/compose.yaml up --build -d
```

`Europe/Madrid` es un ejemplo de zona IANA para interpretar citas nuevas; usa
la zona apropiada para tu entorno. Si la zona falta o es inválida, la creación
de citas y la consulta de configuración devuelven un error `503`, aunque las
operaciones de tareas no dependen de ella.

Comprueba el estado y los puertos:

```bash
docker compose -f deploy/compose/compose.yaml ps
```

Con los valores predeterminados, la API se publica en
`http://127.0.0.1:8000` y MongoDB en `127.0.0.1:27017`. Comprueba
[`/health/ready`](http://127.0.0.1:8000/health/ready): debe responder
`{"status":"ok"}` cuando la API pueda conectar con MongoDB. Las rutas y
ejemplos de peticiones están en la [guía del servicio](backend/data-service/README.md)
y en [`/docs`](http://127.0.0.1:8000/docs).

Si un archivo `.env` o variables de entorno modifican `API_PORT` o
`MONGODB_PORT`, utiliza los puertos publicados que muestre Compose.

### 2. Inicializar y ejecutar Flutter

En otra terminal, desde **`dev/clients/flutter/`**:

```bash
flutter pub get
flutter run -d chrome --web-port 3000 \
  --dart-define=API_BASE_URL=http://localhost:8000
```

La dirección del ejemplo corresponde al puerto predeterminado de la API de
Compose. Si el puerto publicado es otro, cambia `API_BASE_URL`. El cliente usa
`http://localhost:8000` por defecto si se omite esa opción. Para cambiar el
valor, detén y vuelve a arrancar Flutter; el *hot reload* no lo actualiza.

La API permite por defecto el origen web `http://localhost:3000`. Si sirves el
cliente desde otro origen, configura `CORS_ORIGINS` con el origen exacto y
reinicia la API. `localhost` y `127.0.0.1` no son el mismo origen.

### 3. Comprobar el recorrido

En el cliente, crea una tarea de prueba, comprueba que aparece en pendientes,
clasifícala y márcala como completada. Estas acciones modifican la base de
datos configurada en el servicio.

Para detener los contenedores **sin borrar datos**, desde `dev/`:

```bash
docker compose -f deploy/compose/compose.yaml stop
```

## Cliente Android

Desde `dev/clients/flutter/`, consulta `flutter devices` y selecciona un
emulador. Para el emulador Android estándar y la API de Compose en `8000`:

```bash
flutter run -d <id-del-emulador> \
  --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Sustituye el identificador, incluidos los signos `< >`. `10.0.2.2` apunta al
anfitrión desde el emulador; `localhost` apunta al propio emulador. Los detalles
para dispositivos físicos y la limitación de HTTP en depuración se describen en
el [README del cliente](clients/flutter/README.md).

## Pruebas y desarrollo

Desde `dev/clients/flutter/`:

```bash
flutter analyze
flutter test
```

La batería habitual del cliente utiliza HTTP simulado; las pruebas adicionales
con servicio real requieren configuración aislada explícita y se omiten en la
ejecución habitual. Las pruebas del servicio y las instrucciones para usar un
MongoDB de pruebas aislado están en la
[guía de pruebas](../docs/guides/testing.md); las pruebas de integración
omitidas por falta de `TEST_MONGODB_URI` no deben contarse como superadas.

Para ejecutar la API directamente con Python, depurarla, configurar PyCharm o
resolver problemas de red y CORS, consulta la
[guía de desarrollo](../docs/guides/development.md).

## Datos y seguridad

- MongoDB guarda sus datos en un volumen persistente: arrancar o detener Compose
  no vacía la base. No uses `down --volumes` para una detención ordinaria.
- El servicio actual crea tareas `ANYTIME`; las tareas antiguas sin tipo no
  aparecen en sus consultas y no se incluye migración. Antes de limpiar una
  base o volumen, identifica la instancia y su contenido y confirma qué datos
  se pueden eliminar.
- La configuración de Compose publica la API y MongoDB solo en localhost, sin
  autenticación. Es para desarrollo local, no para exponer datos privados o usar
  en producción.
