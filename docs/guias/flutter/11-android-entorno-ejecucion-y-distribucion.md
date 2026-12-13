# 11. Android: entorno, ejecución y distribución

En este capítulo prepararemos el entorno Android, ejecutaremos una aplicación Flutter en un emulador y, si disponemos de uno, en un dispositivo físico. También generaremos un APK de prueba y conoceremos los pasos necesarios para una distribución de producción.

## 11.1. Objetivos y requisitos

Al finalizar podrás:

- Distinguir el SDK de Flutter del SDK de Android.
- Configurar las herramientas Android y comprobarlas con Flutter.
- Crear y arrancar un emulador y ejecutar una aplicación en él.
- Conectar un dispositivo físico para desarrollo, si dispones de uno.
- Generar un APK de prueba y distinguirlo de una versión firmada para distribución.

Necesitas Flutter y VS Code configurados como en el capítulo 2, conexión a Internet y espacio libre para el SDK, las imágenes del emulador y las compilaciones. El emulador también requiere recursos de memoria y, normalmente, aceleración por virtualización. Los nombres de menús pueden variar entre versiones de Android Studio.

Usaremos como ejemplo el proyecto `calidad_ejemplo` del capítulo 10, aunque puedes utilizar otro proyecto Flutter que incluya soporte Android.

## 11.2. Herramientas y responsabilidades

| Componente | Función |
| --- | --- |
| Flutter SDK | Proporciona Flutter, Dart y herramientas para desarrollar y compilar aplicaciones Flutter. |
| Android SDK | Proporciona plataformas y herramientas necesarias para compilar y trabajar con Android. Se instala por separado del SDK de Flutter. |
| Android Studio | IDE que facilita la instalación del SDK de Android y la gestión de dispositivos virtuales. |
| Android Emulator | Ejecuta un dispositivo Android virtual en el equipo de desarrollo. |
| VS Code | Editor principal de la guía; permite seleccionar el dispositivo y ejecutar o depurar la aplicación. |

Android Studio no es estrictamente imprescindible: las herramientas Android también pueden gestionarse desde la línea de comandos. Aquí utilizaremos Android Studio por comodidad. Una vez configurado el emulador, puedes trabajar desde VS Code sin mantener Android Studio abierto.

## 11.3. Instalar el SDK y las herramientas Android

Si ya tienes el entorno Android configurado y tus aplicaciones se ejecutan en el emulador, puedes pasar a la comprobación de la sección 11.4.

