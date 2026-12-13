# 7. Navegación y organización del proyecto

Hasta ahora hemos trabajado principalmente con ejemplos contenidos en un solo archivo. En este capítulo construiremos una aplicación pequeña con dos pantallas y repartiremos su código según sus responsabilidades.

El ejemplo muestra una lista de lugares y permite abrir el detalle de cada uno. Sus datos estarán definidos en memoria: no necesitaremos servicios ni persistencia. Es un ejercicio independiente y no fija el caso de uso de la aplicación que pueda desarrollarse más adelante.

## 7.1. Objetivos y requisitos

Al finalizar podrás:

- Abrir una pantalla y regresar a la anterior mediante `Navigator`.
- Pasar datos a una pantalla y devolverle un resultado a la pantalla que la abrió.
- Organizar modelos, datos y pantallas en archivos separados.
- Relacionar requisitos sencillos con flujos y pantallas implementadas.

Necesitas el entorno del capítulo 2, un proyecto Flutter local y la dependencia `material_ui` instalada, como en los capítulos anteriores. Ejecutaremos el ejemplo en Chrome.

> **Antes de empezar:** utilizaremos `lib/main.dart` y crearemos archivos dentro de `lib/`. Si quieres conservar tus ejemplos anteriores, guarda una copia o crea un proyecto nuevo. No sobrescribas archivos que necesites sin revisarlos.

## 7.2. Requisitos y flujo del ejemplo

La aplicación tendrá estos comportamientos:

1. Mostrar una lista de lugares con su nombre y una breve categoría.
2. Abrir el detalle del lugar seleccionado.
3. Mostrar el nombre, la categoría y una descripción del lugar.
4. Permitir regresar a la lista, o marcar el lugar como favorito y regresar.
5. Si se marca como favorito, mostrarlo como tal en la lista durante la sesión.

El flujo es:

```text
Lista de lugares
    └── Seleccionar un lugar → Detalle
                                  ├── Volver → Lista
                                  └── Marcar favorito → Lista actualizada
```

La marca de favorito será **local y temporal**: no se conservará al reiniciar la aplicación.

## 7.3. ¿Cómo funciona la navegación?

En este ejemplo utilizaremos `Navigator`, que gestiona una pila de rutas. Una ruta representa una pantalla o destino de navegación:

- `push` añade una nueva ruta y muestra la pantalla correspondiente.
- `pop` cierra la ruta actual y vuelve a la anterior.
- `pop` puede devolver un resultado a quien abrió la ruta.

`MaterialPageRoute` crea una ruta con una transición apropiada para la plataforma. El `Future` devuelto por `push` se completa cuando la pantalla abierta se cierra; así podemos esperar y utilizar su resultado.

Este mecanismo es apropiado para un flujo sencillo. Para aplicaciones con enlaces profundos, navegación compleja o requisitos específicos del navegador puede ser conveniente estudiar otras soluciones de rutas.

## 7.4. Crear la estructura de archivos

En la carpeta raíz del proyecto, donde se encuentra `pubspec.yaml`, crea estas carpetas y archivos dentro de `lib/`:

```text
lib/
├── main.dart
├── datos/
│   └── lugares_ejemplo.dart
├── modelos/
│   └── lugar.dart
└── pantallas/
    ├── pantalla_detalle.dart
    └── pantalla_lista.dart
```

En VS Code puedes utilizar el explorador para crear carpetas y archivos. Los nombres y rutas deben coincidir con los indicados para que los imports relativos funcionen.

La organización separa:

- **Modelo:** la estructura de los datos de un lugar.
- **Datos de ejemplo:** la colección utilizada durante la práctica.
- **Pantallas:** la presentación y la interacción de cada destino.
- **Punto de entrada:** la configuración general de la aplicación.

No existe una única estructura válida para todos los proyectos. Esta es deliberadamente pequeña; ampliaremos o modificaremos la organización cuando las responsabilidades lo justifiquen.

## 7.5. Modelo y datos de ejemplo

### Modelo de lugar

Escribe en `lib/modelos/lugar.dart`:

```dart
class Lugar {
  const Lugar({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.descripcion,
  });

  final String id;
  final String nombre;
  final String categoria;
  final String descripcion;
}
```

Cada lugar tiene un identificador y tres textos. Sus propiedades son `final`: este modelo no modifica sus valores después de construirse. El identificador nos permitirá reconocer cada lugar al guardar la selección de favoritos.

### Datos

Escribe en `lib/datos/lugares_ejemplo.dart`:

