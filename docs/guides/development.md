# Puesta en marcha y desarrollo local

Esta guía permite ejecutar el prototipo del ciclo 1 y modificar sus fuentes. La
evaluación de uso se ha cerrado como satisfactoria según el promotor y su equipo,
con las [limitaciones registradas](../../proc/ciclos/ciclo-1/evaluacion/resultados.md).
El ciclo 1 se ha [cerrado por decisión del promotor](../../proc/ciclos/ciclo-1/acta-cierre.md),
aceptando que la representatividad del equipo evaluador no está acreditada. La
decisión anterior de cierre excepcional fue [revocada](../../proc/ciclos/ciclo-1/cierre.md).

**Los comandos son para Linux o macOS y deben ejecutarse desde el directorio
indicado en cada sección.** En Windows utiliza un entorno compatible con esos
comandos o adapta las rutas y la sintaxis de variables de entorno.

## 1. Requisitos

- Docker y Docker Compose, con el motor Docker arrancado.
- Python 3.11 o posterior, con soporte para `venv` y `pip`.
- Flutter: el cliente se generó con Flutter 3.50.2 y Dart 3.14.2. Comprueba el
  entorno con `flutter doctor`; el proyecto requiere Dart 3.14.2 o compatible.
- Chrome para la prueba web. Para Android, además, el SDK de Android y un
  emulador configurado o un dispositivo físico.
- Opcionalmente, PyCharm con soporte de Python y Flutter/Dart, y MongoDB Compass.

Comprueba también que los puertos elegidos no estén ocupados por otras
aplicaciones. Todas las rutas de esta guía son relativas a la raíz del
repositorio `tasks2000/`, donde está el `README.md` principal.

## 2. Elegir cómo ejecutar la API

Ambas opciones utilizan la misma implementación y MongoDB en Docker:

| Opción | API | MongoDB | Cuándo usarla |
|---|---|---|---|
| **A. Compose** | Contenedor, en el puerto anfitrión `8000` por defecto | Contenedor, en `27017` por defecto | Arrancar y probar el conjunto. |
| **B. Desarrollo** | Python o PyCharm, por ejemplo en `9010` | Contenedor, en `27017` por defecto | Editar y depurar la API directamente. |

El cliente Flutter corre fuera de Compose. **Elige una de las dos API y apunta
el cliente a su puerto.** Pueden coexistir en puertos distintos, pero evita
confundir qué versión estás probando. Los ejemplos usan los valores de Compose
sin un archivo `.env` local ni variables de entorno que los sobrescriban.

> **Conexión a MongoDB:** Compose publica por defecto `127.0.0.1:27017`
> y la API ejecutada fuera de Docker utiliza esa misma dirección por defecto.
> Si cambias el puerto anfitrión de MongoDB, configura `MONGODB_URI` en la
> API local para que apunte al nuevo puerto.

### A. Arrancar MongoDB y API con Compose

Desde la raíz del repositorio:

```bash
docker compose -f dev/deploy/compose/compose.yaml up --build -d
```

Consulta los puertos realmente publicados y el estado:

```bash
docker compose -f dev/deploy/compose/compose.yaml ps
```

Por defecto, abre `http://localhost:8000/docs`. Si has modificado `API_PORT`,
utiliza ese puerto. MongoDB Compass puede conectar con
`mongodb://localhost:27017`, o con el puerto anfitrión `MONGODB_PORT` configurado.
La base predeterminada es `tasks2000` y la colección es `tasks`; actualiza la
vista de Compass si no aparecen inmediatamente los cambios.

Después de modificar el código Python, vuelve a ejecutar `up --build -d` para
reconstruir y recrear la API. Editar fuentes locales no actualiza automáticamente
el código de la imagen ya construida.

### B. Ejecutar y depurar la API fuera de Docker

Desde la raíz, arranca solo MongoDB:

```bash
docker compose -f dev/deploy/compose/compose.yaml up -d mongodb
```

Si existe un contenedor de API que no quieras usar, puedes detener **solo ese
servicio** sin detener MongoDB:

```bash
docker compose -f dev/deploy/compose/compose.yaml stop data-service
```

