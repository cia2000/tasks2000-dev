import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/features/objectives/objectives_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';

void main() {
  testWidgets('crea y edita objetivos distinguiendo nombres repetidos', (
    tester,
  ) async {
    final objectives = <Map<String, dynamic>>[
      {'id': 'identificador-1', 'name': 'Curso', 'priority': 'HIGH'},
      {'id': 'identificador-2', 'name': 'Curso', 'priority': 'LOW'},
    ];
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.method == 'GET') {
          return http.Response(jsonEncode(objectives), 200);
        }
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        if (request.method == 'POST') {
          objectives.add({'id': 'identificador-3', ...body});
          return http.Response(jsonEncode(objectives.last), 201);
        }
        final index = objectives.indexWhere(
          (item) => item['id'] == request.url.pathSegments.last,
        );
        objectives[index].addAll(body);
        return http.Response(jsonEncode(objectives[index]), 200);
      }),
    );
    addTearDown(api.close);
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(home: ObjectivesPage(api: api)));
    await tester.pumpAndSettle();
    expect(find.text('Curso'), findsNWidgets(2));
    expect(find.text('identificador-1'), findsOneWidget);
    expect(find.text('identificador-2'), findsOneWidget);

    await tester.tap(find.text('Crear objetivo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar objetivo'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce un nombre.'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '  Trabajo  ');
    await tester.tap(find.text('Guardar objetivo'));
    await tester.pumpAndSettle();
    expect(objectives.last['name'], 'Trabajo');
    expect(find.text('Trabajo'), findsOneWidget);

    await tester.tap(find.text('Editar').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Curso actualizado');
    await tester.tap(find.text('Alta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Baja').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar objetivo'));
    await tester.pumpAndSettle();
    expect(objectives.first['name'], 'Curso actualizado');
    expect(objectives.first['priority'], 'LOW');
    expect(objectives[1]['name'], 'Curso');
    expect(tester.takeException(), isNull);
  });

  testWidgets('distingue error de carga de lista vacía y permite recargar', (
    tester,
  ) async {
    var fail = true;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((_) async {
        return fail ? http.Response('error', 503) : http.Response('[]', 200);
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(MaterialApp(home: ObjectivesPage(api: api)));
    await tester.pumpAndSettle();
    expect(find.textContaining('No se pudieron cargar'), findsOneWidget);
    expect(find.text('No hay objetivos.'), findsNothing);
    fail = false;
    await tester.tap(find.text('Volver a cargar'));
    await tester.pumpAndSettle();
    expect(find.text('No hay objetivos.'), findsOneWidget);
  });

  testWidgets('resultado incierto bloquea reenvío y permite consultar lista', (
    tester,
  ) async {
    var posts = 0;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.method == 'GET') return http.Response('[]', 200);
        posts++;
        throw http.ClientException('respuesta perdida');
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(MaterialApp(home: ObjectivesPage(api: api)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear objetivo'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Curso');
    await tester.tap(find.text('Guardar objetivo'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('El cambio puede haberse realizado'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<ElevatedButton>(
            find.widgetWithText(ElevatedButton, 'Guardar objetivo'),
          )
          .onPressed,
      isNull,
    );
    expect(posts, 1);
    await tester.tap(find.text('Volver a la lista'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Consulta la lista antes'), findsOneWidget);
    expect(posts, 1);
  });
}
