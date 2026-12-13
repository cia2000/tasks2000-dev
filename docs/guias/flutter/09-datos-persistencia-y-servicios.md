# 9. Datos, persistencia y servicios

En una aplicación, los datos pueden proceder de valores definidos en el código, del almacenamiento del dispositivo o de un servicio remoto. En este capítulo practicaremos la conversión de datos JSON, el almacenamiento local de una preferencia y la consulta de una API HTTP.

Los ejemplos son independientes: no comparten estado ni forman todavía una aplicación completa. La consulta HTTP necesita conexión a Internet y depende de un servicio externo.

## 9.1. Objetivos y requisitos

Al finalizar podrás:

- Convertir datos entre JSON y objetos Dart sencillos.
- Guardar y recuperar una preferencia local.
- Consultar una API HTTP y gestionar carga, éxito y error.
- Reconocer algunas diferencias entre web y Android y precauciones de privacidad.

Necesitas un proyecto Flutter local con `material_ui` y Chrome configurados. Ejecuta los comandos de este capítulo desde la raíz del proyecto, donde se encuentra `pubspec.yaml`. Antes de sustituir `lib/main.dart`, guarda una copia si deseas conservar el ejemplo anterior.

## 9.2. Datos locales y remotos

| Origen | Ejemplo | Consideraciones |
| --- | --- | --- |
| Memoria | Una lista creada durante la ejecución. | Se pierde al reiniciar la aplicación. |
| Almacenamiento local | Una preferencia guardada en el dispositivo o navegador. | Puede recuperarse entre ejecuciones, pero depende de la plataforma y sus datos pueden borrarse. |
| Servicio remoto | Datos consultados mediante HTTP. | Depende de la conexión, del servicio y de sus reglas de acceso. |

Estas opciones pueden combinarse. La elección depende, entre otras cosas, del tipo de información, su sensibilidad, el acceso sin conexión y la necesidad de compartirla entre dispositivos.

## 9.3. JSON y modelos Dart

**JSON** es un formato de intercambio de datos basado en texto. Un objeto JSON contiene pares de clave y valor; sus valores pueden incluir texto, números, booleanos, listas, otros objetos o `null`.

Por ejemplo:

```json
{"id": 1, "titulo": "Preparar la pantalla"}
```

En Dart, `jsonDecode` convierte texto JSON en estructuras de Dart; `jsonEncode` realiza la conversión inversa. Un modelo propio ayuda a dar nombre y tipo a los datos que utiliza la aplicación.

### Ejemplo independiente en DartPad

Selecciona un ejemplo de **Dart** en [DartPad](https://dartpad.dev/), sustituye su contenido y ejecútalo:

```dart
import 'dart:convert';

class Nota {
  const Nota({required this.id, required this.titulo});

  final int id;
  final String titulo;

  factory Nota.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final titulo = json['titulo'];
    if (id is! int || titulo is! String) {
      throw const FormatException('Datos de nota no válidos');
    }
    return Nota(id: id, titulo: titulo);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
      };
}

void main() {
  const texto = '{"id": 1, "titulo": "Preparar la pantalla"}';
  final datos = jsonDecode(texto) as Map<String, dynamic>;
  final nota = Nota.fromJson(datos);

  print('${nota.id}: ${nota.titulo}');
  print(jsonEncode(nota.toJson()));
}
```

**Resultado esperado:** se muestra `1: Preparar la pantalla` y, en la siguiente línea, una representación JSON con los mismos datos.

`fromJson` comprueba los tipos que necesita el modelo. Si el JSON no es válido, no contiene un objeto o sus campos no tienen los tipos esperados, se producirá un error; una aplicación real debe tratarlo y comunicar una situación comprensible a la persona usuaria.

**Prueba:** cambia el valor de `id` por un texto y ejecuta de nuevo. Observa el error de formato. Después recupera el número.

## 9.4. Persistencia local de preferencias

Guardar un valor en una variable no garantiza que permanezca tras cerrar la aplicación. Para preferencias sencillas, como una opción de visualización, podemos utilizar el paquete [`shared_preferences`](https://pub.dev/packages/shared_preferences).

Este paquete no es una base de datos general ni un almacén seguro para secretos o datos sensibles. La disponibilidad y conservación de los datos dependen de la plataforma: por ejemplo, borrar los datos del navegador puede eliminar las preferencias web.

### Preparar la dependencia

Desde la raíz del proyecto ejecuta:

```bash
flutter pub add shared_preferences
```

El comando añade una versión compatible a `pubspec.yaml` y resuelve las dependencias. Si falla, revisa el mensaje y los requisitos de la versión del paquete. Después de añadir dependencias, detén y vuelve a iniciar la aplicación.

### Ejemplo: guardar un nombre de presentación

Sustituye todo `lib/main.dart` por:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MaterialApp(home: PantallaPreferencia()));
}

class PantallaPreferencia extends StatefulWidget {
  const PantallaPreferencia({super.key});

  @override
  State<PantallaPreferencia> createState() => _PantallaPreferenciaState();
}

