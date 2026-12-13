# 4. Primera aplicación Flutter

En este capítulo crearás un proyecto Flutter local, lo ejecutarás en Chrome y modificarás su interfaz. Utilizaremos la aplicación de ejemplo que genera Flutter para comprobar el entorno y conocer la estructura inicial de un proyecto.

Esta aplicación inicial no determina el caso de uso de la aplicación que desarrollaremos más adelante.

## 4.1. Objetivos y requisitos

Al finalizar podrás:

- Crear y abrir un proyecto Flutter desde VS Code.
- Reconocer sus archivos y directorios principales.
- Ejecutar la aplicación en Chrome desde VS Code y desde la terminal.
- Modificar código y observar el resultado mediante la recarga en caliente.
- Identificar la función de `pubspec.yaml` y de las dependencias.

Necesitas haber completado la [preparación del entorno](02-preparacion-del-entorno.md): Flutter y sus extensiones deben estar disponibles en VS Code, y `flutter devices` debe detectar Chrome. Durante la creación y la primera ejecución puede ser necesaria una conexión a Internet para descargar dependencias y herramientas.

## 4.2. Crear el proyecto desde VS Code

1. Abre VS Code y la paleta de comandos: **View > Command Palette** o **Ver > Paleta de comandos**.
2. Busca y selecciona **Flutter: New Project**.
3. Si se ofrecen varias plantillas, selecciona **Application**.
4. Elige una carpeta donde guardar tus proyectos. VS Code creará dentro una carpeta nueva para este proyecto.
5. Introduce el nombre `primera_aplicacion` y confirma.
6. Espera a que termine la creación y, si VS Code te lo pregunta, abre el proyecto generado.

Usamos un nombre en minúsculas, con palabras separadas por guiones bajos: es la convención habitual para nombres de paquetes Dart. Comprueba que has abierto la carpeta `primera_aplicacion`, no solo su carpeta contenedora.

**Resultado esperado:** el explorador de VS Code muestra los archivos del proyecto, entre ellos `pubspec.yaml` y `lib/main.dart`. La creación puede tardar mientras se resuelven dependencias.

> **Alternativa con terminal:** si prefieres crear el proyecto mediante comandos, sitúate en la carpeta donde quieras guardarlo y ejecuta `flutter create primera_aplicacion`. Después abre la carpeta creada en VS Code. Elige esta alternativa o los pasos de VS Code; no es necesario crear el proyecto dos veces.

## 4.3. Conocer la estructura inicial

La estructura exacta puede variar según la versión de Flutter y las plataformas generadas. Entre los elementos más importantes encontrarás:

```text
primera_aplicacion/
├── lib/
│   └── main.dart
├── test/
├── web/
├── android/
├── pubspec.yaml
└── README.md
```

| Ruta | Función |
| --- | --- |
| `lib/main.dart` | Punto de entrada y código inicial de la aplicación. |
| `test/` | Directorio para las pruebas automatizadas. |
| `web/` | Archivos específicos del destino web. |
| `android/` | Archivos específicos del destino Android. |
| `pubspec.yaml` | Configuración del paquete, sus dependencias y otros recursos. |
| `README.md` | Documento inicial del proyecto, que puede ampliarse con instrucciones propias. |

También se generan otros archivos y carpetas, algunos gestionados automáticamente por las herramientas. No es necesario modificarlos para este primer ejercicio.

## 4.4. Ejecutar la aplicación en Chrome desde VS Code

1. Abre `lib/main.dart` en VS Code.
2. En la barra de estado, selecciona el dispositivo de ejecución. Si aparece **No Devices** o se muestra otro dispositivo, pulsa esa zona y elige **Chrome**.
3. Inicia la aplicación desde **Run > Start Debugging** o **Ejecutar > Iniciar depuración**. También puedes usar `F5`.
4. Espera a que Flutter compile la aplicación y abra Chrome. La primera ejecución puede tardar más que las siguientes.

**Resultado esperado:** Chrome abre la aplicación generada por Flutter. En la plantilla habitual aparece una pantalla con un contador y un botón para incrementarlo. Pulsa el botón y comprueba que la cifra cambia.

El aspecto y los textos de la plantilla pueden variar entre versiones. Lo importante en esta comprobación es que la aplicación se abra y responda a la interacción. Si aparece un error, revisa la salida de depuración y la sección de problemas frecuentes de este capítulo.

Para detener la aplicación, utiliza el botón de parada de la barra de depuración de VS Code. Cerrar solo la pestaña del navegador no siempre detiene la sesión de depuración.

## 4.5. Modificar la interfaz y usar la recarga en caliente

El siguiente ejemplo utiliza el paquete oficial `material_ui`. Antes de modificar el código, abre una terminal en la raíz del proyecto, donde se encuentra `pubspec.yaml`, y ejecuta:

```bash
flutter pub add material_ui
```

**Resultado esperado:** el comando termina sin errores, añade la dependencia a `pubspec.yaml` y resuelve las dependencias del proyecto. Si falla por incompatibilidad de versiones, comprueba los requisitos indicados en la [página del paquete](https://pub.dev/packages/material_ui) y la versión de tu SDK con `flutter --version`.

Si la aplicación está en ejecución, detén la sesión y vuelve a iniciarla después de añadir la dependencia y guardar el código. Los cambios de dependencias requieren un reinicio completo, no solo una recarga en caliente.

Para que este ejercicio no dependa de los detalles de la plantilla generada, reemplazaremos **todo** el contenido de `lib/main.dart` por el siguiente código. Si quieres conservar la plantilla original, guarda primero una copia fuera de ese archivo.

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const PrimeraAplicacion());
}

