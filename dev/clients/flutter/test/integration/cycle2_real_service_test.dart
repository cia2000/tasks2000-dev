import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/io_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/app.dart';
import 'package:tasks2000_client/config/app_config.dart';
import 'package:tasks2000_client/features/appointments/appointments_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';
import 'package:tasks2000_client/services/task_api.dart';

const baseUrl = String.fromEnvironment('C2_TEST_API');

class RealHttpOverrides extends HttpOverrides {}

IOClient realClient() => IOClient(
  HttpOverrides.runWithHttpOverrides(() => HttpClient(), RealHttpOverrides()),
);

void main() {
  testWidgets(
    'recupera datos y asociaciones desde servicio real al reabrir el cliente',
    skip: baseUrl.isEmpty,
    (tester) async {
      await tester.runAsync(() async {
        final fixture = realClient();
        addTearDown(fixture.close);
        Future<Map<String, dynamic>> create(
          String route,
          Map<String, dynamic> body,
        ) async {
          final response = await fixture.post(
            Uri.parse('$baseUrl/api/v1/$route'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          );
          expect(response.statusCode, 201);
          return jsonDecode(response.body) as Map<String, dynamic>;
        }

        final goal = await create('objectives', {
          'name': 'Objetivo integración',
          'priority': 'HIGH',
        });
        await create('tasks', {
          'title': 'Tarea integración',
          'objectiveId': goal['id'],
        });
        await create('appointments', {
          'title': 'Cita integración',
          'localStart': '2027-04-15T10:00',
          'expectedTimeZone': 'Europe/Madrid',
          'objectiveId': goal['id'],
        });

        await tester.binding.setSurfaceSize(const Size(360, 800));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        Future<void> start() async {
          await tester.pumpWidget(
            TasksApp(
              config: AppConfig(apiBaseUrl: baseUrl),
              api: TaskApi(baseUrl, client: realClient()),
              cycle2Api: Cycle2Api(baseUrl, client: realClient()),
            ),
          );
          for (
            var i = 0;
            i < 40 &&
                find.text('Objetivo: Objetivo integración').evaluate().isEmpty;
            i++
          ) {
            await Future<void>.delayed(const Duration(milliseconds: 50));
            await tester.pump(const Duration(milliseconds: 50));
          }
          expect(find.text('Tarea integración'), findsOneWidget);
          expect(find.text('Objetivo: Objetivo integración'), findsOneWidget);
        }

        await start();
        await tester.tap(find.text('Citas'));
        for (
          var i = 0;
          i < 40 && find.text('Cita integración').evaluate().isEmpty;
          i++
        ) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
          await tester.pump(const Duration(milliseconds: 50));
        }
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Cita integración'), findsOneWidget);
        expect(find.text('2027-04-15 10:00 (Europe/Madrid)'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AppointmentsPage),
            matching: find.text('Objetivo: Objetivo integración'),
          ),
          findsOneWidget,
        );
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await start();
        expect(find.text('Cita integración'), findsNothing);
        await tester.tap(find.text('Citas'));
        for (
          var i = 0;
          i < 40 && find.text('Cita integración').evaluate().isEmpty;
          i++
        ) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
          await tester.pump(const Duration(milliseconds: 50));
        }
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Cita integración'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AppointmentsPage),
            matching: find.text('Objetivo: Objetivo integración'),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    },
  );
}
