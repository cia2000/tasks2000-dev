# 10. Calidad y pruebas

La calidad de una aplicación no depende solo de que funcione en una ejecución concreta. También requiere comprobar su comportamiento, revisar el código y evaluar si la interfaz es comprensible y utilizable en diferentes condiciones.

En este capítulo crearemos un proyecto pequeño para practicar análisis estático, pruebas unitarias y pruebas de widgets. Después revisaremos aspectos de accesibilidad y documentación.

## 10.1. Objetivos y requisitos

Al finalizar podrás:

- Ejecutar el formateador y el análisis estático.
- Crear y ejecutar una prueba unitaria y una prueba de widgets.
- Relacionar requisitos sencillos con comprobaciones observables.
- Realizar una revisión básica de accesibilidad y adaptación.
- Documentar cómo ejecutar y probar un proyecto.

Necesitas Flutter y VS Code configurados como en el capítulo 2. El ejemplo utiliza `material_ui` y se ejecutará en Chrome. Los comandos de proyecto se ejecutan desde la carpeta que contiene `pubspec.yaml`.

Crearemos un proyecto nuevo para conservar intactos los ejemplos anteriores. Para seguir el capítulo necesitarás conexión a Internet al resolver dependencias.

## 10.2. Preparar el proyecto

Abre una terminal en la carpeta donde guardas tus proyectos y ejecuta:

```bash
flutter create calidad_ejemplo
```

Entra en la carpeta creada y añade el paquete Material:

```bash
cd calidad_ejemplo
```

```bash
flutter pub add material_ui
```

Abre la carpeta `calidad_ejemplo` en VS Code. El proyecto generado incluye normalmente `flutter_test` en `dev_dependencies`, dentro de `pubspec.yaml`. Comprueba que está presente:

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
```

Si ya aparece, no dupliques la sección. Si no está, añádelo dentro de la sección `dev_dependencies` existente y ejecuta `flutter pub get`.

Vamos a implementar un contador con estos requisitos:

1. El valor inicial es cero.
2. Al pulsar **Incrementar**, el valor aumenta en uno.
3. Al pulsar **Reiniciar**, el valor vuelve a cero.

## 10.3. Código de la aplicación

Crea `lib/contador.dart` con este contenido:

```dart
class Contador {
  int _valor = 0;

  int get valor => _valor;

  void incrementar() {
    _valor++;
  }

  void reiniciar() {
    _valor = 0;
  }
}
```

Sustituye todo `lib/main.dart` por:

```dart
import 'package:material_ui/material_ui.dart';

import 'contador.dart';

void main() {
  runApp(const AplicacionContador());
}

class AplicacionContador extends StatelessWidget {
  const AplicacionContador({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaContador(),
    );
  }
}

class PantallaContador extends StatefulWidget {
  const PantallaContador({super.key});

  @override
  State<PantallaContador> createState() => _PantallaContadorState();
}

