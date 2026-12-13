# 8. Interfaces mobile-first y diseño adaptable

Una aplicación puede mostrarse en teléfonos, tabletas y ventanas de escritorio de tamaños muy diferentes. En este capítulo diseñaremos una interfaz partiendo de una pantalla estrecha y aprovecharemos el espacio adicional cuando esté disponible.

El ejemplo es independiente y utiliza datos en memoria. Podrás ejecutarlo en Chrome sin instalar el emulador Android.

## 8.1. Objetivos y requisitos

Al finalizar podrás:

- Priorizar el contenido y las acciones para una pantalla pequeña.
- Distinguir entre adaptar la distribución y adaptar la interacción.
- Utilizar restricciones, `LayoutBuilder` y `MediaQuery` para tomar decisiones de interfaz.
- Organizar contenido y navegación para diferentes tamaños.
- Comprobar la interfaz con ventanas pequeñas, texto ampliado y teclado.

Necesitas un proyecto Flutter local con `material_ui` instalado, como el de capítulos anteriores. Guarda una copia de `lib/main.dart` si quieres conservar su contenido antes de sustituirlo.

## 8.2. ¿Qué significa mobile-first?

Un enfoque **mobile-first** comienza por identificar lo que la persona necesita hacer en un espacio reducido: qué información es esencial, qué acción debe ser más visible y qué contenido puede aparecer después. A partir de esa base, se aprovecha progresivamente el espacio adicional.

No consiste únicamente en reducir una interfaz de escritorio ni en asociar un diseño fijo a cada tipo de dispositivo. Una tableta puede tener una ventana estrecha y un teléfono puede utilizarse en horizontal. Por ello, conviene basarse en el **espacio disponible**, además de considerar la interacción y las capacidades de la plataforma.

Por ejemplo, una lista puede ocupar todo el ancho en una ventana estrecha y distribuirse en dos columnas cuando haya suficiente espacio. La información y las acciones deben seguir estando disponibles en ambos casos.

### Distribución e interacción

- Una interfaz **responsive** ajusta su distribución al espacio: anchura de tarjetas, número de columnas o separación entre elementos.
- Una interfaz **adaptable** también considera cómo se utiliza: navegación táctil o con teclado, presencia de puntero y convenciones de plataforma, entre otros aspectos.

En la práctica, ambos aspectos se complementan. Una disposición que cabe en pantalla no es necesariamente cómoda o accesible.

## 8.3. Restricciones y tamaños lógicos

En Flutter, los widgets reciben restricciones de su entorno: unos límites que indican el tamaño que pueden ocupar. Un widget hijo elige un tamaño dentro de esas restricciones y su padre lo sitúa.

Las medidas de distribución se expresan normalmente en **píxeles lógicos**, no directamente en píxeles físicos. Por ejemplo, `EdgeInsets.all(16)` añade una separación de 16 píxeles lógicos en cada lado.

Algunas herramientas habituales son:

| Herramienta | Uso |
| --- | --- |
| `Padding` | Añadir espacio alrededor de un widget. |
| `Expanded` y `Flexible` | Distribuir espacio disponible en una fila o columna. |
| `Wrap` | Pasar elementos a otra línea cuando no caben. |
| `ConstrainedBox` | Establecer límites de tamaño. |
| `SingleChildScrollView` y listas desplazables | Permitir desplazamiento cuando el contenido no cabe. |
| `LayoutBuilder` | Construir una parte de la interfaz según las restricciones que recibe. |
| `MediaQuery` | Consultar información del entorno de la vista, como su tamaño y preferencias de visualización. |

`LayoutBuilder` es útil cuando importa el espacio de una **zona concreta**; ese espacio puede ser menor que el de toda la ventana. `MediaQuery.sizeOf(context)` consulta el tamaño de la vista asociada al contexto. No son equivalentes y no deben utilizarse como si lo fueran.

## 8.4. Diseñar el ejemplo

Construiremos un pequeño panel de actividades:

1. En un espacio estrecho mostrará una lista de tarjetas en una columna.
2. Cuando el área de contenido tenga suficiente anchura, mostrará dos columnas.
3. La navegación aparecerá en la parte inferior en una ventana estrecha y en un lateral cuando haya más espacio.
4. En ambos casos se podrá acceder a las mismas dos secciones.