En una terminal, entra en `dev/backend/data-service/` y prepara el entorno:

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -e '.[test]'
```

Desde ese mismo directorio, con MongoDB publicado en el puerto predeterminado
de Compose, inicia la API:

```bash
.venv/bin/python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 9010
```

Si cambiaste `MONGODB_PORT`, configura `MONGODB_URI` con el puerto anfitrión
efectivo. Por ejemplo, para `27097`:

```bash
MONGODB_URI=mongodb://127.0.0.1:27097 .venv/bin/python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 9010
```

`--reload` reinicia el proceso ante cambios en el código; para depurar paso a
paso en PyCharm se recomienda la configuración siguiente, sin `--reload`.
Detén la API de terminal con `Ctrl+C` antes de usar el mismo puerto en PyCharm.

#### Configuración en PyCharm

1. Abre `dev/backend/data-service/` como proyecto y selecciona
   `.venv/bin/python` como intérprete Python existente. Si no existe `.venv`,
   créalo e instala las dependencias con los comandos anteriores.
2. En **Run → Edit Configurations…**, añade una configuración **Python**:
   - **Module name:** `uvicorn` —selecciónalo en lugar de *Script path*.
   - **Parameters:** `app.main:app --host 127.0.0.1 --port 9010`.
   - **Working directory:** la ruta absoluta de `dev/backend/data-service/`.
   - **Python interpreter:** el intérprete `.venv/bin/python` del servicio.
   - **Environment variables:** no es necesario indicar `MONGODB_URI` si
     MongoDB usa el puerto predeterminado `27017`. Para un puerto diferente,
     añádela con la dirección correspondiente, por ejemplo
     `MONGODB_URI=mongodb://127.0.0.1:27097`.
3. Ejecuta con **Run** o usa **Debug** y coloca puntos de ruptura en el código.

Los nombres de los campos pueden variar entre versiones del IDE. Para usar
otra base de desarrollo añade `MONGODB_DATABASE`; su valor por defecto es
`tasks2000`. Evita usar el prefijo `tasks2000_test_` para bases de desarrollo,
porque está reservado para las bases exclusivas de pruebas de integración.

## 3. Comprobar la API

Sustituye `9010` por el puerto de la API que hayas iniciado. Desde un navegador:

- `http://localhost:9010/health/live`: comprueba que la API responde.
- `http://localhost:9010/health/ready`: comprueba además la conexión con MongoDB.
- `http://localhost:9010/docs`: documentación interactiva de FastAPI.

Las dos comprobaciones de salud deben devolver `{"status":"ok"}`. MongoDB
puede tardar unos segundos en estar listo. En `/docs` puedes probar las
operaciones de tareas: **las peticiones `POST` y `PATCH` modifican la base de
desarrollo**, por lo que debes utilizar datos de prueba. El contrato también se
publica en `/openapi.json`.

## 4. Arrancar el cliente Flutter

Desde `dev/clients/flutter/`, instala dependencias:

```bash
flutter pub get
```

### Web

Para una API local en `9010`:

```bash
flutter run -d chrome --web-port 3000 --dart-define=API_BASE_URL=http://localhost:9010
```

Para la API de Compose con su puerto predeterminado, cambia únicamente la
dirección de la API:

```bash
flutter run -d chrome --web-port 3000 --dart-define=API_BASE_URL=http://localhost:8000
```

Si usas otro puerto, sustitúyelo por el que aparezca en `docker compose … ps` o
en tu configuración de PyCharm. Sin `--dart-define`, el cliente usa por defecto
`http://localhost:8000`. La variable se llama **`API_BASE_URL`**, no `API_BASE`.
Para cambiar su valor, detén y vuelve a arrancar Flutter; hot reload no lo cambia.

#### Flutter desde PyCharm

Abre `dev/clients/flutter/`, instala las dependencias y selecciona Chrome como
dispositivo. En **Run → Edit Configurations…**, crea o edita una configuración
Flutter para `lib/main.dart`. En el campo de argumentos adicionales de Flutter
—su nombre puede variar según la versión— incluye, por ejemplo:

```text
--web-port=3000 --dart-define=API_BASE_URL=http://localhost:9010
```

Estos son argumentos de **Flutter**, no argumentos del programa Dart. Ejecuta
la configuración y reiníciala si cambias la dirección de la API.

### Android

Comprueba los dispositivos disponibles con `flutter devices`. Para el
emulador Android estándar, usando una API en el anfitrión en `9010`:

```bash
flutter run -d <id-del-emulador> --dart-define=API_BASE_URL=http://10.0.2.2:9010
```