class _PantallaContadorState extends State<PantallaContador> {
  final _contador = Contador();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Valor: ${_contador.valor}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _contador.incrementar();
                  });
                },
                child: const Text('Incrementar'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    _contador.reiniciar();
                  });
                },
                child: const Text('Reiniciar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

Ejecuta la aplicación en Chrome:

```bash
flutter run -d chrome
```

**Resultado esperado:** aparece `Valor: 0`. Pulsa **Incrementar** dos veces: debe mostrar `Valor: 2`. Pulsa **Reiniciar**: debe volver a `Valor: 0`.

Detén la aplicación con `q` en la terminal o desde VS Code antes de continuar. La lógica del contador está separada de la interfaz para poder probarla por sí sola.

## 10.4. Formato y análisis estático

El formato uniforme facilita la lectura y reduce diferencias innecesarias entre archivos. Desde la raíz del proyecto:

```bash
dart format lib test
```

El comando **puede modificar archivos** de `lib/` y `test/`. Revisa sus cambios. Si la terminal no encuentra `dart`, revisa que la carpeta `bin` del SDK de Flutter esté en el `PATH` y abre una terminal nueva.

Después ejecuta:

```bash
flutter analyze
```

El análisis estático examina el código sin ejecutar los recorridos de la aplicación. Puede encontrar errores, advertencias y reglas de estilo. El resultado depende de la versión de las herramientas y de la configuración del proyecto.

**Resultado esperado:** los archivos de este ejemplo no producen errores. El proyecto generado puede incluir otros archivos o reglas con avisos; lee cada mensaje y su ruta antes de corregirlo. Un análisis sin incidencias no demuestra que la aplicación cumpla todos sus requisitos.

## 10.5. Prueba unitaria

Una **prueba unitaria** comprueba una unidad de lógica de forma aislada. En este caso verificaremos la clase `Contador`, sin construir la interfaz.

Crea `test/contador_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';

import 'package:calidad_ejemplo/contador.dart';

void main() {
  test('el contador empieza en cero', () {
    final contador = Contador();

    expect(contador.valor, 0);
  });

  test('incrementar aumenta el valor en uno', () {
    final contador = Contador();

    contador.incrementar();
    contador.incrementar();

    expect(contador.valor, 2);
  });

  test('reiniciar devuelve el valor a cero', () {
    final contador = Contador();
    contador.incrementar();

    contador.reiniciar();

    expect(contador.valor, 0);
  });
}
```

Ejecuta:

```bash
flutter test test/contador_test.dart
```

**Resultado esperado:** pasan tres pruebas. `test` define cada caso y `expect` comprueba el valor obtenido frente al esperado. El contador se crea de nuevo en cada prueba para que una no dependa de otra.

El import con `package:` utiliza el nombre del proyecto, `calidad_ejemplo`, para localizar `lib/contador.dart`. Si has elegido otro nombre de proyecto, adapta ese import.

## 10.6. Prueba de widgets

Una **prueba de widgets** construye una parte de la interfaz en el entorno de pruebas de Flutter. Permite buscar elementos, simular acciones y comprobar lo que se muestra, sin sustituir todas las pruebas en un navegador o dispositivo real.

El proyecto generado puede contener `test/widget_test.dart` con una prueba de la plantilla original. Como hemos sustituido esa aplicación, reemplaza **todo el contenido** de ese archivo por el siguiente. Si deseas conservar la prueba generada, guárdala fuera del proyecto antes de reemplazarla.

```dart
import 'package:flutter_test/flutter_test.dart';

import 'package:calidad_ejemplo/main.dart';

void main() {
  testWidgets('incrementa y reinicia el contador', (tester) async {
    await tester.pumpWidget(const AplicacionContador());

    expect(find.text('Valor: 0'), findsOneWidget);

    await tester.tap(find.text('Incrementar'));
    await tester.pump();
    expect(find.text('Valor: 1'), findsOneWidget);

    await tester.tap(find.text('Incrementar'));
    await tester.pump();
    expect(find.text('Valor: 2'), findsOneWidget);

    await tester.tap(find.text('Reiniciar'));
    await tester.pump();
    expect(find.text('Valor: 0'), findsOneWidget);
  });
}
```

Ejecuta:

```bash
flutter test test/widget_test.dart
```

**Resultado esperado:** pasa una prueba de widgets. `pumpWidget` construye la aplicación; `find.text` localiza los textos; `tap` simula pulsaciones y `pump` permite procesar la actualización de la interfaz.

Después ejecuta todas las pruebas:

```bash
flutter test
```

Deberían pasar las tres pruebas unitarias y la prueba de widgets. Si existen otras pruebas en el proyecto, también se ejecutarán.

## 10.7. Comprobar un fallo

Para observar cómo se presenta una prueba fallida:

1. En `test/contador_test.dart`, cambia temporalmente la expectativa del primer caso de `0` a `1`.
2. Ejecuta `flutter test test/contador_test.dart`.
3. Comprueba que la salida identifica la prueba y muestra el valor esperado y el obtenido.
4. Recupera la expectativa `0` y vuelve a ejecutar las pruebas.

**Resultado esperado:** el primer intento falla de forma intencionada y, tras restaurar el valor, las tres pruebas vuelven a pasar. No dejes el cambio temporal en el proyecto.

Una prueba puede pasar y aun así no cubrir todos los casos. Diseña los casos a partir de los requisitos y de los riesgos, no solo para obtener un resultado verde.

## 10.8. Requisitos y comprobaciones

| Requisito | Comprobación automática | Revisión adicional |
| --- | --- | --- |
| El contador empieza en cero. | Prueba unitaria y de widgets. | Comprobar el primer inicio de la aplicación. |
| Incrementar suma uno. | Prueba unitaria y pulsaciones simuladas. | Probar el botón con ratón, teclado y, cuando corresponda, pantalla táctil. |
| Reiniciar vuelve a cero. | Prueba unitaria y de widgets. | Comprobar que la acción y su resultado son comprensibles. |

Las pruebas unitarias comprueban la lógica; las de widgets comprueban la interacción con una interfaz construida para la prueba. Las pruebas manuales y de integración permiten investigar otros aspectos del entorno real.

## 10.9. Accesibilidad y adaptación

Ejecuta de nuevo la aplicación en Chrome y revisa:

1. **Teclado:** recorre los botones con el tabulador, comprueba que el foco se distingue y activa cada acción con el teclado.
2. **Tamaño:** reduce la anchura y la altura de la ventana; comprueba que el contenido sigue siendo visible o desplazable.
3. **Texto:** amplía el texto o el zoom disponible y revisa que no se recorte ni se solape.
4. **Claridad:** comprueba que las etiquetas describen las acciones y que el valor no depende solo del color.
5. **Tecnologías de asistencia:** cuando dispongas de ellas, revisa nombres, orden y comunicación de cambios con un lector de pantalla en las plataformas que quieras soportar.

Anota el dispositivo, el navegador, el tamaño aproximado y los pasos para reproducir cualquier problema. Estas comprobaciones son una base, no una certificación de accesibilidad ni un sustituto de la evaluación con personas usuarias.

## 10.10. Documentar el proyecto

Un `README.md` útil debería explicar, al menos:

- Qué hace la aplicación y qué requisitos de entorno necesita.
- Cómo obtener dependencias y ejecutar la aplicación.
- Cómo ejecutar el análisis y las pruebas.
- Qué plataformas se han probado y qué limitaciones se conocen.

Por ejemplo, para este proyecto se pueden documentar:

```bash
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

Indica también la versión de Flutter utilizada cuando sea relevante para reproducir el entorno.

## 10.11. Ejercicios y comprobación final

1. Añade una operación para decrementar el contador y define primero qué debe suceder por debajo de cero.
2. Escribe una prueba unitaria para la regla elegida.
3. Añade el botón correspondiente y amplía la prueba de widgets.
4. Ejecuta `dart format lib test`, `flutter analyze` y `flutter test`; revisa los resultados.

Antes de continuar, verifica que:

- [ ] Has ejecutado la aplicación y comprobado los tres requisitos iniciales.
- [ ] El análisis y las pruebas terminan sin errores pendientes del ejemplo.
- [ ] Has observado y corregido el fallo intencionado.
- [ ] Has revisado teclado, tamaño y texto ampliado.
- [ ] Has documentado las limitaciones o problemas encontrados.

En el capítulo 11 prepararemos el entorno Android y la ejecución de la aplicación en esa plataforma.

**Referencias:** [pruebas en Flutter](https://docs.flutter.dev/testing/overview), [pruebas unitarias](https://docs.flutter.dev/cookbook/testing/unit/introduction), [pruebas de widgets](https://docs.flutter.dev/cookbook/testing/widget/introduction) y [accesibilidad](https://docs.flutter.dev/ui/accessibility).

[Volver al índice](README.md)