Los valores de corte del ejemplo son **decisiones de diseño para esta interfaz**, no límites universales para clasificar teléfonos, tabletas o escritorios. Deben revisarse con contenido real, texto ampliado y diferentes tamaños.

## 8.5. Ejemplo completo

Sustituye todo el contenido de `lib/main.dart` por el siguiente código y ejecuta la aplicación en Chrome:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const AplicacionAdaptable());
}

class AplicacionAdaptable extends StatelessWidget {
  const AplicacionAdaptable({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Panel adaptable',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _seccion = 0;

  @override
  Widget build(BuildContext context) {
    final anchoVista = MediaQuery.sizeOf(context).width;
    final navegacionLateral = anchoVista >= 700;

    return Scaffold(
      appBar: AppBar(title: const Text('Panel de actividades')),
      body: SafeArea(
        child: Row(
          children: [
            if (navegacionLateral)
              NavigationRail(
                selectedIndex: _seccion,
                onDestinationSelected: (indice) {
                  setState(() {
                    _seccion = indice;
                  });
                },
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.view_list_outlined),
                    selectedIcon: Icon(Icons.view_list),
                    label: Text('Actividades'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.info_outline),
                    selectedIcon: Icon(Icons.info),
                    label: Text('Información'),
                  ),
                ],
              ),
            Expanded(
              child: _seccion == 0
                  ? const PanelActividades()
                  : const PanelInformacion(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: navegacionLateral
          ? null
          : NavigationBar(
              selectedIndex: _seccion,
              onDestinationSelected: (indice) {
                setState(() {
                  _seccion = indice;
                });
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.view_list_outlined),
                  selectedIcon: Icon(Icons.view_list),
                  label: 'Actividades',
                ),
                NavigationDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: 'Información',
                ),
              ],
            ),
    );
  }
}

class PanelActividades extends StatelessWidget {
  const PanelActividades({super.key});

