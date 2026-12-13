# 3. Fundamentos de Dart

Dart es el lenguaje que utilizaremos para escribir la lógica y las interfaces de nuestras aplicaciones Flutter. En este capítulo repasaremos sus elementos fundamentales mediante ejemplos pequeños y ejecutables.

## 3.1. Objetivos y preparación

Al finalizar el capítulo podrás:

- Declarar variables y constantes, y utilizar los principales tipos de datos.
- Aplicar operadores, condicionales y bucles.
- Crear funciones, clases y colecciones sencillas.
- Identificar y gestionar valores que pueden ser nulos.
- Comprender y utilizar `Future`, `async` y `await` en un ejemplo básico.

Abre [DartPad](https://dartpad.dev/) y selecciona un ejemplo de **Dart**, no de Flutter. Cada bloque de código de este capítulo es un programa independiente: sustituye el contenido del editor por el ejemplo que quieras probar y pulsa **Run**. Los bloques de salida muestran el resultado esperado, no código que debas ejecutar.

Como alternativa, puedes guardar cada ejemplo en un archivo `.dart` y ejecutarlo con `dart nombre_del_archivo.dart` si el comando `dart` está disponible en tu terminal. Para seguir el capítulo no necesitas crear un proyecto Flutter.

## 3.2. Estructura de un programa

La función `main` es el punto de entrada de un programa Dart:

```dart
void main() {
  print('Hola, Dart');
}
```

Resultado esperado:

```text
Hola, Dart
```

`void` indica que esta función no devuelve un valor. Las llaves delimitan su cuerpo y el punto y coma termina la instrucción `print`.

## 3.3. Variables y tipos

Una variable guarda un valor con el que puede trabajar el programa. Dart es un lenguaje con tipos: el tipo determina qué valores y operaciones son apropiados para una variable.

```dart
void main() {
  String nombre = 'Ana';
  int tareasPendientes = 3;
  double progreso = 0.5;
  bool sesionActiva = true;

  print(nombre);
  print(tareasPendientes);
  print(progreso);
  print(sesionActiva);
}
```

Resultado esperado:

```text
Ana
3
0.5
true
```

Los tipos utilizados son `String` para texto, `int` para enteros, `double` para números decimales y `bool` para valores lógicos. Dart distingue entre mayúsculas y minúsculas: `String` y `string` no son equivalentes.

### Inferencia de tipos, `final` y `const`

Dart puede deducir el tipo a partir del valor inicial:

```dart
void main() {
  var tareas = 2; // Dart infiere int.
  tareas = 3;

  final nombre = 'Ana'; // Se asigna una sola vez.
  const maximo = 10; // Constante conocida en compilación.

  print('$nombre tiene $tareas tareas de un máximo de $maximo');
}
```

Resultado esperado:

```text
Ana tiene 3 tareas de un máximo de 10
```

`var` permite reasignar la variable, pero no cambiar su tipo: después de inferir `int`, no podríamos asignarle un texto. Una variable `final` se asigna una sola vez; una constante `const` debe tener un valor que pueda determinarse en compilación. Que una variable sea `final` no significa necesariamente que el objeto al que apunta sea inmutable.

En una cadena, `$nombre` inserta el valor de una variable. Para insertar una expresión, usa `${...}`:

```dart
void main() {
  final completadas = 2;
  final total = 5;
  print('Quedan ${total - completadas} tareas');
}
```

Resultado esperado:

```text
Quedan 3 tareas
```

**Ejercicio:** declara una variable con tu nombre y otra con una cantidad de tareas. Muestra un mensaje que incluya ambos valores y modifica la cantidad antes de imprimirla.

## 3.4. Operadores y decisiones

Dart ofrece operadores aritméticos como `+`, `-`, `*` y `/`; operadores de comparación como `==`, `!=`, `<` y `>=`; y operadores lógicos como `&&`, `||` y `!`.

```dart
void main() {
  final completadas = 3;
  final total = 5;
  final quedanTareas = completadas < total;

  if (quedanTareas) {
    print('Quedan ${total - completadas} tareas');
  } else {
    print('Todas las tareas están completadas');
  }
}
```

Resultado esperado:

```text
Quedan 2 tareas
```

Una condición de `if` debe ser de tipo `bool`. Prueba a cambiar `completadas` a `5`: se ejecutará la rama `else`.

## 3.5. Colecciones y bucles

Una **lista** agrupa valores en orden. Sus índices empiezan en `0`.

```dart
void main() {
  final tareas = <String>['Diseñar', 'Programar', 'Probar'];
  tareas.add('Documentar');

  print('Primera: ${tareas[0]}');
  print('Total: ${tareas.length}');

  for (final tarea in tareas) {
    print('- $tarea');
  }
}
```

Resultado esperado:

```text
Primera: Diseñar
Total: 4
- Diseñar
- Programar
- Probar
- Documentar
```

Aunque `tareas` es `final`, podemos añadir elementos: no estamos reasignando la variable, sino modificando la lista a la que hace referencia. Para evitar modificaciones de una colección habría que elegir una colección inmutable o no modificable según las necesidades.

Un **mapa** relaciona claves con valores:

```dart
void main() {
  final prioridades = <String, int>{
    'Diseñar': 1,
    'Probar': 2,
  };

  print(prioridades['Diseñar']);
  print(prioridades.containsKey('Programar'));
}
```

Resultado esperado:

```text
1
false
```

La consulta de una clave inexistente devuelve `null`. Veremos cómo tratar valores nulos en la sección 3.8.

**Ejercicio:** añade una tarea a la lista, recórrela y muestra solo los nombres que tengan más de seis caracteres. Puedes usar `tarea.length` para consultar la longitud del texto.

## 3.6. Funciones

Una función agrupa instrucciones y puede recibir datos y devolver un resultado:

```dart
int tareasRestantes(int total, int completadas) {
  return total - completadas;
}

void main() {
  final restantes = tareasRestantes(5, 2);
  print('Quedan $restantes tareas');
}
```

Resultado esperado:

```text
Quedan 3 tareas
```

La función recibe dos parámetros `int` y devuelve otro `int`. Su implementación es deliberadamente sencilla: no valida que las cantidades sean coherentes.

Para una expresión única puede usarse la sintaxis abreviada `=>`:

```dart
String saludo(String nombre) => 'Hola, $nombre';

void main() {
  print(saludo('Ana'));
}
```

Resultado esperado:

```text
Hola, Ana
```

### Parámetros con nombre

Los parámetros con nombre hacen más explícita una llamada. Pueden ser obligatorios con `required` o tener un valor predeterminado:

```dart
String describirTarea({required String titulo, bool completada = false}) {
  final estado = completada ? 'completada' : 'pendiente';
  return '$titulo: $estado';
}

void main() {
  print(describirTarea(titulo: 'Diseñar'));
  print(describirTarea(titulo: 'Probar', completada: true));
}
```

Resultado esperado:

```text
Diseñar: pendiente
Probar: completada
```

La expresión `condicion ? valorSiEsVerdadero : valorSiEsFalso` selecciona uno de los dos valores. En Flutter encontrarás con frecuencia parámetros con nombre al configurar widgets.

## 3.7. Clases y objetos

Una clase permite agrupar datos y comportamiento. Cada objeto creado a partir de ella es una instancia:

```dart
class Tarea {
  final String titulo;
  bool completada;

  Tarea({required this.titulo, this.completada = false});

  void completar() {
    completada = true;
  }
}

void main() {
  final tarea = Tarea(titulo: 'Probar la aplicación');
  print('${tarea.titulo}: ${tarea.completada}');

  tarea.completar();
  print('${tarea.titulo}: ${tarea.completada}');
}
```

Resultado esperado:

```text
Probar la aplicación: false
Probar la aplicación: true
```

`Tarea(...)` es el constructor. La sintaxis `this.titulo` inicializa el atributo con el argumento recibido. El título es `final`, mientras que `completada` puede cambiar. La variable local `tarea` es `final`, pero el objeto al que apunta sigue teniendo estado modificable.

**Ejercicio:** crea dos tareas, completa solo una y muestra el estado de ambas.

## 3.8. Seguridad frente a valores nulos

Por defecto, una variable de tipo `String` no admite `null`. Añadir `?` al tipo indica que el valor puede ser nulo: `String?`.

```dart
void main() {
  String? descripcion;
  print(descripcion ?? 'Sin descripción');

  descripcion = 'Preparar la pantalla inicial';
  print(descripcion);
}
```

Resultado esperado:

```text
Sin descripción
Preparar la pantalla inicial
```

El operador `??` utiliza el valor de la derecha si el de la izquierda es `null`. Para acceder de forma segura a un miembro de un valor que podría ser nulo, puedes usar `?.`:

```dart
void main() {
  String? descripcion;
  final longitud = descripcion?.length;
  print(longitud ?? 0);
}
```

Resultado esperado:

```text
0
```

Si `descripcion` es `null`, `descripcion?.length` también produce `null`. Otra opción es comprobar explícitamente el valor antes de usarlo:

```dart
void mostrarDescripcion(String? descripcion) {
  if (descripcion != null) {
    print('Longitud: ${descripcion.length}');
  } else {
    print('No hay descripción');
  }
}

void main() {
  mostrarDescripcion('Revisar');
  mostrarDescripcion(null);
}
```

Resultado esperado:

```text
Longitud: 7
No hay descripción
```

Evita usar `!` para afirmar que un valor no es nulo salvo que realmente puedas garantizarlo: si el valor es `null`, se producirá un error en ejecución.

## 3.9. Operaciones asíncronas

Algunas operaciones, como consultar un servicio, necesitan tiempo para completarse. Un `Future<T>` representa un resultado de tipo `T` que estará disponible más adelante o una operación que puede terminar con un error.

```dart
Future<String> cargarMensaje() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Datos disponibles';
}

Future<void> main() async {
  print('Inicio de la carga');
  final mensaje = await cargarMensaje();
  print(mensaje);
  print('Fin');
}
```

Resultado esperado:

```text
Inicio de la carga
Datos disponibles
Fin
```

Tras el primer mensaje hay una pausa aproximada de un segundo. `async` permite utilizar `await` dentro de la función; `await` espera el resultado sin bloquear el hilo mientras la operación está pendiente. Este ejemplo simula una espera: no accede a Internet.

Las operaciones asíncronas también pueden fallar. Un `try`/`catch` permite gestionar el error:

```dart
Future<String> cargarMensaje() async {
  throw Exception('No se pudieron cargar los datos');
}

Future<void> main() async {
  try {
    final mensaje = await cargarMensaje();
    print(mensaje);
  } catch (error) {
    print('Error al cargar: $error');
  }
}
```

**Resultado esperado:** se muestra una línea que comienza por `Error al cargar:` e incluye el mensaje de la excepción. En el capítulo de datos y servicios aplicaremos estas ideas a operaciones reales y a la interfaz.

## 3.10. Ejercicio de integración

Crea un programa independiente que:

1. Defina una clase `Tarea` con un título y un indicador de si está completada.
2. Cree una lista con al menos tres tareas, algunas completadas y otras pendientes.
3. Recorra la lista y muestre el título y el estado de cada tarea.
4. Cuente y muestre cuántas tareas quedan pendientes.

**Comprobación:** cambia el estado de una tarea y vuelve a ejecutar el programa. El número de pendientes debe reflejar ese cambio. Puedes reutilizar las ideas y el código de las secciones anteriores; no necesitas crear una aplicación Flutter.

## 3.11. Resumen y siguiente paso

Has practicado los tipos básicos de Dart, el control de flujo, las colecciones, las funciones, las clases, la seguridad frente a nulos y la programación asíncrona. No necesitas memorizar toda la sintaxis: volveremos a utilizarla y ampliarla al desarrollar la aplicación.

En el capítulo 4 crearemos el primer proyecto Flutter local y lo ejecutaremos en Chrome.

**Referencia:** [documentación oficial de Dart](https://dart.dev/).

[Volver al índice](README.md)
