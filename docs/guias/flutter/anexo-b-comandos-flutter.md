# Anexo B. Guía resumida de comandos Flutter

Esta referencia reúne comandos habituales de la herramienta de línea de comandos `flutter`. Complementa los ejemplos de la guía: no es necesario ejecutarlos todos para seguirla.

## Antes de empezar

Abre una terminal y comprueba que Flutter está disponible:

```bash
flutter --version
```

Los comandos que trabajan sobre una aplicación deben ejecutarse desde la **raíz de su proyecto**, la carpeta que contiene `pubspec.yaml`, salvo que se indique lo contrario. Por ejemplo, después de crear `mi_aplicacion`, entra en ella con `cd mi_aplicacion`.

Los nombres entre ángulos, como `<paquete>` o `<id>`, son marcadores: sustitúyelos por el valor correspondiente, sin escribir los signos `<` y `>`. Las opciones y destinos disponibles dependen de la versión de Flutter y de las herramientas instaladas.

## 1. Comprobación del entorno

| Comando | Utilidad |
| --- | --- |
| `flutter --version` | Muestra las versiones instaladas de Flutter y Dart. |
| `flutter doctor` | Comprueba Flutter y las herramientas de los destinos soportados. |
| `flutter doctor -v` | Muestra información más detallada para diagnosticar problemas. |
| `flutter devices` | Enumera los dispositivos y navegadores detectados para ejecución. |
| `flutter emulators` | Enumera los emuladores disponibles. |

No todos los avisos de `flutter doctor` impiden trabajar: revisa cuáles afectan a la plataforma que quieres utilizar. La configuración de Android se aborda en el capítulo 11.

## 2. Crear y ejecutar una aplicación

### Crear un proyecto

Ejecuta el siguiente comando desde la **carpeta contenedora** en la que quieras crear el proyecto:

```bash
flutter create mi_aplicacion
```

Se crea una carpeta `mi_aplicacion` con el proyecto inicial. Entra en ella antes de ejecutar los comandos siguientes:

```bash
cd mi_aplicacion
```

### Ejecutar

```bash
flutter run
```

Ejecuta la aplicación en un dispositivo disponible; si hay varios, Flutter puede pedirte que selecciones uno. Para elegir Chrome:

```bash
flutter run -d chrome
```

Para otro dispositivo, consulta su identificador con `flutter devices` y usa:

```bash
flutter run -d <id>
```

Mientras `flutter run` está activo, sigue las indicaciones de la terminal. Normalmente están disponibles:

| Tecla | Acción |
| --- | --- |
| `r` | Solicitar una recarga en caliente (*hot reload*). |
| `R` | Solicitar un reinicio en caliente (*hot restart*), que restablece el estado de Dart. |
| `q` | Finalizar la sesión de ejecución. |

Estas teclas se introducen en la terminal que ejecuta `flutter run`, no en el código. No todos los cambios pueden aplicarse mediante recarga en caliente; en ocasiones será necesario reiniciar la aplicación.

### Iniciar un emulador

Si ya has instalado y configurado un emulador Android, consulta su identificador con `flutter emulators` y ejecútalo con:

```bash
flutter emulators --launch <id>
```

Por ejemplo, si `flutter emulators` muestra el identificador `flutter_emulator`, inicia ese emulador con:

```bash
flutter emulators --launch flutter_emulator
```

Este comando **solo inicia el emulador**: no instala ni ejecuta la aplicación. Espera a que Android termine de arrancar y, desde la raíz del proyecto, comprueba que Flutter lo detecta:

```bash
flutter devices
```

Después ejecuta la aplicación utilizando el identificador de dispositivo que aparezca en esa lista:

```bash
flutter run -d <id-del-dispositivo>
```

Por ejemplo, si el dispositivo aparece como `emulator-5554`, utiliza `flutter run -d emulator-5554`. Este identificador puede ser distinto del nombre usado con `flutter emulators --launch`.

Como alternativa, selecciona el emulador en la barra de estado de VS Code y pulsa `F5`. La primera compilación Android puede tardar varios minutos. Si el dispositivo no aparece, espera a que termine de arrancar y revisa `flutter doctor -v`.

Estos comandos no instalan por sí solos el SDK de Android ni crean un dispositivo virtual.

## 3. Dependencias

| Comando | Utilidad |
| --- | --- |
| `flutter pub get` | Resuelve y obtiene las dependencias declaradas en `pubspec.yaml`. |
| `flutter pub add <paquete>` | Añade una dependencia al proyecto y resuelve las dependencias. |
| `flutter pub remove <paquete>` | Retira una dependencia declarada y vuelve a resolverlas. |
| `flutter pub outdated` | Informa sobre versiones disponibles de las dependencias. |

Por ejemplo:

```bash
flutter pub add http
```

El comando modifica `pubspec.yaml` y puede actualizar `pubspec.lock`. Revisa esos cambios y los requisitos de compatibilidad. Si la aplicación está en ejecución, reiníciala por completo tras añadir una dependencia.

## 4. Análisis, formato y pruebas

```bash
flutter analyze
```

Analiza el proyecto e informa de errores, advertencias y recomendaciones configuradas.

```bash
dart format lib test
```

Formatea los archivos Dart de `lib/` y `test/`. **Este comando modifica los archivos**; revisa los cambios antes de incorporarlos. `dart` es una herramienta del SDK de Dart incluido con Flutter, aunque puede necesitar configuración de `PATH` para invocarse directamente.

```bash
flutter test
```

Ejecuta las pruebas del proyecto. Para ejecutar un archivo concreto:

```bash
flutter test test/nombre_del_test.dart
```

Sustituye la ruta por la de una prueba existente. El capítulo 10 desarrollará las pruebas con ejemplos.

## 5. Compilación

Estos comandos generan artefactos para distribución; no sustituyen las pruebas en los destinos correspondientes.

| Comando | Resultado habitual |
| --- | --- |
| `flutter build web` | Compila la versión web en `build/web/`. |
| `flutter build apk` | Genera un APK Android, normalmente en `build/app/outputs/flutter-apk/`. |
| `flutter build appbundle` | Genera un Android App Bundle, normalmente en `build/app/outputs/bundle/release/`. |

La compilación Android requiere configurar por separado el SDK y las herramientas Android. La firma y la publicación tienen requisitos adicionales; generar un archivo no equivale a publicarlo. El capítulo 11 abordará estos pasos.

Para opciones concretas, consulta `flutter build web --help`, `flutter build apk --help` o `flutter build appbundle --help`.

## 6. Mantenimiento y ayuda

```bash
flutter clean
```

Elimina archivos generados del proyecto, incluidos `build/` y `.dart_tool/`, que Flutter puede volver a generar. Úsalo cuando sea necesario diagnosticar o reconstruir; la siguiente compilación puede tardar más. No lo confundas con una operación de limpieza de archivos personales.

```bash
flutter upgrade
```

Actualiza el SDK de Flutter dentro del canal configurado. **Cambia la instalación del SDK** y puede afectar a la compatibilidad de proyectos: comprueba antes los requisitos y las versiones utilizadas por tu equipo.

Para consultar la ayuda disponible:

```bash
flutter --help
```

```bash
flutter help run
```

También puedes añadir `--help` a un comando, por ejemplo `flutter test --help`. La ayuda de la versión instalada es la referencia más directa para conocer sus opciones.

## Referencias

- [Referencia oficial de la línea de comandos de Flutter](https://docs.flutter.dev/reference/flutter-cli).
- [Herramienta de línea de comandos de Dart](https://dart.dev/tools/dart-tool).
- [Índice de la guía y recursos](README.md).
