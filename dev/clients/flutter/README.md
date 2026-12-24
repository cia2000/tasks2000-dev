# Cliente Flutter de Tasks2000

Cliente para **web y Android** que se comunica por HTTP con el servicio de
datos Tasks2000. La versión actual implementa los recorridos de tareas del
ciclo 1: crear y consultar tareas pendientes, clasificarlas en la matriz de
importancia y urgencia, y marcarlas como completadas. El incremento C2
permite consultar, crear y editar objetivos, consultar y crear
citas pendientes y asociar objetivos a tareas y citas.

La [guía de arquitectura del cliente](modelo-arquitectonico-software.md)
describe sus componentes y el flujo de datos en el código fuente.

El promotor ha cerrado el ciclo 2 para esta actividad, aceptando expresamente
las limitaciones recogidas en el
[acta de cierre](../../../proc/ciclos/ciclo-2/acta-cierre.md). Entre ellas,
algunos casos de prueba siguen parciales y la representatividad de la evaluación
de uso no está acreditada. El ciclo 2 es opcional para el alumnado; cada grupo
debe comprobar y documentar su propia implementación.


## Requisitos

- Flutter instalado y disponible en `PATH`. El proyecto se generó con Flutter
  3.50.2 y requiere Dart compatible con `^3.14.2`, según `pubspec.yaml`.
- Chrome para ejecutar la versión web. Para Android, el SDK de Android y un
  emulador configurado o un dispositivo físico.
- El [servicio de datos](../../backend/data-service/README.md) y MongoDB en
  ejecución. El cliente necesita conexión con la API; no incluye funcionamiento
  autónomo sin conexión.

Comprueba el entorno y los dispositivos:

```bash
flutter --version
flutter doctor
flutter devices
```

Los comandos siguientes se ejecutan desde `dev/clients/flutter/` y utilizan
sintaxis de Bash para Linux o macOS.

## Inicialización

1. **Arranca la API y MongoDB.** Por ejemplo, con Docker Compose:

   ```bash
   APPOINTMENT_TIME_ZONE=Europe/Madrid \
     docker compose -f ../../deploy/compose/compose.yaml up --build -d
   ```

   La API se publica por defecto en `http://127.0.0.1:8000`. Puedes comprobar
   que MongoDB está disponible en
   [`http://127.0.0.1:8000/health/ready`](http://127.0.0.1:8000/health/ready):
   debe responder `{"status":"ok"}`. Ajusta el puerto si has configurado
   `API_PORT`. El cliente consulta la zona configurada en la API para crear
   citas y muestra cada cita en su zona original.

2. **Instala las dependencias del cliente:**

   ```bash
   flutter pub get
   ```

3. **Ejecuta el cliente** en web o Android siguiendo una de las opciones
   siguientes.

Compose conserva los datos en un volumen. Las tareas anteriores sin tipo no
aparecen en el servicio actual, que no incluye migración; no limpies una base o
volumen sin identificar antes su contenido y confirmar qué datos se pueden
eliminar.

## Ejecutar en web

Con la API de Compose en su puerto predeterminado:

```bash
flutter run -d chrome --web-port 3000 \
  --dart-define=API_BASE_URL=http://localhost:8000
```

Si ejecutas la API localmente en otro puerto, por ejemplo `9010`, sustituye la
dirección:

```bash
flutter run -d chrome --web-port 3000 \
  --dart-define=API_BASE_URL=http://localhost:9010
```

El cliente usa `http://localhost:8000` por defecto si se omite `API_BASE_URL`.
El valor de `--dart-define` se fija al arrancar: detén y vuelve a ejecutar
Flutter para cambiarlo; el *hot reload* no basta.

La API permite por defecto el origen web `http://localhost:3000`. Si la página
se sirve desde otro origen, configura `CORS_ORIGINS` en la API con el origen
exacto y reinicia el servicio. `localhost` y `127.0.0.1` son orígenes distintos.

## Ejecutar en Android

Arranca un emulador y obtén su identificador con `flutter devices`. Para un
emulador Android estándar y la API de Compose en el puerto `8000`:

```bash
flutter run -d <id-del-emulador> \
  --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Sustituye `<id-del-emulador>`, incluidos los signos `< >`. En el emulador,
`10.0.2.2` apunta al ordenador anfitrión; `localhost` apunta al propio
emulador. Ajusta el puerto al de la API.

El proyecto permite HTTP sin cifrar **solo en compilaciones de depuración**.
Un dispositivo físico no puede acceder a una API publicada únicamente en
`127.0.0.1` del ordenador: necesita una dirección alcanzable y una configuración
de red apropiada. La API de desarrollo no incluye autenticación; no la expongas
a redes no confiables.

## Comprobación y pruebas

Con el cliente conectado a la API, crea una tarea de prueba, comprueba que
aparece entre las pendientes, clasifícala y márcala como completada. Al
completarla deja de aparecer en pendientes. Estas operaciones modifican la base
configurada en el servicio.

Para analizar el código y ejecutar las pruebas del cliente:

```bash
flutter analyze
flutter test
```

La batería habitual utiliza HTTP simulado; las pruebas adicionales con API y
MongoDB reales requieren configuración aislada explícita y se omiten en la
ejecución habitual. Las pruebas simuladas no sustituyen una comprobación con el
servicio real. Consulta la [guía de pruebas](../../../docs/guides/testing.md)
y la [matriz del ciclo 2](../../../proc/ciclos/ciclo-2/verificacion/matriz-cobertura.md)
para los detalles y límites.

## Si no conecta

- Comprueba `/health/ready`, el puerto de la API y el valor de `API_BASE_URL`.
- En web, revisa el origen de la página y `CORS_ORIGINS`; reinicia la API tras
  cambiar su configuración.
- En el emulador Android, usa `10.0.2.2` en lugar de `localhost`.
- Si cambias `--dart-define`, detén y vuelve a arrancar el cliente.
- Si `/health/live` responde pero `/health/ready` devuelve `503`, comprueba
  MongoDB y la configuración `MONGODB_URI` del servicio.

Para otras formas de ejecución, incluida la configuración en PyCharm, consulta la
[guía de desarrollo](../../../docs/guides/development.md).
