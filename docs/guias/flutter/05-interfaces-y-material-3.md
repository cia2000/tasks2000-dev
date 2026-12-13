# 5. Interfaces e integración con Material 3

En este capítulo construiremos una pantalla con widgets de Flutter y componentes Material 3. Configuraremos su tema, distribuiremos su contenido y comprobaremos cómo responde a distintos tamaños de ventana.

El ejemplo es una pantalla informativa autocontenida. Sirve para practicar la interfaz sin fijar todavía el caso de uso de la aplicación que desarrollaremos en capítulos posteriores.

## 5.1. Objetivos y requisitos

Al finalizar podrás:

- Explicar cómo se compone una interfaz a partir de un árbol de widgets.
- Configurar un tema Material con colores, tipografía y modos claro y oscuro.
- Construir una pantalla con componentes, iconos y layouts habituales.
- Introducir adaptaciones según el espacio disponible.
- Aplicar y comprobar algunos criterios básicos de accesibilidad.

Necesitas el proyecto local del [capítulo 4](04-primera-aplicacion.md), con la dependencia `material_ui` instalada, y Chrome como destino de ejecución. Si trabajas con otro proyecto, añade primero la dependencia desde su carpeta raíz:

```bash
flutter pub add material_ui
```

Los ejemplos completos se ejecutan en el proyecto local. Antes de reemplazar `lib/main.dart`, guarda una copia si deseas conservar el código anterior.

## 5.2. Widgets, composición y árbol de interfaz

Un **widget** describe parte de la interfaz o de su comportamiento. Al combinarlos construimos un árbol: un widget puede contener otros, que a su vez pueden contener más widgets.

Por ejemplo:

```text
Scaffold
├── AppBar
│   └── Text
└── Center
    └── Column
        ├── Icon
        └── Text
```

En este esquema, `Scaffold` proporciona la estructura general de una pantalla; `AppBar`, su barra superior; y `Column`, una disposición vertical para varios elementos. Algunos widgets reciben un único `child`; otros, como `Column`, reciben una lista de `children`.

La interfaz es declarativa: el código describe qué se debe mostrar. En este capítulo utilizaremos widgets sin estado propio mutable. Introduciremos la interacción y los cambios de estado en el capítulo 6.

## 5.3. Material 3 y el tema de la aplicación

**Material Design 3** es un sistema de diseño que proporciona principios y componentes para construir interfaces coherentes. El paquete oficial `material_ui` ofrece componentes Material para Flutter.

Un **tema** centraliza decisiones visuales como colores y tipografía. En lugar de configurar cada componente por separado, podemos definir valores compartidos mediante `ThemeData` y proporcionarlos a través de `MaterialApp`.

Los elementos principales que utilizaremos son:

- `ColorScheme`: conjunto de colores con funciones semánticas, como color principal, superficie y colores de contenido.
- `ColorScheme.fromSeed`: genera un esquema a partir de un color inicial.
- `ThemeData`: agrupa el esquema de color y otros estilos de la aplicación.
- `theme` y `darkTheme`: temas claro y oscuro de `MaterialApp`.
- `themeMode`: indica qué tema utilizar; `ThemeMode.system` sigue la preferencia del sistema cuando está disponible.

No es necesario memorizar cada propiedad ahora: las veremos aplicadas en una pantalla completa.

## 5.4. Construir una pantalla Material

Sustituye todo el contenido de `lib/main.dart` por el siguiente código y ejecuta la aplicación en Chrome desde VS Code o con `flutter run -d chrome`:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MuestraMaterial());
}