class _PantallaPreferenciaState extends State<PantallaPreferencia> {
  static const _clave = 'nombre_presentacion';
  final _preferencias = SharedPreferencesAsync();
  final _controlador = TextEditingController();
  bool _ocupado = true;
  String? _mensaje;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _cargar() async {
    try {
      final nombre = await _preferencias.getString(_clave);
      if (!mounted) return;
      setState(() {
        _controlador.text = nombre ?? '';
        _mensaje = nombre == null ? 'No hay un nombre guardado.' : null;
        _ocupado = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _mensaje = 'No se pudo leer la preferencia.';
        _ocupado = false;
      });
    }
  }

  Future<void> _guardar() async {
    setState(() {
      _ocupado = true;
      _mensaje = null;
    });
    try {
      await _preferencias.setString(_clave, _controlador.text.trim());
      if (!mounted) return;
      setState(() {
        _mensaje = 'Nombre guardado.';
        _ocupado = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _mensaje = 'No se pudo guardar la preferencia.';
        _ocupado = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferencia local')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _controlador,
                  enabled: !_ocupado,
                  decoration: const InputDecoration(
                    labelText: 'Nombre de presentación',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _ocupado ? null : _guardar,
                  child: const Text('Guardar'),
                ),
                const SizedBox(height: 16),
                if (_ocupado)
                  const Center(child: CircularProgressIndicator())
                else if (_mensaje != null)
                  Text(_mensaje!),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### Comprueba la persistencia

1. Ejecuta la aplicación en Chrome. Si no hay un valor guardado, aparece «No hay un nombre guardado».
2. Escribe un nombre de presentación y pulsa **Guardar**. Debe aparecer «Nombre guardado».
3. Detén la aplicación y vuelve a ejecutarla con el mismo navegador y perfil. El nombre debería recuperarse.
4. Cambia el nombre y repite la comprobación.

La persistencia es local al entorno de almacenamiento de la aplicación: no implica sincronización entre navegadores, perfiles o dispositivos. La clave podría tener ya un valor de una ejecución anterior.

`SharedPreferencesAsync` permite leer y escribir de forma asíncrona. `initState` inicia la lectura cuando se crea el estado; `mounted` evita actualizarlo si la pantalla ya se ha eliminado. El controlador se libera en `dispose`.

## 9.5. HTTP y APIs

Una **API HTTP** permite solicitar o enviar información a un servicio. Una petición `GET` suele utilizarse para recuperar datos. La respuesta incluye, entre otros elementos, un código de estado y un cuerpo que puede contener JSON.

Un código `200` indica éxito para la petición que realizaremos; otros códigos requieren tratamiento según el contrato de la API. Además, pueden producirse errores de conexión, tiempos de espera o respuestas con datos inesperados.

### Preparar la dependencia

Desde la raíz del proyecto ejecuta:

```bash
flutter pub add http
```

Detén y vuelve a iniciar la aplicación después de añadir la dependencia. Consulta [`http` en pub.dev](https://pub.dev/packages/http) si necesitas revisar sus requisitos.

### Ejemplo: consultar un recurso

El ejemplo utiliza `https://jsonplaceholder.typicode.com/todos/1`, un servicio público de datos de prueba. Su disponibilidad y contenido pueden cambiar; no envíes información personal a este servicio.

Sustituye todo `lib/main.dart` por:

```dart
import 'dart:convert';
import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(home: PantallaConsulta()));
}

class TareaRemota {
  const TareaRemota({required this.titulo, required this.completada});

  final String titulo;
  final bool completada;

  factory TareaRemota.fromJson(Map<String, dynamic> json) {
    final titulo = json['title'];
    final completada = json['completed'];
    if (titulo is! String || completada is! bool) {
      throw const FormatException('Datos de tarea no válidos');
    }
    return TareaRemota(titulo: titulo, completada: completada);
  }
}

class PantallaConsulta extends StatefulWidget {
  const PantallaConsulta({super.key});

  @override
  State<PantallaConsulta> createState() => _PantallaConsultaState();
}

class _PantallaConsultaState extends State<PantallaConsulta> {
  bool _cargando = false;
  TareaRemota? _tarea;
  String? _error;

  Future<void> _consultar() async {
    setState(() {
      _cargando = true;
      _tarea = null;
      _error = null;
    });

    try {
      final respuesta = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/todos/1'))
          .timeout(const Duration(seconds: 10));

      if (respuesta.statusCode != 200) {
        throw Exception('Respuesta HTTP ${respuesta.statusCode}');
      }

      final datos = jsonDecode(utf8.decode(respuesta.bodyBytes));
      if (datos is! Map<String, dynamic>) {
        throw const FormatException('Se esperaba un objeto JSON');
      }
      final tarea = TareaRemota.fromJson(datos);

      if (!mounted) return;
      setState(() {
        _tarea = tarea;
      });
    } on TimeoutException {
      if (!mounted) return;
      setState(() {
        _error = 'La consulta ha tardado demasiado. Vuelve a intentarlo.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'No se pudieron obtener los datos. Vuelve a intentarlo.';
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
    final tarea = _tarea;
    return Scaffold(
      appBar: AppBar(title: const Text('Consulta HTTP')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_cargando)
                  const Center(child: CircularProgressIndicator())
                else if (_error != null)
                  Text(_error!)
                else if (tarea != null)
                  Text(
                    '${tarea.titulo}\n'
                    'Completada: ${tarea.completada ? "sí" : "no"}',
                  )
                else
                  const Text('Todavía no se han solicitado datos.'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _cargando ? null : _consultar,
                  child: const Text('Consultar tarea'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### Comprueba la consulta

1. Ejecuta la aplicación en Chrome y pulsa **Consultar tarea**.
2. Mientras se realiza la petición se muestra un indicador y el botón queda deshabilitado. Si la respuesta es muy rápida, el indicador puede aparecer solo un instante.
3. Si la consulta tiene éxito, se muestran el título recibido y si la tarea está completada.
4. Prueba de nuevo sin conexión o con una dirección inexistente y comprueba que aparece un mensaje de error. Restaura la conexión o la dirección después de la prueba.

La función comprueba el código HTTP y la forma de los datos antes de crear `TareaRemota`. Se muestran mensajes generales para no exponer detalles técnicos a la persona usuaria; durante el desarrollo se pueden registrar diagnósticos apropiados sin incluir información sensible.

`timeout` limita cuánto espera la interfaz por el resultado; **no garantiza que la petición subyacente se cancele**. Una aplicación de producción puede necesitar gestionar además cancelación, reintentos y ciclo de vida del cliente HTTP.

## 9.6. Web, Android y CORS

En **web**, el navegador aplica restricciones de origen cruzado. Aunque una URL funcione al abrirla directamente, una aplicación Flutter Web puede no poder leer su respuesta si el servidor no permite ese origen mediante **CORS**. Esta política debe configurarse en el servidor cuando corresponda; no debe desactivarse la seguridad del navegador como solución de producción.

En **Android**, el acceso a la red requiere la configuración y los permisos correspondientes. La preparación del proyecto y las pruebas Android se tratarán en el capítulo 11. Una consulta que funciona en web debe comprobarse también en Android, y viceversa.

## 9.7. Privacidad y seguridad

- Utiliza HTTPS para comunicaciones que deban protegerse en tránsito.
- No incluyas contraseñas, tokens secretos o claves privadas en el código de la aplicación ni en preferencias sencillas: el código y los datos del cliente pueden quedar expuestos.
- Minimiza los datos personales enviados o almacenados y define cuánto tiempo deben conservarse.
- Valida las respuestas y trata los errores; no presupongas que una red o un servicio siempre estarán disponibles.
- Para datos sensibles, autenticación y almacenamiento seguro, selecciona mecanismos adecuados a cada plataforma y a los requisitos de la aplicación.

## 9.8. Problemas frecuentes

| Problema | Qué comprobar |
| --- | --- |
| No se encuentra un paquete. | Ejecuta el `flutter pub add` correspondiente desde la raíz, revisa `pubspec.yaml` y reinicia la aplicación. |
| La preferencia no aparece tras reiniciar. | Comprueba que se guardó correctamente y que utilizas el mismo navegador y perfil; revisa si se han borrado los datos del sitio. |
| La consulta HTTP falla en web. | Revisa la conexión, la disponibilidad del servicio y los errores de red o CORS en las herramientas del navegador. |
| Aparece un error de formato. | Comprueba el cuerpo de la respuesta y los tipos esperados por el modelo; el servicio puede haber cambiado. |
| La consulta tarda demasiado. | Revisa la conectividad y vuelve a intentarlo. El tiempo máximo de espera del ejemplo es de diez segundos. |

## 9.9. Ejercicios y comprobación final

1. En el ejemplo JSON, añade un campo booleano al modelo y comprueba su conversión en ambos sentidos.
2. En la preferencia local, añade una acción para borrar el valor guardado con `remove` y comprueba el resultado tras reiniciar.
3. En la consulta HTTP, prueba otro identificador del mismo servicio y comprueba que se actualiza el contenido.
4. Anota qué ocurre si la respuesta no es la esperada y qué mensaje recibe la persona usuaria.

Antes de continuar, verifica que:

- [ ] Has ejecutado el ejemplo JSON y probado un dato incorrecto.
- [ ] Has guardado y recuperado una preferencia local.
- [ ] Has comprobado la carga y, si el servicio está disponible, el resultado de la consulta HTTP.
- [ ] Has provocado o revisado al menos una situación de error.
- [ ] Puedes explicar por qué la persistencia local no equivale a sincronización y por qué web puede estar sujeta a CORS.

En el capítulo 10 abordaremos calidad y pruebas.

**Referencias:** [serialización JSON](https://docs.flutter.dev/data-and-backend/serialization/json), [almacenamiento clave-valor](https://docs.flutter.dev/cookbook/persistence/key-value) y [consulta de datos por red](https://docs.flutter.dev/cookbook/networking/fetch-data).

[Volver al índice](README.md)