  @override
  Widget build(BuildContext context) {
    const actividades = [
      ('Planificar', 'Organiza los siguientes pasos.'),
      ('Diseñar', 'Explora soluciones para la interfaz.'),
      ('Desarrollar', 'Construye y revisa la aplicación.'),
      ('Evaluar', 'Comprueba el resultado y recoge observaciones.'),
    ];

    return LayoutBuilder(
      builder: (context, restricciones) {
        final dosColumnas = restricciones.maxWidth >= 600;
        const separacion = 12.0;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: LayoutBuilder(
                builder: (context, limitesContenido) {
                  final ancho = limitesContenido.maxWidth;
                  final anchoElemento = dosColumnas
                      ? (ancho - separacion) / 2
                      : ancho;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Actividades',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      const Text('Selecciona el siguiente paso de tu trabajo.'),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: separacion,
                        runSpacing: separacion,
                        children: [
                          for (final actividad in actividades)
                            SizedBox(
                              width: anchoElemento,
                              child: TarjetaActividad(
                                titulo: actividad.$1,
                                descripcion: actividad.$2,
                              ),
                            ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class TarjetaActividad extends StatelessWidget {
  const TarjetaActividad({
    super.key,
    required this.titulo,
    required this.descripcion,
  });

  final String titulo;
  final String descripcion;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}

class PanelInformacion extends StatelessWidget {
  const PanelInformacion({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(24),
      child: Text(
        'Esta pantalla demuestra una distribución adaptable. '
        'Cambia el tamaño de la ventana para observarla.',
      ),
    );
  }
}
```

**Resultado esperado:** en una ventana estrecha aparecen las actividades en una columna y la navegación en la parte inferior. Al ampliar la ventana, la navegación pasa al lateral y, si el área de contenido dispone de anchura suficiente, las tarjetas se distribuyen en dos columnas.

La sección **Información** debe estar disponible desde ambas variantes de navegación. Cambia de sección y después cambia el ancho: la selección actual debe mantenerse.

## 8.6. Entender las decisiones de distribución

### Tamaño de la vista y navegación

`MediaQuery.sizeOf(context).width` obtiene el ancho de la vista. En el ejemplo se utiliza para elegir entre:

- `NavigationBar`, en la parte inferior cuando la vista es estrecha.
- `NavigationRail`, en el lateral cuando hay más espacio.

Ambos controles modifican la misma variable `_seccion`, por lo que cambiar de distribución no debería cambiar la sección seleccionada.

### Restricciones del contenido y tarjetas

El primer `LayoutBuilder` recibe el ancho disponible para `PanelActividades`, una vez situado el lateral si existe. Ese ancho puede ser distinto del ancho total de la vista. A partir de él, el ejemplo decide si dispone las tarjetas en una o dos columnas.

Dentro del área desplazable, un segundo `LayoutBuilder` mide el contenido después de aplicar el límite de ancho y el espacio interior. Con esa medida se calcula el ancho de cada tarjeta. `Wrap` distribuye las tarjetas y las pasa a la siguiente fila cuando corresponde; cada tarjeta puede crecer en altura según su texto.

### ¿Por qué permitir desplazamiento?

Aunque el ancho sea suficiente, una ventana puede tener poca altura o el texto puede estar ampliado. `SingleChildScrollView` permite acceder al contenido que no cabe verticalmente. Para listas grandes conviene utilizar constructores de listas o cuadrículas apropiados, en lugar de crear todos los elementos de una vez.

## 8.7. Comprobar la interfaz

Realiza estas pruebas manuales:

1. Reduce la ventana hasta un ancho aproximado de teléfono. Comprueba que se ven las dos opciones de navegación y que las tarjetas forman una columna.
2. Amplía la ventana gradualmente. Observa cuándo cambian la navegación y la distribución de tarjetas; ambos cambios pueden producirse en momentos diferentes.
3. Selecciona **Información**, cambia el ancho y confirma que permanece seleccionada.
4. Reduce la altura y desplázate hasta el final de cada sección.
5. Amplía el texto mediante la configuración del navegador o del sistema y revisa que no se recorte ni se solape.
6. Utiliza el teclado para cambiar de sección y revisa que el foco sea visible.

**Resultado esperado:** el contenido y las opciones de navegación siguen disponibles en las distintas condiciones. Si algo no cabe, identifica el tamaño y el contenido que producen el problema antes de ajustar los puntos de cambio.

Estas pruebas en Chrome son útiles, pero no sustituyen las pruebas en dispositivos Android reales o emulados: el navegador, el teclado, las áreas del sistema y el comportamiento táctil pueden diferir.

## 8.8. Accesibilidad y decisiones de diseño

Al adaptar una pantalla:

- Mantén disponibles las tareas esenciales en todas las distribuciones.
- No ocultes información importante solo porque haya menos espacio; reorganízala o permite acceder a ella.
- Comprueba el orden de lectura, el foco y la navegación con teclado.
- Evita depender solo de iconos o color; proporciona etiquetas comprensibles.
- Comprueba contraste, texto ampliado y áreas de interacción.
- No supongas que una ventana estrecha implica necesariamente interacción táctil.

Una interfaz adaptable debe revisarse con tecnologías de asistencia y en los dispositivos que se pretendan soportar. La adaptación visual por sí sola no garantiza accesibilidad.

## 8.9. Ejercicios

1. Cambia el punto de transición de las tarjetas y comprueba en qué anchura dejan de caber cómodamente dos columnas.
2. Añade una actividad con una descripción larga. Comprueba que su tarjeta crece y que no se recorta el contenido.
3. Añade una tercera sección accesible desde ambas navegaciones. Verifica que la selección se mantiene al cambiar el ancho.
4. Prueba la interfaz con una ventana muy baja y comprueba que puedes acceder a todo el contenido mediante desplazamiento.

## 8.10. Comprobación final

- [ ] Entiendes la diferencia entre el tamaño de la vista y las restricciones de una zona concreta.
- [ ] La navegación cambia de disposición sin perder la sección seleccionada.
- [ ] Las tarjetas se adaptan y el contenido se puede desplazar.
- [ ] Has revisado la pantalla con distintas anchuras, alturas y tamaños de texto.
- [ ] Has probado la navegación con teclado y anotado las comprobaciones pendientes en Android.

En el capítulo 9 trabajaremos con datos, persistencia y servicios.

**Referencias:** [diseño adaptable y responsive](https://docs.flutter.dev/ui/adaptive-responsive), [restricciones de layout](https://docs.flutter.dev/ui/layout/constraints) y [accesibilidad](https://docs.flutter.dev/ui/accessibility).

[Volver al índice](README.md)
