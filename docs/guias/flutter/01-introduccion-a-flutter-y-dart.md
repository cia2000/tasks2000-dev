# 1. Introducción a Flutter y Dart

En este capítulo conocerás las ideas básicas de Flutter y Dart y ejecutarás tus primeros ejemplos en el navegador. Todavía no necesitas instalar Flutter ni configurar un proyecto local.

## 1.1. Objetivos y requisitos

Al finalizar el capítulo podrás:

- Explicar qué papel desempeñan Flutter y Dart en una aplicación.
- Reconocer las características del desarrollo multiplataforma y del modelo declarativo.
- Ejecutar y modificar ejemplos sencillos de Dart y Flutter en DartPad.
- Identificar la función de algunos elementos básicos de una interfaz Flutter.

Necesitas un navegador compatible, conexión a Internet y conocimientos básicos de programación. Los ejemplos se han diseñado para DartPad; el acceso a paquetes, archivos y capacidades de plataforma en este entorno es limitado.

## 1.2. ¿Qué es Flutter?

**Flutter** es un framework de código abierto para desarrollar aplicaciones a partir de una misma base de código y ejecutarlas en distintas plataformas, como web, Android, iOS y escritorio. Incluye herramientas de desarrollo y una biblioteca de componentes para construir interfaces.

Compartir código no significa que todas las plataformas sean idénticas. Pueden existir diferencias en el tamaño de pantalla, la navegación, los permisos o las capacidades disponibles. Por ello, una aplicación debe diseñarse y probarse en los destinos que pretenda soportar.

En esta guía comenzaremos en el navegador, desarrollaremos después un proyecto local y, más adelante, prepararemos su ejecución en Android.

## 1.3. ¿Qué es Dart?

**Dart** es el lenguaje de programación utilizado para escribir aplicaciones Flutter. Permite expresar tanto los datos y la lógica de la aplicación como la estructura de su interfaz.

Si ya conoces otros lenguajes, reconocerás conceptos como variables, funciones, clases y colecciones. Dart también incorpora seguridad frente a valores nulos y herramientas para trabajar con operaciones asíncronas. Los estudiaremos en el capítulo 3; por ahora basta con reconocer su papel en los ejemplos.

## 1.4. Una interfaz declarativa

Flutter utiliza un enfoque **declarativo**: en lugar de describir paso a paso cómo modificar cada elemento visual, el código describe qué interfaz debe mostrarse para un estado determinado.

Por ejemplo, si el estado indica que una tarea está completada, la interfaz puede mostrar una marca de verificación. Si el estado cambia, Flutter vuelve a construir las partes de la descripción de la interfaz que correspondan.

La interfaz se compone de **widgets**. Un widget describe una parte de la interfaz o de su comportamiento: puede representar un texto, un botón, una disposición de elementos o incluso la aplicación completa. Los widgets se combinan formando un árbol: unos contienen a otros.

Una representación simplificada podría ser:

```text
Aplicación
└── Pantalla
    ├── Barra superior
    └── Texto
```

Los ejemplos siguientes permiten observar estas ideas sin necesidad de conocer todavía todos los detalles.

## 1.5. Primeros pasos con DartPad

