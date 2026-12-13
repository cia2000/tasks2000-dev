# 6. Interacción, estado y formularios

En este capítulo construiremos una pequeña lista de tareas para practicar la interacción con la persona usuaria. La aplicación permitirá introducir y validar una tarea, añadirla a una lista y marcarla como completada.

Esta lista es un ejemplo independiente del capítulo: no determina el caso de uso de la aplicación que desarrollaremos más adelante.

## 6.1. Objetivos y requisitos

Al finalizar podrás:

- Diferenciar entre widgets sin estado propio mutable y widgets que gestionan estado.
- Responder a eventos de la interfaz y actualizarla con `setState`.
- Crear un formulario, validar sus datos y acceder al texto introducido.
- Representar estados de contenido, vacío, carga y error.
- Identificar algunas consideraciones de accesibilidad y gestión de recursos.

Necesitas el entorno preparado en el capítulo 2 y un proyecto local Flutter con la dependencia `material_ui`, como el utilizado en los capítulos 4 y 5. Si reutilizas ese proyecto, guarda una copia de `lib/main.dart` antes de reemplazarlo si deseas conservar el ejemplo anterior.

## 6.2. Interacción y estado

Una aplicación interactiva responde a **eventos**, como pulsar un botón o escribir texto. Una función asociada a un evento se conoce como *callback*. Por ejemplo, `onPressed` recibe la función que Flutter ejecutará cuando se pulse un botón.

El **estado** es la información que puede cambiar y que influye en lo que se muestra. En el ejemplo de este capítulo será, entre otras cosas, la lista de tareas y si cada tarea está completada.

Un `StatelessWidget` describe una interfaz sin gestionar un estado mutable propio. Un `StatefulWidget` se utiliza cuando su interfaz necesita responder a cambios de estado durante su vida. Su objeto `State` conserva ese estado y puede solicitar una reconstrucción mediante `setState`.

La idea básica es:

1. La persona realiza una acción.
2. El callback modifica el estado dentro de `setState`.
3. Flutter programa una reconstrucción y `build` describe la interfaz según el nuevo estado.

`setState` es adecuado para el estado local de ejemplos sencillos. No es la única forma de gestionar estado en Flutter; la elección depende del tamaño y las necesidades de la aplicación.

## 6.3. Un contador interactivo