class PrimeraAplicacion extends StatelessWidget {
  const PrimeraAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Primera aplicación',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mi primera aplicación'),
        ),
        body: const Center(
          child: Text('¡Flutter funciona en Chrome!'),
        ),
      ),
    );
  }
}
```

Guarda el archivo e inicia de nuevo la aplicación como en la sección anterior.

**Resultado esperado:** Chrome muestra una barra con el título «Mi primera aplicación» y el mensaje «¡Flutter funciona en Chrome!» centrado en el área de contenido.

Ahora cambia el mensaje central:

```dart
child: Text('¡Estoy desarrollando con Flutter!'),
```

Guarda de nuevo y comprueba que el texto cambia en el navegador. Si la recarga no se activa al guardar, usa el botón **Hot Reload** de la barra de depuración o la paleta de comandos de VS Code.

La recarga en caliente aplica muchos cambios de código a una aplicación en ejecución y suele conservar su estado. No todos los cambios pueden aplicarse así: si no observas el resultado esperado, prueba con **Hot Restart** desde la barra de depuración o detén y vuelve a iniciar la aplicación. El reinicio en caliente vuelve a iniciar el código Dart y restablece el estado de la aplicación.

El ejemplo utiliza los mismos conceptos del capítulo 1: `runApp` inicia la aplicación, `MaterialApp` configura el entorno Material y `Scaffold` proporciona la estructura básica de la pantalla. Los estudiaremos con más detalle en el capítulo 5.

## 4.6. Ejecutar desde la terminal

Detén primero la sesión iniciada desde VS Code. Abre una terminal en la **carpeta raíz del proyecto**, donde se encuentra `pubspec.yaml`, y ejecuta:

```bash
flutter run -d chrome
```

**Resultado esperado:** Flutter inicia la aplicación en Chrome y muestra información de la ejecución en la terminal.

Mientras el comando está activo, sigue las indicaciones que aparecen en la terminal. Habitualmente puedes escribir `r` para solicitar una recarga en caliente, `R` para un reinicio en caliente y `q` para detener la aplicación y salir. Estos comandos se introducen en la terminal que está ejecutando `flutter run`, no en el código Dart.

Ejecutar desde VS Code y hacerlo desde la terminal son dos formas de trabajar con el mismo proyecto. Para evitar confusiones durante esta práctica, utiliza una sesión de ejecución cada vez.

## 4.7. Configuración y dependencias

Abre `pubspec.yaml` en la raíz del proyecto. Es un archivo YAML que describe el paquete y su configuración. Encontrarás, entre otros, el nombre del proyecto, las restricciones del SDK y secciones de dependencias. El contenido exacto puede variar según la versión de Flutter.

En general:

- `dependencies` declara dependencias necesarias para la aplicación.
- `dev_dependencies` declara dependencias utilizadas durante el desarrollo, como herramientas de pruebas o análisis.
- La sección `flutter` permite configurar opciones propias de Flutter, como recursos.

Las dependencias son paquetes de código que el proyecto utiliza. Para resolver y descargar las declaradas en `pubspec.yaml`, ejecuta desde la raíz:

```bash
flutter pub get
```

**Resultado esperado:** el comando termina sin errores e informa de que las dependencias se han resuelto. VS Code también puede ejecutar esta operación automáticamente; puedes repetirla para comprobarla.

El archivo `pubspec.lock` registra las versiones concretas resueltas de las dependencias. No necesitas editarlo a mano para esta práctica. Estudiaremos cómo añadir paquetes cuando integremos servicios y persistencia.

## 4.8. Problemas frecuentes

| Problema | Qué comprobar |
| --- | --- |
| VS Code no ofrece Chrome como dispositivo. | Ejecuta `flutter devices` y `flutter doctor`; revisa la instalación de Chrome y la [configuración del entorno](02-preparacion-del-entorno.md). |
| La aplicación no arranca o la primera compilación tarda. | Espera a que terminen las descargas, revisa la conexión y lee el error completo en la salida de VS Code o de la terminal. |
| Aparece un error al ejecutar `flutter run`. | Comprueba que la terminal está en la carpeta del proyecto que contiene `pubspec.yaml` y que has detenido sesiones anteriores. |
| Los cambios no aparecen. | Guarda `lib/main.dart`, comprueba que la sesión sigue activa y solicita una recarga. Si no basta, reinicia o detén y vuelve a ejecutar. |
| Hay errores tras reemplazar `main.dart`. | Comprueba que has copiado el bloque completo, incluidos el `import`, las llaves y los puntos y comas. |
| No se resuelven dependencias. | Revisa la conexión y los mensajes de `flutter pub get`; si has editado `pubspec.yaml`, comprueba especialmente su indentación. |

## 4.9. Ejercicio y comprobación final

Modifica la aplicación para mostrar el título «Mi espacio Flutter» y un mensaje central de tu elección. Ejecuta la aplicación, guarda un cambio en el mensaje y comprueba la recarga.

Antes de continuar, verifica que:

- [ ] Has creado el proyecto y abierto su carpeta raíz en VS Code.
- [ ] Identificas `lib/main.dart`, `pubspec.yaml`, `test/` y `web/`.
- [ ] Has ejecutado la aplicación en Chrome desde VS Code y desde la terminal.
- [ ] Has añadido la dependencia `material_ui` antes de ejecutar el ejemplo modificado.
- [ ] Has observado un cambio en la interfaz después de guardar.
- [ ] `flutter pub get` termina sin errores.

En el capítulo 5 profundizaremos en los widgets, los layouts y la integración con Material 3.

[Volver al índice](README.md)
