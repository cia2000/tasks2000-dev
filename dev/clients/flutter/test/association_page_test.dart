import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/features/objectives/association_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';

const goals = [
  {'id': 'goal-1', 'name': 'Curso', 'priority': 'HIGH'},
  {'id': 'goal-2', 'name': 'Curso', 'priority': 'LOW'},
];

void main() {
  for (final isAppointment in [false, true]) {
    testWidgets(
      '${isAppointment ? "Cita" : "Tarea"}: asociar, cambiar y desvincular',
      (tester) async {
        Map<String, String>? current;
        final writes = <Object?>[];
        final api = Cycle2Api(
          'http://example.test',
          client: MockClient((request) async {
            if (request.url.path == '/api/v1/objectives') {
              return http.Response(jsonEncode(goals), 200);
            }
            expect(
              request.url.path,
              isAppointment
                  ? '/api/v1/appointments/item-1/objective'
                  : '/api/v1/tasks/item-1/objective',
            );
            if (request.method == 'PUT') {
              final id = (jsonDecode(
                request.body,
              ) as Map<String, dynamic>)['objectiveId'];
              writes.add(id);
              current = id == null
                  ? null
                  : goals.firstWhere((goal) => goal['id'] == id);
            }
            return http.Response(jsonEncode({'objective': current}), 200);
          }),
        );
        addTearDown(api.close);
        await tester.binding.setSurfaceSize(const Size(360, 800));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.pumpWidget(
          MaterialApp(
            home: AssociationPage(
              api: api,
              itemId: 'item-1',
              itemTitle: 'Elemento',
              isAppointment: isAppointment,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Sin objetivo'), findsNWidgets(2));
        await tester.tap(find.text('Elegir objetivo'));
        await tester.pumpAndSettle();
        expect(find.text('Curso'), findsNWidgets(2));
        await tester.tap(find.textContaining('ID: goal-2'));
        await tester.tap(find.text('Confirmar selección'));
        await tester.pumpAndSettle();
        expect(writes, isEmpty);
        await tester.tap(find.text('Guardar asociación'));
        await tester.pumpAndSettle();
        expect(writes, ['goal-2']);
        expect(find.text('ID: goal-2'), findsNWidgets(2));
        await tester.tap(find.text('Elegir objetivo'));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining('ID: goal-1'));
        await tester.tap(find.text('Confirmar selección'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Guardar asociación'));
        await tester.pumpAndSettle();
        expect(writes, ['goal-2', 'goal-1']);
        await tester.tap(find.text('Elegir objetivo'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sin objetivo'));
        await tester.tap(find.text('Confirmar selección'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Guardar asociación'));
        await tester.pumpAndSettle();
        expect(writes, ['goal-2', 'goal-1', null]);
        expect(find.text('Sin objetivo'), findsNWidgets(2));
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('resultado incierto exige consultar antes de volver a guardar', (
    tester,
  ) async {
    var writes = 0;
    Map<String, String>? current;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path == '/api/v1/objectives') {
          return http.Response(jsonEncode(goals), 200);
        }
        if (request.method == 'PUT') {
          writes++;
          current = goals.first;
          throw http.ClientException('respuesta perdida');
        }
        return http.Response(jsonEncode({'objective': current}), 200);
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(
      MaterialApp(
        home: AssociationPage(
          api: api,
          itemId: '1',
          itemTitle: 'Tarea',
          isAppointment: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elegir objetivo'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('ID: goal-1'));
    await tester.tap(find.text('Confirmar selección'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar asociación'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No se confirmó el cambio'), findsOneWidget);
    expect(
      tester
          .widget<ElevatedButton>(
            find.widgetWithText(ElevatedButton, 'Guardar asociación'),
          )
          .onPressed,
      isNull,
    );
    await tester.tap(find.text('Consultar asociación de nuevo'));
    await tester.pumpAndSettle();
    expect(find.text('ID: goal-1'), findsNWidgets(2));
    expect(writes, 1);
  });

  testWidgets('rechazo al asociar no presenta el cambio como guardado', (
    tester,
  ) async {
    var writes = 0;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path == '/api/v1/objectives') {
          return http.Response(jsonEncode(goals), 200);
        }
        if (request.method == 'PUT') {
          writes++;
          return http.Response(
            jsonEncode({
              'error': {
                'code': 'OBJECTIVE_NOT_FOUND',
                'message': 'Objetivo no disponible',
              },
            }),
            404,
          );
        }
        return http.Response('{"objective":null}', 200);
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(
      MaterialApp(
        home: AssociationPage(
          api: api,
          itemId: '1',
          itemTitle: 'Tarea',
          isAppointment: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elegir objetivo'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('ID: goal-1'));
    await tester.tap(find.text('Confirmar selección'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar asociación'));
    await tester.pumpAndSettle();
    expect(find.text('Objetivo no disponible'), findsOneWidget);
    expect(find.text('Asociación guardada.'), findsNothing);
    await tester.tap(find.text('Volver a cargar'));
    await tester.pumpAndSettle();
    expect(find.text('Sin objetivo'), findsNWidgets(2));
    expect(writes, 1);
  });
}