Como primer paso, sustituye todo el contenido de `lib/main.dart` por este programa y ejecútalo en Chrome:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(home: Contador()));
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int _valor = 0;

  void _incrementar() {
    setState(() {
      _valor++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador')),
      body: Center(
        child: Text('Valor: $_valor'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementar,
        tooltip: 'Incrementar contador',
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

**Resultado esperado:** la pantalla muestra `Valor: 0`. Cada vez que pulses el botón, el valor aumentará en una unidad.

`_valor` pertenece al objeto de estado. El guion bajo inicial indica que el identificador es privado de su biblioteca Dart. `_incrementar` modifica el valor dentro de `setState`, y `build` devuelve la interfaz correspondiente. El `tooltip` describe la acción del botón.

**Prueba:** añade otro botón que ponga el contador a cero. Comprueba que la pantalla se actualiza al pulsarlo.

> La función que recibe `setState` debe ser síncrona. Si una operación necesita `await`, espera el resultado fuera de `setState` y actualiza después el estado.

## 6.4. Formularios y validación

Un formulario agrupa campos y permite comprobar sus valores antes de realizar una acción. En el siguiente ejemplo utilizaremos:

- `Form` y `GlobalKey<FormState>` para acceder al estado del formulario y ejecutar sus validaciones.
- `TextFormField` para introducir texto y definir un `validator`.
- `TextEditingController` para leer y limpiar el texto.
- `InputDecoration` para mostrar una etiqueta y un borde.

El validador devuelve un texto si hay un error o `null` si el valor es válido. En nuestro ejemplo, eliminaremos los espacios iniciales y finales con `trim` y rechazaremos títulos vacíos o demasiado largos.

El controlador tiene recursos propios, por lo que debemos liberarlo en `dispose` cuando el objeto de estado ya no se utilice.

## 6.5. Aplicación de ejemplo: lista de tareas

Sustituye todo el contenido de `lib/main.dart` por el siguiente programa y ejecútalo:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const AplicacionTareas());
}

class Tarea {
  Tarea(this.titulo);

  final String titulo;
  bool completada = false;
}

class AplicacionTareas extends StatelessWidget {
  const AplicacionTareas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tareas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaTareas(),
    );
  }
}

class PantallaTareas extends StatefulWidget {
  const PantallaTareas({super.key});

  @override
  State<PantallaTareas> createState() => _PantallaTareasState();
}

class _PantallaTareasState extends State<PantallaTareas> {
  final _claveFormulario = GlobalKey<FormState>();
  final _controladorTitulo = TextEditingController();
  final List<Tarea> _tareas = [];

  @override
  void dispose() {
    _controladorTitulo.dispose();
    super.dispose();
  }

  void _agregarTarea() {
    if (!_claveFormulario.currentState!.validate()) {
      return;
    }

    final titulo = _controladorTitulo.text.trim();
    setState(() {
      _tareas.add(Tarea(titulo));
    });
    _controladorTitulo.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis tareas')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Form(
                    key: _claveFormulario,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _controladorTitulo,
                          decoration: const InputDecoration(
                            labelText: 'Título de la tarea',
                            border: OutlineInputBorder(),
                          ),
                          validator: (valor) {
                            final titulo = (valor ?? '').trim();
                            if (titulo.isEmpty) {
                              return 'Introduce un título';
                            }
                            if (titulo.length > 80) {
                              return 'Usa como máximo 80 caracteres';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _agregarTarea,
                          child: const Text('Añadir tarea'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: _tareas.isEmpty
                        ? const Center(
                            child: Text('Todavía no hay tareas.'),
                          )
                        : ListView.builder(
                            itemCount: _tareas.length,
                            itemBuilder: (context, indice) {
                              final tarea = _tareas[indice];
                              return CheckboxListTile(
                                title: Text(tarea.titulo),
                                value: tarea.completada,
                                onChanged: (valor) {
                                  setState(() {
                                    tarea.completada = valor ?? false;
                                  });
                                },
                              );
                            },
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

### Comprueba el comportamiento

1. Al abrir la pantalla debe aparecer «Todavía no hay tareas».
2. Pulsa **Añadir tarea** con el campo vacío. Debe aparecer «Introduce un título» y no debe añadirse ninguna tarea.
3. Introduce solo espacios y comprueba que también se rechazan.
4. Introduce un título válido y pulsa **Añadir tarea**. La tarea debe aparecer en la lista y el campo debe quedar vacío.
5. Añade otra tarea y marca y desmarca su casilla. La selección debe cambiar sin afectar a la otra tarea.
6. Introduce un título de más de 80 caracteres y comprueba el mensaje de validación.

Las tareas se guardan únicamente en memoria. Si detienes y vuelves a iniciar la aplicación, se perderán. La persistencia se tratará en el capítulo 9.

## 6.6. ¿Qué ocurre al añadir una tarea?

Cuando se pulsa el botón, Flutter llama a `_agregarTarea`:

1. `validate()` ejecuta los validadores del formulario y devuelve si todos los campos son válidos.
2. Si el título no es válido, la función termina sin modificar la lista.
3. Si es válido, se lee el texto, se eliminan los espacios exteriores y se añade una tarea dentro de `setState`.
4. Se limpia el controlador para preparar una nueva entrada.
5. Flutter reconstruye la pantalla: si la lista ya no está vacía, muestra sus elementos.

En `_claveFormulario.currentState!`, el operador `!` afirma que el estado existe. En este ejemplo se accede desde el botón que está dentro del formulario ya construido; fuera de este contexto habría que comprobar si `currentState` es `null` antes de utilizarlo.

`ListView.builder` construye los elementos de la lista según se necesitan. `Expanded` le proporciona el espacio vertical restante dentro de la columna. Cada `CheckboxListTile` muestra el título y comunica su cambio mediante `onChanged`.

## 6.7. Estados de vacío, carga y error

Una pantalla no siempre dispone de contenido. Conviene diseñar explícitamente qué verá la persona usuaria en cada situación:

| Estado | Qué comunicar |
| --- | --- |
| **Vacío** | No hay elementos todavía y, cuando sea útil, qué se puede hacer a continuación. |
| **Carga** | Hay una operación en curso; evitar presentar la ausencia temporal de datos como una lista vacía. |
| **Error** | La operación no se ha completado y, si es posible, cómo reintentarlo. |
| **Contenido** | Los datos disponibles y las acciones que se pueden realizar sobre ellos. |

La aplicación de tareas ya distingue entre **vacío** y **contenido**. No tiene una carga remota ni un error de red: no sería correcto simular que los tiene sin implementar esa operación.

El siguiente ejemplo independiente sí simula una carga. No accede a Internet ni modifica la lista de tareas.

## 6.8. Ejemplo independiente de carga y error

Guarda primero el ejemplo de tareas si quieres conservarlo. Después reemplaza `lib/main.dart` por este programa:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(home: PantallaCarga()));
}

class PantallaCarga extends StatefulWidget {
  const PantallaCarga({super.key});

  @override
  State<PantallaCarga> createState() => _PantallaCargaState();
}

class _PantallaCargaState extends State<PantallaCarga> {
  bool _cargando = false;
  String? _resultado;
  String? _error;

  Future<void> _cargar({required bool simularError}) async {
    setState(() {
      _cargando = true;
      _resultado = null;
      _error = null;
    });

    try {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (simularError) {
        throw Exception('Error simulado');
      }

      if (!mounted) return;
      setState(() {
        _resultado = 'Los datos se han cargado.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'No se pudieron cargar los datos. Inténtalo de nuevo.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carga simulada')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_cargando)
                const CircularProgressIndicator()
              else if (_error != null)
                Text(_error!)
              else if (_resultado != null)
                Text(_resultado!)
              else
                const Text('Todavía no se han solicitado datos.'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _cargando ? null : () => _cargar(simularError: false),
                child: const Text('Simular carga correcta'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _cargando ? null : () => _cargar(simularError: true),
                child: const Text('Simular error'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

**Comprueba el resultado:**

1. Al inicio aparece «Todavía no se han solicitado datos».
2. Pulsa **Simular carga correcta**: aparece un indicador durante aproximadamente un segundo y después el mensaje de éxito.
3. Pulsa **Simular error**: aparece el indicador y después un mensaje de error.
4. Vuelve a pulsar **Simular carga correcta** para comprobar que puedes recuperarte del error.
5. Durante la espera, los botones están deshabilitados para impedir solicitudes simultáneas desde esta interfaz.

`await` espera fuera de `setState`. Después de la espera, `mounted` permite comprobar si el objeto de estado sigue asociado al árbol antes de actualizar la interfaz. `finally` se ejecuta tanto si la operación termina correctamente como si falla.

En el capítulo 9 sustituiremos estas simulaciones por operaciones de datos y estudiaremos el tratamiento de errores reales.

## 6.9. Accesibilidad y revisión

En formularios e interfaces interactivas, comprueba que:

- Cada campo tenga una etiqueta comprensible y los errores expliquen cómo corregir el problema.
- Los botones describan su acción y no dependan exclusivamente de un icono o color.
- Se pueda recorrer y utilizar la interfaz con teclado, incluido el foco visible.
- Los mensajes y controles sigan siendo legibles con texto ampliado y en ventanas pequeñas.
- Los estados de carga y error resulten comprensibles también con tecnologías de asistencia.

La etiqueta `Título de la tarea` y los textos de los botones son un punto de partida, no una garantía de accesibilidad. La validación y la comunicación de cambios dinámicos deben comprobarse en las plataformas y tecnologías de asistencia que se quieran soportar.

## 6.10. Ejercicios y comprobación final

Vuelve al ejemplo de tareas y prueba estas ampliaciones:

1. Muestra cuántas tareas hay en total y cuántas están completadas. Comprueba los valores al añadir y marcar tareas.
2. Añade una acción para eliminar una tarea. Dale una etiqueta o descripción accesible y comprueba que funciona también con teclado.
3. Comprueba el formulario y la lista con una ventana estrecha y con texto ampliado. Anota y corrige cualquier contenido que quede inaccesible.

Antes de continuar, verifica que:

- [ ] Entiendes qué cambia en el estado y qué parte del código llama a `setState`.
- [ ] El formulario rechaza títulos vacíos y demasiado largos.
- [ ] La lista distingue entre los estados vacío y con contenido.
- [ ] El ejemplo independiente muestra carga, éxito y error.
- [ ] Sabes por qué el controlador se libera en `dispose` y por qué se comprueba `mounted` tras una espera.

En el capítulo 7 trabajaremos la navegación entre pantallas y la organización del proyecto.

**Referencias:** [Interactividad en Flutter](https://docs.flutter.dev/ui/interactivity), [validación de formularios](https://docs.flutter.dev/cookbook/forms/validation) y [gestión de estado](https://docs.flutter.dev/data-and-backend/state-mgmt/intro).

[Volver al índice](README.md)
