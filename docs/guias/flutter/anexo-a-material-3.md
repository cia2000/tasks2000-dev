# Anexo A. Aplicación de Material 3 al diseño de interfaces

Material Design 3 es un sistema de diseño que ayuda a construir interfaces coherentes y adaptables. En Flutter podemos aplicar sus componentes y temas mediante el paquete oficial `material_ui`.

Este anexo complementa el capítulo 5: se centra en **cómo tomar decisiones de diseño** y traducirlas a una interfaz, no solo en qué widgets están disponibles.

## A.1. Objetivos y requisitos

Al finalizar podrás:

- Seleccionar componentes según la función que cumplen.
- Configurar un tema con esquemas de color claro y oscuro.
- Aplicar jerarquía tipográfica y reutilizar estilos del tema.
- Revisar estados, adaptación y accesibilidad de una interfaz.

Necesitas un proyecto Flutter con `material_ui` instalado. Si aún no lo tiene, ejecuta desde la raíz:

```bash
flutter pub add material_ui
```

Para ejecutar el ejemplo, guarda una copia de `lib/main.dart` si quieres conservar su contenido y detén la aplicación antes de añadir dependencias.

## A.2. Diseñar antes de elegir widgets

Una interfaz coherente comienza identificando a la persona usuaria, sus tareas y el contexto de uso. Para cada pantalla conviene responder:

1. ¿Qué información necesita encontrar primero?
2. ¿Cuál es la acción principal y cuáles son secundarias?
3. ¿Qué debe suceder si falta información, hay una operación en curso o aparece un error?
4. ¿Cómo cambia la distribución cuando hay más o menos espacio?
5. ¿Cómo se utilizará con teclado, tecnología de asistencia o texto ampliado?

Material 3 ofrece componentes y convenciones para responder a estas necesidades, pero utilizar un componente Material no garantiza por sí solo una buena experiencia o accesibilidad.

## A.3. Selección de componentes

| Necesidad | Componentes que pueden ayudar | Criterio de selección |
| --- | --- | --- |
| Identificar la pantalla | `AppBar` | Presentar el título y acciones relacionadas con la pantalla. |
| Organizar contenido relacionado | `Card`, `ListTile` | Utilizar tarjetas o listas cuando su agrupación aporte claridad; no es necesario encerrar todo en tarjetas. |
| Destacar una acción | `FilledButton` | Reservar el mayor énfasis visual para acciones importantes. |
| Ofrecer una acción secundaria | `OutlinedButton`, `TextButton` | Distinguir su importancia sin impedir que se encuentre. |
| Recoger datos | `TextField`, `TextFormField` | Proporcionar etiquetas y mensajes de error comprensibles. |
| Cambiar una opción | `Switch`, `Checkbox` | Elegir el control según el significado de la selección. |
| Navegar entre destinos | `NavigationBar`, `NavigationRail` | Adaptar la navegación al espacio y conservar destinos coherentes. |
| Comunicar actividad | `CircularProgressIndicator`, `LinearProgressIndicator` | Indicar que existe una operación en curso. |
| Mostrar una confirmación breve | `SnackBar` | Comunicar resultados sin sustituir información persistente necesaria. |

La selección depende del contexto: evita presentar varias acciones como si todas tuvieran la máxima prioridad.

## A.4. Tema y funciones semánticas del color

Un tema centraliza decisiones visuales y permite que distintos componentes compartan una apariencia coherente. `ThemeData` agrupa configuración como `ColorScheme`, tipografía y estilos de componentes.

En un esquema de color, los nombres expresan **funciones**, no solo tonos. Por ejemplo:

- `primary` identifica un color principal del esquema.
- `onPrimary` está pensado para contenido situado sobre `primary`.
- `surface` representa una superficie.
- `onSurface` está pensado para contenido situado sobre esa superficie.
- `error` y `onError` se utilizan para comunicar y presentar contenido asociado a errores.

Usar parejas de colores previstas para fondo y contenido ayuda a mantener la coherencia entre temas, pero **no sustituye la comprobación de contraste** en los contextos reales.

`ColorScheme.fromSeed` genera un esquema a partir de un color inicial. Es un punto de partida, no una garantía de que todos los colores personalizados de una aplicación sean adecuados.

## A.5. Ejemplo: pantalla con tema claro y oscuro

El ejemplo muestra una pantalla informativa, dos acciones y un selector de tema. Las acciones muestran una confirmación; no realizan operaciones persistentes ni acceden a una red.

Sustituye todo `lib/main.dart` por:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MuestraMaterial());
}

class MuestraMaterial extends StatefulWidget {
  const MuestraMaterial({super.key});

  @override
  State<MuestraMaterial> createState() => _MuestraMaterialState();
}

class _MuestraMaterialState extends State<MuestraMaterial> {
  ThemeMode _modo = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    ThemeData crearTema(Brightness brillo) {
      return ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: brillo,
        ),
        useMaterial3: true,
      );
    }

    return MaterialApp(
      title: 'Muestra Material 3',
      theme: crearTema(Brightness.light),
      darkTheme: crearTema(Brightness.dark),
      themeMode: _modo,
      home: PantallaMuestra(
        modo: _modo,
        alCambiarModo: (modo) {
          setState(() {
            _modo = modo;
          });
        },
      ),
    );
  }
}

class PantallaMuestra extends StatelessWidget {
  const PantallaMuestra({
    super.key,
    required this.modo,
    required this.alCambiarModo,
  });