[DartPad](https://dartpad.dev/) permite escribir y ejecutar ejemplos de Dart y Flutter desde el navegador.

1. Abre <https://dartpad.dev/>.
2. Selecciona o crea un ejemplo de **Dart** para la siguiente sección.
3. Localiza el editor, el botón de ejecución —habitualmente **Run**— y el área de resultados.

La interfaz de DartPad puede cambiar. Si ya hay código en el editor, puedes reemplazarlo por el ejemplo correspondiente. Antes de sustituir un ejemplo que quieras conservar, guarda una copia fuera de DartPad.

### Ejecutar un programa Dart

Introduce este código en el editor y ejecútalo:

```dart
void main() {
  final nombre = 'Flutter';
  print('Hola, $nombre');
}
```

**Resultado esperado:** en la salida aparece:

```text
Hola, Flutter
```

En este programa:

- `main` es el punto de entrada: la ejecución comienza ahí.
- `final` declara una variable cuyo valor no se reasigna.
- `print` escribe un mensaje en la salida.
- `$nombre` inserta el valor de la variable en el texto.


<figure>
  <img src="./assets/hola-flutter.png" alt="" style="width:100%">
  <figcaption>Código y salida del ejemplo en DartPad.</figcaption>
</figure>

**Prueba:** cambia `Flutter` por tu nombre y vuelve a ejecutar el programa. Comprueba que cambia el mensaje mostrado.

## 1.6. Primera interfaz Flutter en DartPad

En DartPad, selecciona o crea ahora un ejemplo de **Flutter**. Sustituye su contenido por el siguiente código y pulsa **Run**:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Primera aplicación',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mi primera pantalla'),
        ),
        body: const Center(
          child: Text('¡Hola, Flutter!'),
        ),
      ),
    );
  }
}
```

**Resultado esperado:** en el área de vista previa aparece una pantalla con el título «Mi primera pantalla» en la barra superior y el texto «¡Hola, Flutter!» centrado en el área de contenido.

Si aparece un error relacionado con Flutter o con `package:material_ui/material_ui.dart`, comprueba que has seleccionado un ejemplo de Flutter y no uno de Dart. DartPad dispone de un conjunto limitado de paquetes y su disponibilidad puede cambiar; revisa los mensajes del editor si no reconoce `material_ui`. En un proyecto local añadiremos esta dependencia en el capítulo 4.

### ¿Cómo está construida?

| Elemento | Función en el ejemplo |
| --- | --- |
| `import 'package:material_ui/material_ui.dart'` | Hace disponibles los widgets y herramientas del paquete oficial Material para Flutter. |
| `main` y `runApp` | Inician la aplicación y proporcionan su widget raíz. |
| `MiAplicacion` | Define un widget propio sin estado mutable: un `StatelessWidget`. |
| `build` | Devuelve la descripción de la interfaz de ese widget. |
| `MaterialApp` | Configura la aplicación para utilizar componentes Material. |
| `Scaffold` | Proporciona la estructura básica de una pantalla Material. |
| `AppBar` | Muestra la barra superior. |
| `Center` y `Text` | Centran y muestran el texto del contenido. |

El árbol de widgets del ejemplo puede representarse así, omitiendo detalles internos:

```text
MiAplicacion
└── MaterialApp
    └── Scaffold
        ├── AppBar
        │   └── Text
        └── Center
            └── Text
```

Por ejemplo, `Center` recibe su contenido mediante `child`, mientras que `Scaffold` dispone de propiedades como `appBar` y `body` para situar distintas partes de la pantalla. Más adelante estudiaremos estas propiedades y la composición de widgets con detalle.

`const` indica, cuando Dart lo permite, que se trata de una construcción constante. No necesitas memorizar aún todas las reglas de `const`, `super.key` o `@override`: las iremos introduciendo cuando sean necesarias.

<figure>
  <img src="./assets/hola-flutter-2.png" alt="" style="width:100%">
  <figcaption>Código y salida del ejemplo en DartPad.</figcaption>
</figure>

### Experimenta

1. Cambia el título de la barra superior por «Mi aplicación».
2. Cambia el mensaje central por un saludo personalizado.
3. Ejecuta de nuevo el ejemplo y comprueba ambos cambios.
4. Sustituye temporalmente `Center` por su `child`:

   ```dart
   body: const Text('¡Hola, Flutter!'),
   ```

   Ejecuta el ejemplo y observa cómo cambia la posición del texto. Después, recupera `Center`.

Estos cambios modifican la descripción de la interfaz. Por ahora estamos editando el código y ejecutándolo de nuevo; la gestión de cambios de estado durante la ejecución se tratará en capítulos posteriores.

## 1.7. Resumen y siguiente paso

- Flutter proporciona herramientas y widgets para construir aplicaciones multiplataforma.
- Dart es el lenguaje con el que escribimos la lógica y la interfaz.
- Una interfaz Flutter se describe mediante un árbol de widgets.
- DartPad permite probar ejemplos sencillos sin instalar el entorno local.

En el capítulo 2 prepararemos Flutter, VS Code y Chrome para crear y ejecutar proyectos en el equipo.

[Volver al índice](README.md)
