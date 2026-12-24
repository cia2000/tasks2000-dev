import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/app.dart';
import 'package:tasks2000_client/config/app_config.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';
import 'package:tasks2000_client/services/task_api.dart';

void main() {
  testWidgets('tarjetas muestran objetivo, ausencia y fallo recuperable', (
    tester,
  ) async {
    var fail = true;
    final tasks = [
      {'id': '1', 'title': 'Con objetivo'},
      {'id': '2', 'title': 'Sin vincular'},
      {'id': '3', 'title': 'Consulta fallida'},
    ];
    final taskApi = TaskApi(
      'http://example.test',
      client: MockClient((_) async => http.Response(jsonEncode(tasks), 200)),
    );
    final cycle2Api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        final id = request.url.pathSegments[3];
        if (id == '3' && fail) return http.Response('', 503);
        return http.Response(
          jsonEncode({
            'objective': id == '1'
                ? {'id': 'goal-1', 'name': 'Curso', 'priority': 'HIGH'}
                : null,
          }),
          200,
        );
      }),
    );
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: taskApi,
        cycle2Api: cycle2Api,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Objetivo: Curso'), findsOneWidget);
    expect(find.text('Objetivo: sin objetivo'), findsNothing);
    expect(find.text('Objetivo: no se pudo consultar.'), findsOneWidget);
    fail = false;
    await tester.ensureVisible(find.text('Reintentar'));
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Objetivo: sin objetivo'), findsNothing);
    expect(find.text('Objetivo: no se pudo consultar.'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tarjeta actualiza el objetivo tras cambiar la asociación', (
    tester,
  ) async {
    Map<String, String>? current;
    const goal = {'id': 'goal-1', 'name': 'Curso', 'priority': 'HIGH'};
    final taskApi = TaskApi(
      'http://example.test',
      client: MockClient(
        (_) async => http.Response('[{"id":"1","title":"Tarea"}]', 200),
      ),
    );
    final cycle2Api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path == '/api/v1/objectives') {
          return http.Response(jsonEncode([goal]), 200);
        }
        if (request.method == 'PUT') current = goal;
        return http.Response(jsonEncode({'objective': current}), 200);
      }),
    );
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: taskApi,
        cycle2Api: cycle2Api,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Objetivo: sin objetivo'), findsNothing);
    await tester.ensureVisible(find.text('Objetivo'));
    await tester.tap(find.text('Objetivo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elegir objetivo'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('ID: goal-1'));
    await tester.tap(find.text('Confirmar selección'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar asociación'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Objetivo: Curso'), findsOneWidget);
  });
}
