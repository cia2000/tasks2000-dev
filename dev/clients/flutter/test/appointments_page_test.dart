import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/features/appointments/appointments_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';

void main() {
  testWidgets('selectores conservan fecha y hora y permiten cancelar', (
    tester,
  ) async {
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient(
        (request) async => request.url.path.endsWith('/configuration')
            ? http.Response('{"appointmentTimeZone":"Europe/Madrid"}', 200)
            : http.Response('[]', 200),
      ),
    );
    addTearDown(api.close);
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear cita'));
    await tester.pumpAndSettle();
    final date = find.widgetWithText(TextFormField, 'Fecha (AAAA-MM-DD)');
    final time = find.widgetWithText(TextFormField, 'Hora (HH:MM)');
    await tester.enterText(date, '2027-04-15');
    await tester.enterText(time, '10:30');
    await tester.tap(find.byTooltip('Seleccionar fecha'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextFormField>(date).controller!.text, '2027-04-15');
    await tester.tap(find.byTooltip('Seleccionar hora'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextFormField>(time).controller!.text, '10:30');
    await tester.tap(find.byTooltip('Seleccionar hora'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextFormField>(time).controller!.text, '10:30');
    expect(find.text('Seleccionar hora'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fallo de consulta no se confunde con lista vacía', (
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
    await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('No se pudieron cargar las citas'),
      findsOneWidget,
    );
    expect(find.text('No hay citas pendientes.'), findsNothing);
    fail = false;
    await tester.tap(find.text('Volver a cargar'));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas pendientes.'), findsOneWidget);
  });

  testWidgets('crea y muestra citas en su zona original', (tester) async {
    final appointments = <Map<String, dynamic>>[];
    Map<String, dynamic>? sent;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path.endsWith('/configuration')) {
          return http.Response('{"appointmentTimeZone":"Europe/Madrid"}', 200);
        }
        if (request.method == 'GET') {
          return http.Response(jsonEncode(appointments), 200);
        }
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        appointments.add({
          'id': '1',
          'title': sent!['title'],
          'description': sent!['description'],
          'startInstant': '2027-04-15T08:00:00Z',
          'startTimeZone': 'Europe/Madrid',
          'objective': null,
        });
        return http.Response(jsonEncode(appointments.last), 201);
      }),
    );
    addTearDown(api.close);
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas pendientes.'), findsOneWidget);
    await tester.tap(find.text('Crear cita'));
    await tester.pumpAndSettle();
    expect(find.text('Zona horaria: Europe/Madrid'), findsOneWidget);
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce un título.'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Título'),
      'Tutoría',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Fecha (AAAA-MM-DD)'),
      '2027-02-30',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Hora (HH:MM)'),
      '10:00',
    );
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce una fecha válida.'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Fecha (AAAA-MM-DD)'),
      '2027-04-15',
    );
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(sent!['localStart'], '2027-04-15T10:00');
    expect(sent!['expectedTimeZone'], 'Europe/Madrid');
    expect(find.text('2027-04-15 10:00 (Europe/Madrid)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('zona cambiada exige revisar y confirmar otra vez', (
    tester,
  ) async {
    var configurationCalls = 0;
    var posts = 0;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path.endsWith('/configuration')) {
          configurationCalls++;
          return http.Response(
            jsonEncode({
              'appointmentTimeZone': configurationCalls == 1
                  ? 'UTC'
                  : 'Europe/Madrid',
            }),
            200,
          );
        }
        if (request.method == 'GET') return http.Response('[]', 200);
        posts++;
        return http.Response(
          jsonEncode({
            'error': {'code': 'TIME_ZONE_CHANGED', 'message': 'Cambio'},
          }),
          409,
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
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(posts, 1);
    expect(find.text('Zona horaria: Europe/Madrid'), findsOneWidget);
    expect(
      find.textContaining('Revisa la hora y confirma de nuevo'),
      findsOneWidget,
    );
  });

  testWidgets('hora ambigua se rechaza y resultado incierto no se reenvía', (
    tester,
  ) async {
    var posts = 0;
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        if (request.url.path.endsWith('/configuration')) {
          return http.Response('{"appointmentTimeZone":"Europe/Madrid"}', 200);
        }
        if (request.method == 'GET') return http.Response('[]', 200);
        posts++;
        if (posts == 1) {
          return http.Response(
            jsonEncode({
              'error': {
                'code': 'LOCAL_TIME_AMBIGUOUS',
                'message': 'La hora es ambigua; elige otra hora.',
              },
            }),
            422,
          );
        }
        throw http.ClientException('respuesta perdida');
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
      '2027-10-31',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Hora (HH:MM)'),
      '02:30',
    );
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(find.textContaining('hora es ambigua'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Hora (HH:MM)'),
      '04:00',
    );
    await tester.tap(find.text('Guardar cita'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('La cita puede haberse guardado'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<ElevatedButton>(
            find.widgetWithText(ElevatedButton, 'Guardar cita'),
          )
          .onPressed,
      isNull,
    );
    await tester.tap(find.text('Volver a la lista'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No se confirmó la creación'), findsOneWidget);
    expect(posts, 2);
  });
}
