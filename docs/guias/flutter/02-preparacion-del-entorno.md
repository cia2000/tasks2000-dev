# 2. Preparación del entorno de desarrollo

En este capítulo prepararás un entorno local para desarrollar con Flutter y ejecutar aplicaciones en Chrome. A diferencia de DartPad, trabajarás con herramientas instaladas en tu equipo.

## 2.1. Objetivos y requisitos

Al finalizar podrás:

- Instalar VS Code, la extensión de Flutter y el SDK de Flutter.
- Comprobar la instalación desde una terminal y desde VS Code.
- Identificar Chrome como dispositivo de ejecución web.
- Interpretar los avisos principales de `flutter doctor`.

Necesitas conexión a Internet, permisos para instalar programas y espacio libre para las herramientas y sus descargas. La descarga inicial puede tardar varios minutos. Las instrucciones cubren el recorrido general en Windows, macOS y Linux; consulta los requisitos específicos y las plataformas compatibles en la [documentación oficial de instalación](https://docs.flutter.dev/install/with-vs-code).

**No necesitas Android Studio ni un emulador para completar este capítulo.** Se configurarán en el capítulo 11.

## 2.2. Componentes del entorno

| Componente | Función |
| --- | --- |
| **VS Code** | Editor en el que escribiremos, ejecutaremos y depuraremos el código. |
| **Extensión de Flutter** | Añade integración de Flutter a VS Code e instala también la extensión de Dart. |
| **Flutter SDK** | Incluye las herramientas de Flutter y el SDK de Dart necesario para los proyectos Flutter. |
| **Chrome** | Navegador que utilizaremos como destino de ejecución web. |
| **Git y otras herramientas de sistema** | Dependencias que Flutter utiliza durante su instalación o funcionamiento. |

El **SDK** es el conjunto de herramientas de desarrollo. Instalar la extensión de VS Code no equivale por sí solo a instalar el SDK: comprobaremos ambos por separado.

## 2.3. Preparar las herramientas previas

### 1. Comprueba los requisitos de tu sistema

Abre la [guía oficial de instalación con VS Code](https://docs.flutter.dev/install/with-vs-code), selecciona tu sistema operativo y sigue su apartado de requisitos previos. En particular:

- **Windows:** instala Git para Windows si todavía no lo tienes.
- **macOS:** comprueba que dispones de Git; si es necesario, instala las herramientas de línea de comandos de Xcode siguiendo la guía oficial.
- **Linux:** instala Git y las demás dependencias indicadas para tu distribución en la guía oficial.

Puedes comprobar si Git está disponible abriendo una terminal y ejecutando:

```bash
git --version
```

**Resultado esperado:** se muestra una versión de Git. Si el comando no se reconoce, instala Git o revisa su disponibilidad en el `PATH` y abre una terminal nueva.

### 2. Instala VS Code y Chrome

1. Descarga e instala [Visual Studio Code](https://code.visualstudio.com/).
2. Descarga e instala [Google Chrome](https://www.google.com/chrome/) si aún no está disponible en tu equipo.
3. Abre ambos programas al menos una vez para comprobar que se inician.

Sigue las instrucciones del instalador correspondientes a tu sistema operativo. El soporte de navegadores puede variar; en esta guía usaremos Chrome para que los pasos de ejecución sean comunes.

## 2.4. Instalar la extensión y el SDK de Flutter

### 1. Instala la extensión

1. Abre VS Code.
2. Abre la vista **Extensions** o **Extensiones** desde la barra lateral.
3. Busca `Flutter` e instala la extensión oficial de Flutter.
4. Comprueba que también se ha instalado la extensión de Dart. La extensión de Flutter debería instalarla automáticamente.

### 2. Descarga el SDK desde VS Code

1. Abre la paleta de comandos con **View > Command Palette** o **Ver > Paleta de comandos**. También puedes usar `Ctrl+Shift+P` en Windows y Linux, o `Cmd+Shift+P` en macOS.
2. Busca y selecciona **Flutter: New Project**.
3. Si VS Code solicita localizar el SDK, selecciona **Download SDK**.
4. Elige una carpeta donde instalarlo y confirma la descarga con **Clone Flutter**. Utiliza una ubicación en la que tu usuario tenga permisos de escritura y que no sea la carpeta de un proyecto.
5. Cuando termine la descarga, selecciona **Add SDK to PATH** si se ofrece esa opción.
6. Cierra y vuelve a abrir las terminales y reinicia VS Code para que los cambios en el `PATH` puedan aplicarse.

Si ya tienes Flutter instalado, selecciona el SDK existente cuando VS Code lo solicite, en lugar de descargar otra copia. Una vez localizado o instalado, puedes cancelar el asistente de creación de proyecto: crearemos un proyecto en el capítulo 4.

El `PATH` es la lista de ubicaciones en las que el sistema busca comandos. Añadir a él la carpeta `bin` del SDK permite ejecutar `flutter` desde una terminal. Si VS Code no ofrece añadirlo automáticamente o el comando no se encuentra después de reiniciar, sigue las instrucciones oficiales para [añadir Flutter al PATH](https://docs.flutter.dev/install/add-to-path).

## 2.5. Comprobar Flutter y Chrome

Abre una **terminal nueva** —por ejemplo, desde **Terminal > New Terminal** en VS Code— y ejecuta:

```bash
flutter --version
```

**Resultado esperado:** se muestra información de la versión de Flutter y de Dart. La primera ejecución puede descargar componentes adicionales.

Después ejecuta:

```bash
flutter doctor
```

Este comando comprueba el SDK y varias herramientas del entorno. Busca las líneas correspondientes a **Flutter** y **Chrome**. Para continuar con el recorrido web, Flutter debe estar disponible y Chrome debe poder detectarse.

Los símbolos y mensajes concretos pueden variar, pero normalmente `[✓]` indica una comprobación satisfactoria, `[!]` una advertencia y `[✗]` un problema. Lee siempre el detalle: `flutter doctor` suele proponer pasos para resolverlo.

Es posible que aparezcan avisos sobre Android, Xcode u otras herramientas de desarrollo de escritorio. **No es necesario resolver los relativos a destinos que todavía no vamos a utilizar** para continuar con los ejemplos web. Cuando preparemos Android, volveremos a revisar sus requisitos.

También puedes ejecutar esta comprobación desde la paleta de comandos de VS Code mediante **Flutter: Run Flutter Doctor**.

### Comprueba los dispositivos disponibles

```bash
flutter devices
```

**Resultado esperado:** Chrome aparece entre los dispositivos disponibles para ejecutar la aplicación web. Puede haber otros dispositivos en la lista; no es necesario seleccionarlos ahora.

Anota la versión mostrada por `flutter --version` y los avisos relevantes de `flutter doctor`: serán útiles si necesitas diagnosticar un problema o comparar el entorno más adelante.

## 2.6. Emulación de dispositivos Android

**El SDK de Flutter no incluye el SDK de Android: son instalaciones independientes.** El SDK de Flutter proporciona Flutter, Dart y sus herramientas de desarrollo. Para compilar y ejecutar una aplicación Flutter en Android también es necesario instalar y configurar el SDK de Android y los componentes correspondientes.

Para ejecutar una aplicación en un dispositivo Android emulado necesitas, principalmente:

- El **SDK de Android** y sus herramientas.
- **Android Emulator**.
- Una **imagen de sistema Android**.
- Un dispositivo virtual configurado, denominado **AVD** (*Android Virtual Device*).
- Los componentes de aceleración o virtualización que requiera tu equipo.

No es estrictamente necesario instalar Android Studio: las herramientas también pueden instalarse y administrarse desde la línea de comandos. Sin embargo, **Android Studio es la opción más sencilla para preparar el entorno**. Sus herramientas *SDK Manager* y *Device Manager* facilitan la instalación de componentes y la creación de dispositivos virtuales.

Una vez configurado el emulador, puedes iniciarlo y desarrollar desde VS Code; no es necesario mantener Android Studio abierto. La instalación y configuración detalladas se abordarán en el capítulo 11. Por ahora puedes seguir la guía con Chrome, sin instalar el entorno Android.

## 2.7. Problemas frecuentes

| Problema | Qué comprobar |
| --- | --- |
| `flutter` no se reconoce como comando. | Comprueba que el SDK se ha descargado, que su carpeta `bin` está en el `PATH` y que has abierto una terminal nueva. Consulta la [guía de PATH](https://docs.flutter.dev/install/add-to-path). |
| VS Code no encuentra Flutter. | Comprueba las extensiones y selecciona la ubicación del SDK cuando el editor la solicite. Reinicia VS Code y revisa `flutter doctor`. |
| Chrome no aparece en `flutter devices`. | Comprueba que Chrome está instalado y ejecuta de nuevo `flutter doctor` y `flutter devices`. Consulta la [configuración web oficial](https://docs.flutter.dev/platform-integration/web/setup) para los requisitos y la localización del navegador. |
| La descarga o una comprobación falla. | Lee el mensaje completo, comprueba la conexión y las dependencias del sistema y consulta la [guía oficial de resolución de problemas](https://docs.flutter.dev/install/troubleshoot). |
| Hay avisos sobre Android u otro destino no configurado. | Revisa a qué plataforma afectan. Si Flutter y Chrome funcionan, puedes continuar con web y configurar Android más adelante. |

## 2.8. Comprobación final

Antes de continuar, verifica que:

- [ ] VS Code abre y tiene instaladas las extensiones de Flutter y Dart.
- [ ] `flutter --version` muestra las versiones instaladas.
- [ ] `flutter doctor` detecta Flutter y Chrome.
- [ ] `flutter devices` incluye Chrome.
- [ ] Has revisado los avisos y sabes cuáles afectan al trabajo web y cuáles corresponden a otros destinos.

No hemos creado todavía un proyecto. En el capítulo 3 estudiaremos Dart y en el capítulo 4 crearemos y ejecutaremos la primera aplicación local.

[Volver al índice](README.md)