```dart
import '../modelos/lugar.dart';

const lugaresEjemplo = <Lugar>[
  Lugar(
    id: 'parque',
    nombre: 'Parque del barrio',
    categoria: 'Aire libre',
    descripcion: 'Un espacio para pasear y descansar.',
  ),
  Lugar(
    id: 'biblioteca',
    nombre: 'Biblioteca',
    categoria: 'Cultura',
    descripcion: 'Un lugar tranquilo para leer y estudiar.',
  ),
  Lugar(
    id: 'mercado',
    nombre: 'Mercado',
    categoria: 'Comercio',
    descripcion: 'Puestos y productos de proximidad.',
  ),
];
```

`../modelos/lugar.dart` es un import relativo: desde `datos/` sube a `lib/` y entra en `modelos/`.

## 7.6. Pantalla de detalle

Escribe en `lib/pantallas/pantalla_detalle.dart`:

```dart
import 'package:material_ui/material_ui.dart';

import '../modelos/lugar.dart';

class PantallaDetalle extends StatelessWidget {
  const PantallaDetalle({super.key, required this.lugar});

  final Lugar lugar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lugar.nombre, style: tema.textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(lugar.categoria, style: tema.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Text(lugar.descripcion),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Marcar como favorito y volver'),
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

La pantalla recibe un objeto `Lugar` mediante su constructor. Cuando se pulsa el botón, `Navigator.pop(context, true)` cierra esta ruta y devuelve `true` a la pantalla anterior.

La flecha de regreso de la barra superior permite volver sin pulsar ese botón. En ese caso no se devuelve `true`, por lo que la selección de favoritos no cambia.

## 7.7. Pantalla de lista y paso de datos

Escribe en `lib/pantallas/pantalla_lista.dart`:

```dart
import 'package:material_ui/material_ui.dart';

import '../datos/lugares_ejemplo.dart';
import '../modelos/lugar.dart';
import 'pantalla_detalle.dart';

class PantallaLista extends StatefulWidget {
  const PantallaLista({super.key});

  @override
  State<PantallaLista> createState() => _PantallaListaState();
}

class _PantallaListaState extends State<PantallaLista> {
  final Set<String> _favoritos = {};