Sustituye el identificador, incluidos los signos `< >`. `10.0.2.2` representa
la máquina anfitriona desde el emulador; `localhost` dentro del emulador apunta
al propio dispositivo. El proyecto permite HTTP sin cifrar **solo en
compilaciones de depuración**; no es una configuración de producción.

Un dispositivo físico no puede acceder a la API publicada únicamente en
`127.0.0.1` del ordenador. Requiere una dirección alcanzable, configurar
explícitamente el acceso por red y evaluar sus riesgos. No expongas una API
sin autenticación a redes no confiables.

## 5. CORS y resolución de problemas

La API autoriza por defecto el origen web `http://localhost:3000`. Un origen
incluye protocolo, nombre de host y puerto: `localhost` y `127.0.0.1`, o dos
puertos diferentes, **no son el mismo origen**. Fijar `--web-port 3000` evita
que Flutter elija un puerto distinto en cada arranque.

Si la página se sirve desde otro origen, indica el origen exacto en
`CORS_ORIGINS`, por ejemplo `http://localhost:3001`, y reinicia la API. Para la
API local configura la variable en PyCharm o en el entorno de la terminal;
para Compose, usa su archivo `.env` o las variables de entorno de Compose y
recrea el servicio. Se pueden indicar varios orígenes separados por comas.
No añadas una barra final al origen.

- **CORS en el navegador:** comprueba la dirección completa de la página
  Flutter, `CORS_ORIGINS`, `--web-port` y que reiniciaste la API tras cambiarlo.
- **`/health/live` funciona pero `/health/ready` devuelve 503:** comprueba
  que MongoDB está arrancado y que `MONGODB_URI` apunta al puerto correcto.
  Dentro de Compose la API usa `mongodb:27017`; fuera usa el puerto publicado
  en el anfitrión, no el nombre interno `mongodb`.
- **Error de conexión o ruta no encontrada:** comprueba que `API_BASE_URL`
  señala a la API correcta, revisa `compose ps` o la consola de PyCharm y
  reinicia Flutter tras cambiar `--dart-define`. Si modificaste el servicio
  en Compose, reconstruye la imagen.
- **Puerto ocupado:** elige otro puerto anfitrión y actualiza la dirección del
  cliente o `MONGODB_URI` según corresponda. No ejecutes dos procesos en el
  mismo puerto.

## 6. Puertos, datos y seguridad

Puedes copiar `dev/deploy/compose/.env.example` a `.env` en el mismo directorio
y ajustar `API_PORT`, `MONGODB_PORT`, `MONGODB_DATABASE` y `CORS_ORIGINS`.
Revisa primero si ya existe un `.env`: **no lo sobrescribas**. Compose también
puede recibir variables desde el entorno; comprueba el resultado con `compose ps`.

Los puertos del archivo Compose son **anfitrión:contenedor**: cambiar `API_PORT`
no cambia el `8000` interno; cambiar `MONGODB_PORT` no cambia el `27017` interno.
El cliente y MongoDB Compass usan los puertos anfitrión. La API dentro de
Compose sigue conectando a `mongodb:27017`.

Para detener Compose conservando el volumen:

```bash
docker compose -f dev/deploy/compose/compose.yaml down
```

**No añadas `--volumes` si quieres conservar los datos:** eliminaría el volumen
de MongoDB. La configuración proporcionada publica la API y MongoDB en
localhost sin autenticación; es exclusivamente para desarrollo local y no es
segura para producción. No subas `.env`, credenciales ni datos personales.

## 7. Modificar y probar el código

- API: `dev/backend/data-service/app/`; rutas en `api/`, reglas en `services/`
  y acceso a datos en `repositories/`.
- Cliente: `dev/clients/flutter/lib/`; interfaz, modelos, servicios HTTP y
  configuración están separados.
- Compose: `dev/deploy/compose/compose.yaml`.
- Modelo arquitectónico de referencia: `proc/architecture/`. El contrato de API
  y los resúmenes bajo `docs/api/` y `docs/architecture/` son auxiliares.
- Alcance y evidencias: `proc/ciclos/ciclo-1/`.

Tras modificar código, ejecuta las comprobaciones de la
[guía de pruebas](testing.md). Si modificas la API, actualiza el contrato
OpenAPI y comprueba la compatibilidad con el cliente. Registra las decisiones,
pruebas y resultados de tu versión; no des por realizada la evaluación de uso.
