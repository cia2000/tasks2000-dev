import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/io_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/features/appointments/appointments_page.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';

const apiUrl = String.fromEnvironment('C2_TEST_API');
const proxyUrl = String.fromEnvironment('C2_PROXY_API');

class RealHttpOverrides extends HttpOverrides {}

IOClient realClient() => IOClient(
  HttpOverrides.runWithHttpOverrides(() => HttpClient(), RealHttpOverrides()),
);

void main() {
  testWidgets(
    'respuesta perdida y reconexión de lista ante interrupción controlada',
    skip: apiUrl.isEmpty || proxyUrl.isEmpty,
    (tester) async {
      await tester.runAsync(() async {
        final direct = realClient();
        final control = realClient();
        addTearDown(direct.close);
        addTearDown(control.close);
        Future<void> action(String name) async {
          final response = await control.get(
            Uri.parse('$proxyUrl/__test/$name'),
          );
          expect(response.statusCode, 200);
        }

        Future<void> waitFor(Finder finder) async {
          for (var i = 0; i < 80 && finder.evaluate().isEmpty; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 50));
            await tester.pump(const Duration(milliseconds: 50));
          }
          expect(finder, findsOneWidget);
        }

        await tester.binding.setSurfaceSize(const Size(360, 800));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final api = Cycle2Api(proxyUrl, client: realClient());
        addTearDown(api.close);
        await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
        await waitFor(find.text('No hay citas pendientes.'));
        await tester.tap(find.text('Crear cita'));
        await tester.pump(const Duration(milliseconds: 400));
        await waitFor(find.text('Zona horaria: Europe/Madrid'));
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Título'),
          'Cita pérdida real',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Fecha (AAAA-MM-DD)'),
          '2027-04-15',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Hora (HH:MM)'),
          '10:00',
        );
        await action('drop-next-appointment');
        await tester.ensureVisible(find.text('Guardar cita'));
        await tester.tap(find.text('Guardar cita'));
        await waitFor(find.textContaining('La cita puede haberse guardado'));
        expect(
          tester
              .widget<ElevatedButton>(
                find.widgetWithText(ElevatedButton, 'Guardar cita'),
              )
              .onPressed,
          isNull,
        );
        final response = await direct.get(
          Uri.parse('$apiUrl/api/v1/appointments?status=pending'),
        );
        expect(response.statusCode, 200);
        final appointments = jsonDecode(response.body) as List;
        expect(
          appointments
              .where((item) => item['title'] == 'Cita pérdida real')
              .length,
          1,
        );
        await tester.ensureVisible(find.text('Volver a la lista'));
        await tester.tap(find.text('Volver a la lista'));
        await tester.pump(const Duration(milliseconds: 400));
        await waitFor(find.text('Cita pérdida real'));
        expect(
          find.textContaining('No se confirmó la creación'),
          findsOneWidget,
        );

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await action('offline');
        await tester.pumpWidget(MaterialApp(home: AppointmentsPage(api: api)));
        await waitFor(find.textContaining('No se pudieron cargar las citas'));
        expect(find.text('No hay citas pendientes.'), findsNothing);
        await action('online');
        await tester.tap(find.text('Volver a cargar'));
        await waitFor(find.text('Cita pérdida real'));
        final after = await direct.get(
          Uri.parse('$apiUrl/api/v1/appointments?status=pending'),
        );
        expect((jsonDecode(after.body) as List).length, 1);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    },
  );
}