  final ThemeMode modo;
  final ValueChanged<ThemeMode> alCambiarModo;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Mi espacio')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Bienvenida', style: tema.textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(
                    'Consulta la información y elige una acción.',
                    style: tema.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Resumen',
                            style: tema.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Esta tarjeta agrupa información relacionada.',
                            style: tema.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              FilledButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Acción principal ejecutada'),
                                    ),
                                  );
                                },
                                child: const Text('Continuar'),
                              ),
                              OutlinedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Información solicitada'),
                                    ),
                                  );
                                },
                                child: const Text('Más información'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Apariencia', style: tema.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        label: Text('Sistema'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        label: Text('Claro'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        label: Text('Oscuro'),
                      ),
                    ],
                    selected: {modo},
                    onSelectionChanged: (seleccion) {
                      alCambiarModo(seleccion.first);
                    },
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: colores.primaryContainer,
                    child: Text(
                      'Ejemplo de contenido sobre un color del tema.',
                      style: tema.textTheme.bodyMedium?.copyWith(
                        color: colores.onPrimaryContainer,
                      ),
                    ),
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
```

Ejecuta la aplicación y comprueba:

1. Aparecen el título, la tarjeta y las acciones **Continuar** y **Más información**.
2. Cada acción muestra su propio mensaje breve.
3. Puedes seleccionar los temas **Claro**, **Oscuro** y **Sistema**.
4. El bloque de color utiliza el esquema correspondiente al tema seleccionado.
5. Al reducir la anchura, los botones de la tarjeta pueden pasar a otra línea.

El modo seleccionado solo se conserva durante la ejecución; no se guarda entre reinicios.

## A.6. Jerarquía y tipografía

La jerarquía ayuda a recorrer una pantalla sin hacer que todo compita por la atención. En el ejemplo:

- `headlineMedium` destaca el encabezado principal.
- `titleLarge` y `titleMedium` identifican secciones.
- `bodyLarge` y `bodyMedium` presentan texto de contenido.

Estos estilos proceden de `textTheme`, por lo que pueden evolucionar de forma coherente con el tema. Evita elegir un tamaño solo por su apariencia: comprueba también legibilidad, longitud del contenido y comportamiento con texto ampliado.

## A.7. Formas, elevación y coherencia

Las formas y la elevación ayudan a distinguir superficies y relaciones entre componentes. En el ejemplo, `Card` aporta una superficie diferenciada; no es necesario configurar manualmente cada detalle para empezar.

Al personalizar:

1. Define reglas compartidas para componentes semejantes.
2. Conserva una distinción comprensible entre superficie, contenido y acciones.
3. Evita utilizar elevación o contornos únicamente como decoración si no ayudan a entender la pantalla.
4. Comprueba el resultado en los temas claro y oscuro.

Puedes configurar estilos de componentes desde `ThemeData` cuando necesites una personalización común, en lugar de repetir propiedades distintas en cada pantalla.

## A.8. Estados y comunicación

Un componente interactivo puede tener estados como habilitado, deshabilitado, enfocado o pulsado. Además, una pantalla puede necesitar comunicar carga, ausencia de datos, éxito o error.

Comprueba que:

- Las acciones deshabilitadas no parezcan disponibles y, cuando sea necesario, se explique cómo habilitarlas.
- El foco sea visible al navegar con teclado.
- Los mensajes de error indiquen qué ocurrió y, si es posible, cómo recuperarse.
- Una confirmación breve no sea el único lugar donde se muestra información que la persona deba consultar después.
- El estado no dependa exclusivamente del color.

`SnackBar` sirve en el ejemplo para una confirmación breve. Una operación real necesitaría además tratar sus estados de carga y error.

## A.9. Adaptación y accesibilidad

Prueba el ejemplo en una ventana estrecha y otra ancha. La tarjeta limita su anchura máxima y los botones utilizan `Wrap` para poder cambiar de línea. El selector segmentado, sin embargo, puede necesitar otra disposición si sus etiquetas o el tamaño de texto no caben: compruébalo y adapta el control a las necesidades de tu aplicación.

Revisa también:

- Contraste del texto y de los controles en ambos temas.
- Orden de lectura y nombres de controles con un lector de pantalla.
- Navegación con teclado y visibilidad del foco.
- Texto ampliado, traducciones largas y ventanas de poca altura.
- Disponibilidad de la misma información y acciones en las distintas distribuciones.

Las comprobaciones automáticas y manuales se complementan. Consulta el [capítulo 8](08-interfaces-mobile-first.md) para el enfoque mobile-first y el [capítulo 10](10-calidad-y-pruebas.md) para pruebas y revisión de calidad.

## A.10. Ejercicios y comprobación final

1. Cambia el color inicial de ambos esquemas y compara el resultado en claro y oscuro.
2. Añade una sección con un título y texto que reutilicen estilos de `textTheme`.
3. Prueba las acciones y el selector de tema con teclado.
4. Amplía el texto y reduce la ventana; anota si algún control deja de ser utilizable y plantea una alternativa.
5. Identifica la acción principal y explica por qué tiene más énfasis visual que la secundaria.

Antes de continuar, verifica que:

- [ ] La aplicación se ejecuta y las acciones muestran sus mensajes.
- [ ] Los modos claro y oscuro se pueden seleccionar.
- [ ] Has revisado la jerarquía, los estados y la interfaz en distintos tamaños.
- [ ] Has identificado las comprobaciones de accesibilidad pendientes en tus plataformas de destino.

## Referencias

- [Material Design 3](https://m3.material.io/).
- [Material Design en Flutter](https://docs.flutter.dev/ui/design/material).
- [Paquete oficial Material UI](https://pub.dev/packages/material_ui).
- [Accesibilidad en Flutter](https://docs.flutter.dev/ui/accessibility).
- [Índice de la guía](README.md).