class MuestraMaterial extends StatelessWidget {
  const MuestraMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final esquemaClaro = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    );
    final esquemaOscuro = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'Muestra Material 3',
      theme: ThemeData(colorScheme: esquemaClaro, useMaterial3: true),
      darkTheme: ThemeData(colorScheme: esquemaOscuro, useMaterial3: true),
      themeMode: ThemeMode.system,
      home: const PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explora Flutter'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bienvenida', style: tema.textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text(
                    'Esta pantalla reúne algunos componentes Material.',
                    style: tema.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  const TarjetaInformativa(
                    icono: Icons.palette_outlined,
                    titulo: 'Un tema compartido',
                    descripcion:
                        'Los colores y la tipografía proceden del tema.',
                  ),
                  const SizedBox(height: 12),
                  const TarjetaInformativa(
                    icono: Icons.devices_outlined,
                    titulo: 'Diferentes pantallas',
                    descripcion:
                        'El contenido se ajusta al espacio disponible.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TarjetaInformativa extends StatelessWidget {
  const TarjetaInformativa({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
  });

  final IconData icono;
  final String titulo;
  final String descripcion;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, semanticLabel: titulo),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titulo, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(descripcion),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Resultado esperado:** aparece una pantalla con la barra «Explora Flutter», el encabezado «Bienvenida» y dos tarjetas con iconos y texto. El aspecto concreto puede variar según la versión de Flutter y la configuración del sistema.

Si aparece un error de importación, comprueba que has añadido `material_ui` al proyecto y reiniciado la aplicación después de hacerlo. Revisa también que has copiado el código completo.

## 5.5. Analizar la composición

La aplicación se organiza en tres widgets propios:

| Widget | Responsabilidad |
| --- | --- |
| `MuestraMaterial` | Configura `MaterialApp`, los temas y la pantalla inicial. |
| `PantallaInicio` | Organiza la barra y el contenido de la pantalla. |
| `TarjetaInformativa` | Define una tarjeta reutilizable a partir de un icono, un título y una descripción. |

`TarjetaInformativa` utiliza parámetros con nombre y `required`, como los estudiados en Dart. Crear componentes propios evita repetir la misma estructura y permite mantener una apariencia coherente.

En la pantalla también aparecen:

- `SafeArea`, que evita determinadas áreas ocupadas por elementos del sistema cuando la plataforma proporciona esa información.
- `Padding` y `EdgeInsets`, que añaden espacio interior.
- `SizedBox`, que introduce separación de un tamaño definido.
- `Row` y `Column`, que distribuyen elementos horizontal y verticalmente.
- `Expanded`, que permite que el texto de la tarjeta utilice el espacio horizontal restante.
- `SingleChildScrollView`, que permite desplazarse cuando el contenido no cabe verticalmente.

El espacio es limitado: colocar elementos en una fila no garantiza que quepan. `Expanded` ayuda a que el texto pueda ajustarse al ancho disponible; aun así, hay que comprobar la interfaz con tamaños y textos diferentes.

## 5.6. Personalizar colores y tipografía

El código genera dos esquemas a partir de `Colors.indigo`. Cambia **ambas** apariciones por otro color, por ejemplo `Colors.teal`, guarda y observa el resultado.

Prueba también los modos de tema cambiando temporalmente:

```dart
themeMode: ThemeMode.light,
```

por:

```dart
themeMode: ThemeMode.dark,
```

**Resultado esperado:** la pantalla utiliza el esquema claro u oscuro correspondiente. Al terminar, puedes recuperar `ThemeMode.system`. Si no observas el cambio tras guardar, prueba un reinicio en caliente.

La línea `Theme.of(context)` obtiene el tema disponible en esa parte del árbol. El ejemplo utiliza estilos semánticos de `textTheme`, como `headlineMedium`, `titleMedium` y `bodyLarge`. Esto ayuda a mantener una jerarquía tipográfica coherente sin fijar cada tamaño de texto manualmente.

El uso de `useMaterial3: true` hace explícita la intención de emplear Material 3 en este ejemplo. La disponibilidad y los valores predeterminados de las opciones pueden cambiar entre versiones; consulta la documentación de tu versión si el analizador señala alguna advertencia.

## 5.7. Adaptar la interfaz

La aplicación usa `ConstrainedBox` para limitar el ancho del contenido a 600 píxeles lógicos y `Center` para centrarlo cuando haya espacio adicional. Un píxel lógico es una unidad de distribución de Flutter, no necesariamente un píxel físico de la pantalla.

Realiza estas comprobaciones en Chrome:

1. Reduce el ancho de la ventana hasta aproximarlo al de un teléfono.
2. Amplía la ventana y observa que el contenido no crece indefinidamente.
3. Reduce la altura y comprueba que puedes desplazarte verticalmente.
4. Amplía el texto mediante la configuración disponible de tu navegador o sistema y revisa que el contenido siga siendo legible.

**Resultado esperado:** las tarjetas y el texto se ajustan al espacio disponible y, si falta altura, el contenido se puede desplazar. Si detectas un desbordamiento o contenido inaccesible, anota el tamaño y las condiciones para poder reproducirlo.

Limitar el ancho es una adaptación sencilla, no una solución universal. Otras pantallas pueden necesitar reorganizar componentes o navegación según el espacio y la forma de interacción.

## 5.8. Accesibilidad básica

Material proporciona componentes con comportamientos y semántica integrados, pero utilizarlos no garantiza por sí solo que toda la aplicación sea accesible.

Al revisar una pantalla, comprueba al menos:

- Que los textos sean legibles y mantengan un contraste suficiente en los temas claro y oscuro.
- Que el contenido no dependa únicamente del color para transmitir información.
- Que los elementos interactivos tengan nombres comprensibles, áreas de interacción adecuadas y puedan utilizarse con teclado cuando corresponda.
- Que el contenido siga siendo utilizable con texto ampliado y en pantallas pequeñas.
- Que un lector de pantalla reciba información significativa y no excesivamente repetitiva.

En el ejemplo, el icono tiene una etiqueta semántica con el mismo texto que el título visible. Esto permite experimentar con su descripción, aunque puede resultar redundante para un lector de pantalla porque el título ya aparece junto al icono. Si el icono es puramente decorativo, una alternativa es excluirlo de la semántica:

```dart
ExcludeSemantics(
  child: Icon(icono),
),
```

Sustituye la línea del icono por este fragmento y comprueba que la apariencia no cambia. Para decidir qué opción es mejor, prueba la pantalla con tecnologías de asistencia: no basta con inspeccionar el aspecto visual.

Las herramientas de accesibilidad y sus resultados dependen de la plataforma. Más adelante abordaremos pruebas específicas y controles interactivos.

## 5.9. Recursos e iconos

El ejemplo utiliza iconos Material mediante `Icons` y no necesita archivos de imagen adicionales. Para incorporar imágenes propias a un proyecto se declaran como recursos en `pubspec.yaml` y se cargan desde el código.

Por ejemplo, si existe el archivo `assets/imagenes/ejemplo.png`, puede declararse dentro de la sección `flutter`:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/imagenes/ejemplo.png
```

Y mostrarse con:

```dart
Image.asset('assets/imagenes/ejemplo.png')
```

Este es un fragmento ilustrativo: antes de ejecutarlo debes crear el archivo indicado y añadir `Image.asset` dentro de un árbol de widgets. Si tu `pubspec.yaml` ya contiene una sección `flutter`, incorpora `assets` en ella; no dupliques la sección. La indentación YAML es importante.

Tras modificar `pubspec.yaml`, ejecuta `flutter pub get` si el editor no lo hace automáticamente y reinicia la aplicación si el recurso no aparece.

## 5.10. Ejercicio y comprobación final

Amplía la pantalla sin añadir todavía funcionalidad interactiva:

1. Cambia el color inicial de ambos esquemas.
2. Añade una tercera `TarjetaInformativa` con un título, una descripción y un icono distintos.
3. Comprueba los temas claro y oscuro.
4. Prueba la pantalla con distintos anchos y alturas.
5. Revisa si la etiqueta semántica del nuevo icono aporta información o duplica el título.

Antes de continuar, verifica que:

- [ ] La pantalla se ejecuta en Chrome sin errores.
- [ ] Puedes identificar el papel de `MaterialApp`, `ThemeData`, `Scaffold`, `Row` y `Column`.
- [ ] El contenido se mantiene utilizable al reducir la ventana y al ampliar el texto.
- [ ] Has revisado ambos temas y la semántica de los iconos.

En el capítulo 6 añadiremos interacción, estado y formularios.

**Referencias:** [Material Design en Flutter](https://docs.flutter.dev/ui/design/material), [diseño adaptable](https://docs.flutter.dev/ui/adaptive-responsive) y [accesibilidad](https://docs.flutter.dev/ui/accessibility).

[Volver al índice](README.md)