1. Descarga e instala [Android Studio](https://developer.android.com/studio) siguiendo las instrucciones de tu sistema operativo.
2. Abre Android Studio y completa su asistente inicial.
3. Abre **SDK Manager**: desde la pantalla de bienvenida suele estar en **More Actions**, y con un proyecto abierto en **Tools > SDK Manager**.
4. En **SDK Platforms**, instala una plataforma Android compatible con los requisitos actuales de Flutter y de tu proyecto.
5. En **SDK Tools**, comprueba e instala los componentes indicados por la [guía oficial de Flutter para Android](https://docs.flutter.dev/platform-integration/android/setup), entre ellos **Android SDK Platform-Tools**, **Android SDK Command-line Tools**, **Android SDK Build-Tools** y **Android Emulator**. La guía oficial también detalla cuándo instalar otras herramientas, como CMake o NDK.
6. Aplica los cambios y espera a que terminen las descargas.

En Linux, Windows o macOS pueden existir requisitos adicionales específicos del sistema. Consulta la documentación oficial antes de resolverlos: la ubicación del SDK, los paquetes y las opciones de virtualización dependen del equipo.

## 11.4. Licencias y diagnóstico

En una terminal ejecuta:

```bash
flutter doctor
```

Revisa especialmente **Android toolchain** y sigue los pasos que indique el diagnóstico. Para revisar las licencias del SDK Android:

```bash
flutter doctor --android-licenses
```

Lee las condiciones y acepta las licencias necesarias si estás de acuerdo. Después vuelve a ejecutar `flutter doctor`.

**Resultado esperado:** la sección Android toolchain no muestra problemas que impidan compilar y ejecutar en Android. Si Flutter no encuentra el SDK o faltan herramientas de línea de comandos, revisa su instalación y los mensajes concretos del diagnóstico. Los avisos de otros destinos no tienen por qué impedir el trabajo con Android.

## 11.5. Crear y arrancar un emulador

Un **AVD** (*Android Virtual Device*) es la configuración de un dispositivo virtual. Para crearlo:

1. Abre **Device Manager** en Android Studio. Puede aparecer como **Virtual Device Manager** en la pantalla de bienvenida.
2. Selecciona la opción para crear un dispositivo virtual.
3. Elige un perfil de teléfono y continúa.
4. Selecciona y, si es necesario, descarga una imagen de Android compatible con la arquitectura de tu equipo.
5. Revisa la configuración y finaliza la creación.
6. Inicia el dispositivo desde Device Manager y espera a que Android termine de arrancar.

Para comprobar los emuladores configurados también puedes ejecutar:

```bash
flutter emulators
```

Para iniciar uno por su identificador:

```bash
flutter emulators --launch <id-del-emulador>
```

Por ejemplo, si el identificador de la lista es `flutter_emulator`, utiliza `flutter emulators --launch flutter_emulator`.

**Iniciar el emulador no inicia la aplicación.** Una vez arrancado Android, ejecuta:

```bash
flutter devices
```

El dispositivo debería aparecer con un identificador propio, por ejemplo `emulator-5554`. Este identificador puede ser distinto del nombre de la configuración AVD.

Si el emulador es lento o no arranca, revisa la [configuración de aceleración del emulador](https://developer.android.com/studio/run/emulator-acceleration) y los requisitos de virtualización de tu sistema. No cambies ajustes de firmware o seguridad sin comprobar antes sus implicaciones.

## 11.6. Ejecutar desde VS Code o la terminal

Abre en VS Code la carpeta del proyecto `calidad_ejemplo`, donde está `pubspec.yaml`.

### Desde VS Code

1. Comprueba que el emulador ha terminado de arrancar.
2. Selecciónalo en la barra de estado de VS Code.
3. Abre `lib/main.dart` y selecciona **Run > Start Debugging**, o pulsa `F5`.
4. Espera a que se compile, instale y abra la aplicación.

### Desde la terminal

Desde la raíz del proyecto:

```bash
flutter devices
```

Utiliza el identificador que aparezca para el dispositivo Android:

```bash
flutter run -d <id-del-dispositivo>
```

Por ejemplo, si la lista muestra `emulator-5554`:

```bash
flutter run -d emulator-5554
```

**Resultado esperado:** la aplicación se instala y aparece en el emulador. En `calidad_ejemplo`, el contador debe responder a **Incrementar** y **Reiniciar** como lo hacía en Chrome. La primera compilación Android puede tardar varios minutos y descargar componentes adicionales.

Durante una sesión iniciada con `flutter run`, la terminal indica las opciones disponibles; normalmente `r` solicita una recarga en caliente, `R` un reinicio en caliente y `q` detiene la sesión. Desde VS Code puedes utilizar los controles de depuración.

## 11.7. Ejecutar en un dispositivo físico

Si tienes un dispositivo Android disponible:

1. Activa las **opciones de desarrollador** y la **depuración USB** siguiendo las instrucciones del fabricante y de la [documentación Android](https://developer.android.com/studio/debug/dev-options).
2. Conecta el dispositivo al equipo mediante un cable adecuado para transferencia de datos.
3. Desbloquéalo y acepta la solicitud de autorización de depuración si aparece.
4. En Windows, instala el controlador USB del fabricante si es necesario. Otros sistemas pueden requerir configuración de permisos.
5. Ejecuta `flutter devices` y selecciona el identificador del dispositivo.
6. Ejecuta `flutter run -d <id-del-dispositivo>` desde la raíz del proyecto, o selecciónalo en VS Code y pulsa `F5`.

**Resultado esperado:** la aplicación se instala y abre en el dispositivo. Prueba la interfaz, el desplazamiento y la interacción táctil. Cuando termines, puedes desactivar la depuración USB si ya no la necesitas.

Un emulador facilita pruebas repetibles, pero no reproduce perfectamente todos los dispositivos, sensores, condiciones de red o características de rendimiento. Siempre que sea posible, combina las pruebas virtuales con pruebas en dispositivos físicos.

## 11.8. Generar e instalar un APK de prueba

Un **APK** es un paquete instalable en Android. Para generar una versión de depuración destinada a pruebas, ejecuta desde la raíz del proyecto:

```bash
flutter build apk --debug
```

**Resultado esperado:** Flutter indica que ha generado el APK. Habitualmente se encuentra en:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

La ruta exacta se muestra en la salida del comando. Este APK de depuración es para desarrollo y pruebas; no es la versión adecuada para publicar.

Con un dispositivo o emulador Android conectado y detectado, puedes instalar ese archivo con la herramienta `adb` del Android SDK:

```bash
adb -s <id-del-dispositivo> install -r build/app/outputs/flutter-apk/app-debug.apk
```

Sustituye el identificador por el mostrado en `flutter devices` o `adb devices`. La opción `-r` solicita reinstalar conservando los datos cuando Android lo permita; la instalación puede fallar si ya existe una aplicación con el mismo identificador firmada con otra clave. Si `adb` no se reconoce, localízalo en `platform-tools` del SDK de Android o configura su ruta.

Después abre la aplicación desde el dispositivo. No desinstales una aplicación existente para resolver un conflicto sin tener en cuenta que podrías perder sus datos.

## 11.9. Preparar una versión de producción

Para una distribución real hay que revisar, entre otros aspectos:

- **Identidad:** elegir y mantener un identificador de aplicación apropiado.
- **Versión:** configurar la versión y el número de compilación.
- **Firma:** crear y proteger las claves y configurar la firma de la versión de producción.
- **Calidad y privacidad:** probar la aplicación, revisar permisos, datos tratados y requisitos de distribución.
- **Destino:** elegir el formato y seguir los requisitos de la tienda o del canal de distribución.

Un **Android App Bundle** (`.aab`) es el formato utilizado habitualmente para distribuir aplicaciones a través de Google Play; no se instala directamente como un APK. El comando de compilación es:

```bash
flutter build appbundle
```

**Antes de distribuir el resultado**, configura y verifica la firma de producción siguiendo la [guía oficial de Flutter para Android](https://docs.flutter.dev/deployment/android). La configuración generada para desarrollo no debe considerarse una firma de producción válida. No subas el almacén de claves, sus contraseñas ni otros secretos al repositorio; su pérdida o exposición puede comprometer futuras actualizaciones.

La salida habitual del bundle se encuentra en `build/app/outputs/bundle/release/`, aunque debes consultar la ruta indicada por el comando. Los requisitos de publicación pueden cambiar; verifica siempre los del canal de distribución en el momento de publicar.

## 11.10. Problemas frecuentes

| Problema | Qué comprobar |
| --- | --- |
| Flutter no encuentra el Android SDK o faltan herramientas. | Revisa `flutter doctor -v`, SDK Manager y la ubicación del SDK. |
| Hay licencias pendientes. | Ejecuta `flutter doctor --android-licenses`, revisa las condiciones y vuelve a comprobar con `flutter doctor`. |
| El emulador aparece en `flutter emulators`, pero no en `flutter devices`. | Inícialo, espera a que Android termine de arrancar y vuelve a ejecutar `flutter devices`. |
| El dispositivo físico no aparece. | Revisa el cable, la depuración USB, la autorización en el dispositivo y los controladores o permisos del sistema. |
| La compilación inicial falla. | Lee el error completo; comprueba conexión, espacio libre y las versiones o componentes requeridos por el proyecto. |
| El APK no se instala. | Comprueba el dispositivo, la ruta y el mensaje de `adb`; puede existir un conflicto de firma con una instalación previa. |

## 11.11. Comprobación final

- [ ] `flutter doctor` no muestra problemas Android que impidan trabajar.
- [ ] Has ejecutado la aplicación en un emulador o dispositivo Android.
- [ ] Has comprobado las acciones principales de la aplicación.
- [ ] Has generado un APK de depuración y localizado su ruta.
- [ ] Distingues un APK de prueba de un bundle firmado para distribución.
- [ ] Has anotado las comprobaciones pendientes en dispositivos físicos o condiciones no disponibles.

En el capítulo 12 recopilaremos recursos y pautas de solución de problemas.

**Referencias:** [configurar Android para Flutter](https://docs.flutter.dev/platform-integration/android/setup), [gestionar dispositivos virtuales](https://developer.android.com/studio/run/managing-avds) y [distribuir una aplicación Android](https://docs.flutter.dev/deployment/android).

[Volver al índice](README.md)
