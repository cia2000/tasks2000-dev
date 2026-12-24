import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/app.dart';
import 'package:tasks2000_client/config/app_config.dart';
import 'package:tasks2000_client/features/appointments/appointments_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';
import 'package:tasks2000_client/services/task_api.dart';

const goal = {'id': 'goal-2', 'name': 'Curso', 'priority': 'LOW'};

void main() {
  testWidgets('crea tarea con objetivo seleccionado', (tester) async {
    Map<String, dynamic>? sent;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.method == 'GET') {
          return http.Response(jsonEncode([goal]), 200);
        }
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({'id': '1', 'title': sent!['title'], 'description': null}),
          201,
        );
      }),
    );
    final taskApi = TaskApi(
      'http://example.test',
      client: MockClient((_) async => http.Response('[]', 200)),
    );
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: taskApi,
        cycle2Api: api,
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Título'),
      'Tarea',
    );
    await tester.tap(find.text('Elegir objetivo para la tarea'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('ID: goal-2'));
    await tester.tap(find.text('Confirmar selección'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear tarea'));
    await tester.pumpAndSettle();
    expect(sent!['objectiveId'], 'goal-2');
    expect(find.text('Tarea creada.'), findsOneWidget);
  });

  testWidgets('crea cita con objetivo seleccionado', (tester) async {
    Map<String, dynamic>? sent;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path.endsWith('/configuration')) {
          return http.Response('{"appointmentTimeZone":"UTC"}', 200);
        }
        if (request.url.path.endsWith('/objectives')) {
          return http.Response(jsonEncode([goal]), 200);
        }
        if (request.method == 'GET') return http.Response('[]', 200);
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            'id': '1',
            'title': 'Cita',
            'description': null,
            'startInstant': '2027-04-15T10:00:00Z',
            'startTimeZone': 'UTC',
            'objective': goal,
          }),
          201,
        );
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear cita'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Título'),
      'Cita',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Fecha (AAAA-MM-DD)'),
      '2027-04-15',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Hora (HH:MM)'),
      '10:00',
    );
    await tester.ensureVisible(find.text('Elegir objetivo para la cita'));
    await tester.tap(find.text('Elegir objetivo para la cita'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('ID: goal-2'));
    await tester.tap(find.text('Confirmar selección'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Guardar cita'));
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(sent!['objectiveId'], 'goal-2');
    expect(find.text('Cita creada.'), findsOneWidget);
  });
}