  Future<void> _abrirDetalle(Lugar lugar) async {
    final marcado = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => PantallaDetalle(lugar: lugar),
      ),
    );

    if (!mounted) return;
    if (marcado == true) {
      setState(() {
        _favoritos.add(lugar.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lugares')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lugaresEjemplo.length,
              itemBuilder: (context, indice) {
                final lugar = lugaresEjemplo[indice];
                final esFavorito = _favoritos.contains(lugar.id);

                return Card(
                  child: ListTile(
                    title: Text(lugar.nombre),
                    subtitle: Text(
                      esFavorito
                          ? '${lugar.categoria} · Favorito'
                          : lugar.categoria,
                    ),
                    trailing: esFavorito
                        ? const Icon(Icons.star, semanticLabel: 'Favorito')
                        : const Icon(Icons.chevron_right),
                    onTap: () => _abrirDetalle(lugar),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
```

La lista guarda los identificadores de favoritos en un `Set<String>`, que no repite valores. Al seleccionar un lugar:

1. `_abrirDetalle` abre `PantallaDetalle` y le pasa el objeto `lugar`.
2. `await` espera hasta que se cierre la pantalla de detalle.
3. Si el resultado es `true`, se añade el identificador a `_favoritos` dentro de `setState`.
4. Si se vuelve sin marcar el lugar, no se modifica el estado.

Después de `await` se comprueba `mounted`: la pantalla de lista podría haberse eliminado mientras la otra ruta estaba abierta. El resultado puede ser `null` si se regresa sin devolver un valor; por eso comprobamos `marcado == true`.

Este ejemplo permite **marcar** favoritos, pero no desmarcarlos. Esa operación queda como ejercicio.

## 7.8. Punto de entrada

Sustituye el contenido de `lib/main.dart` por:

```dart
import 'package:material_ui/material_ui.dart';

import 'pantallas/pantalla_lista.dart';

void main() {
  runApp(const AplicacionLugares());
}

class AplicacionLugares extends StatelessWidget {
  const AplicacionLugares({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lugares',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaLista(),
    );
  }
}
```

`MaterialApp` establece el tema y la pantalla inicial. El contenido de cada pantalla y los datos están en sus propios archivos.

## 7.9. Ejecutar y comprobar

Desde la raíz del proyecto ejecuta la aplicación en Chrome desde VS Code o con:

```bash
flutter run -d chrome
```

Comprueba el siguiente recorrido:

1. Aparecen tres lugares con sus categorías.
2. Selecciona «Biblioteca»: se abre su detalle con el nombre, la categoría y la descripción correctos.
3. Utiliza la flecha de regreso: vuelves a la lista sin marcar el lugar.
4. Abre de nuevo «Biblioteca» y pulsa **Marcar como favorito y volver**.
5. En la lista aparece «Favorito» junto a su categoría y una estrella.
6. Repite el proceso con otro lugar y comprueba que ambos permanecen marcados durante la sesión.
7. Detén y vuelve a iniciar la aplicación: las marcas desaparecen porque no existe persistencia.

El texto «Favorito» evita depender únicamente de la forma o el color de la estrella. Revisa con tecnologías de asistencia si la etiqueta del icono duplica innecesariamente la información ya disponible; si es decorativo, puede excluirse de la semántica.

## 7.10. Separación de responsabilidades

La estructura empleada no convierte automáticamente la aplicación en una arquitectura completa, pero ayuda a localizar sus partes:

| Responsabilidad | Ubicación en el ejemplo |
| --- | --- |
| Describir un lugar | `modelos/lugar.dart` |
| Proporcionar datos de prueba | `datos/lugares_ejemplo.dart` |
| Mostrar la lista y gestionar sus favoritos temporales | `pantallas/pantalla_lista.dart` |
| Mostrar los datos de un lugar y devolver una acción | `pantallas/pantalla_detalle.dart` |
| Configurar la aplicación y su tema | `main.dart` |

Si más adelante los datos proceden de una API o de almacenamiento, será conveniente introducir una responsabilidad específica para obtenerlos y guardarlos, en lugar de incorporar todas esas operaciones a los widgets. El capítulo 9 tratará datos y servicios.

## 7.11. Relacionar requisitos, flujo y pantallas

Una tabla sencilla permite comprobar qué parte de la aplicación responde a cada comportamiento:

| Requisito | Flujo o pantalla | Comprobación |
| --- | --- | --- |
| Mostrar lugares | Lista | Se ven los tres nombres y categorías. |
| Consultar un lugar | Lista → detalle | Al seleccionar un lugar se muestran sus datos. |
| Regresar sin cambios | Detalle → lista | La flecha vuelve sin marcar un favorito nuevo. |
| Marcar un favorito | Detalle → lista | El botón vuelve y la lista identifica el lugar. |

Esta relación ayuda a revisar el comportamiento, pero no sustituye las pruebas: hay que ejecutar los recorridos y comprobar también situaciones no previstas.

## 7.12. Problemas frecuentes

| Problema | Qué comprobar |
| --- | --- |
| Un import relativo no se encuentra. | Revisa la estructura de carpetas, los nombres de archivo y las mayúsculas. |
| `material_ui` no se encuentra. | Comprueba que la dependencia está en `pubspec.yaml` y ejecuta `flutter pub get` desde la raíz. |
| El cambio de archivos no se refleja. | Guarda todos los archivos y reinicia la aplicación si la recarga en caliente no aplica los cambios. |
| No aparece la estrella al regresar. | Comprueba que se pulsa el botón de detalle, que `pop` devuelve `true` y que la lista ejecuta `setState`. |
| Las marcas desaparecen al reiniciar. | Es el comportamiento previsto: el estado solo existe en memoria. |

## 7.13. Ejercicios y comprobación final

1. Añade un cuarto lugar con un identificador distinto y comprueba que su detalle es correcto.
2. Añade una forma de quitar un favorito. Define qué resultado devuelve la pantalla de detalle y cómo lo interpreta la lista.
3. Comprueba qué sucede al volver con la flecha sin confirmar ningún cambio.
4. Ejecuta los recorridos con teclado y revisa los nombres de los elementos interactivos.

Antes de continuar, verifica que:

- [ ] Puedes explicar qué ruta se añade con `push` y cuál se cierra con `pop`.
- [ ] La pantalla de detalle recibe el lugar seleccionado.
- [ ] La lista interpreta el resultado y actualiza su estado.
- [ ] Identificas dónde se encuentran el modelo, los datos y las pantallas.
- [ ] Has comprobado los requisitos de la tabla mediante recorridos reales.

En el capítulo 8 profundizaremos en la distribución del contenido con un enfoque mobile-first y en la adaptación a diferentes tamaños de pantalla.

**Referencias:** [navegación básica](https://docs.flutter.dev/cookbook/navigation/navigation-basics), [paso de datos](https://docs.flutter.dev/cookbook/navigation/passing-data) y [devolución de datos](https://docs.flutter.dev/cookbook/navigation/returning-data).

[Volver al índice](README.md)
