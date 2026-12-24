import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasks2000_client/models/objective.dart';
import 'package:tasks2000_client/services/cycle2_api.dart';

const objective = {'id': 'goal-1', 'name': 'Curso', 'priority': 'HIGH'};
const appointment = {
  'id': 'appointment-1',
  'type': 'FIXED',
  'title': 'Tutoría',
  'description': 'Detalle',
  'status': 'pending',
  'startInstant': '2027-04-15T08:00:00Z',
  'startTimeZone': 'Europe/Madrid',
  'objective': objective,
};

http.Response jsonResponse(Object? value, [int status = 200]) =>
    http.Response(jsonEncode(value), status);

void main() {
  test(
    'consulta configuración y objetivos preservando identificadores',
    () async {
      final requests = <http.Request>[];
      final api = Cycle2Api(
        'http://example.test',
        client: MockClient((request) async {
          requests.add(request);
          if (request.url.path.endsWith('/configuration')) {
            return jsonResponse({'appointmentTimeZone': 'Europe/Madrid'});
          }
          return jsonResponse([
            objective,
            {...objective, 'id': 'goal-2'},
          ]);
        }),
      );
      addTearDown(api.close);

      expect((await api.configuration()).appointmentTimeZone, 'Europe/Madrid');
      final result = await api.objectives();
      expect(result.map((item) => item.id), ['goal-1', 'goal-2']);
      expect(result.first.priority, ObjectivePriority.high);
      expect(requests.map((request) => request.method), ['GET', 'GET']);
      expect(requests.last.url.path, '/api/v1/objectives');
    },
  );

  test('crea y modifica objetivos con prioridad y PATCH parcial', () async {
    final requests = <http.Request>[];
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((request) async {
        requests.add(request);
        return jsonResponse(objective, request.method == 'POST' ? 201 : 200);
      }),
    );
    addTearDown(api.close);

    expect(
      (await api.createObjective('Curso', ObjectivePriority.high)).id,
      'goal-1',
    );
    await api.updateObjective('goal-1', priority: ObjectivePriority.low);
    await api.updateObjective('goal-1', name: 'Nuevo');
    await api.objective('goal-1');
    expect(jsonDecode(requests[0].body), {'name': 'Curso', 'priority': 'HIGH'});
    expect(jsonDecode(requests[1].body), {'priority': 'LOW'});
    expect(jsonDecode(requests[2].body), {'name': 'Nuevo'});
    expect(requests[3].url.path, '/api/v1/objectives/goal-1');
    expect(() => api.updateObjective('goal-1'), throwsArgumentError);
  });

  test(
    'crea y consulta citas conservando instante UTC y zona original',
    () async {
      final requests = <http.Request>[];
      final api = Cycle2Api(
        'http://example.test',
        client: MockClient((request) async {
          requests.add(request);
          if (request.method == 'POST') return jsonResponse(appointment, 201);
          if (request.url.queryParameters.containsKey('status')) {
            return jsonResponse([appointment]);
          }
          return jsonResponse(appointment);
        }),
      );
      addTearDown(api.close);

      final created = await api.createAppointment(
        title: 'Tutoría',
        description: 'Detalle',
        localStart: '2027-04-15T10:00',
        expectedTimeZone: 'Europe/Madrid',
        objectiveId: 'goal-1',
      );
      expect(created.startInstant, DateTime.utc(2027, 4, 15, 8));
      expect(created.startTimeZone, 'Europe/Madrid');
      expect(created.objective?.id, 'goal-1');
      expect(jsonDecode(requests.first.body), {
        'title': 'Tutoría',
        'description': 'Detalle',
        'localStart': '2027-04-15T10:00',
        'expectedTimeZone': 'Europe/Madrid',
        'objectiveId': 'goal-1',
      });
      expect((await api.appointments()).single.id, 'appointment-1');
      expect(requests[1].url.queryParameters, {'status': 'pending'});
      expect((await api.appointment('appointment-1')).id, 'appointment-1');
    },
  );

  test(
    'crea tarea con objetivo y consulta, cambia o retira asociaciones',
    () async {
      final requests = <http.Request>[];
      final api = Cycle2Api(
        'http://example.test',
        client: MockClient((request) async {
          requests.add(request);
          if (request.method == 'POST') {
            return jsonResponse({
              'id': 'task-1',
              'title': 'Tarea',
              'description': null,
              'status': 'pending',
              'important': null,
              'urgent': null,
            }, 201);
          }
          if (request.method == 'PUT' &&
              (jsonDecode(request.body) as Map)['objectiveId'] == null) {
            return jsonResponse({'objective': null});
          }
          return jsonResponse({'objective': objective});
        }),
      );
      addTearDown(api.close);

      expect(
        (await api.createTask(title: 'Tarea', objectiveId: 'goal-1')).id,
        'task-1',
      );
      expect(jsonDecode(requests.first.body), {
        'title': 'Tarea',
        'description': null,
        'objectiveId': 'goal-1',
      });
      expect((await api.taskObjective('task-1'))?.id, 'goal-1');
      expect((await api.appointmentObjective('appointment-1'))?.id, 'goal-1');
      expect((await api.setTaskObjective('task-1', 'goal-1'))?.id, 'goal-1');
      expect(await api.setAppointmentObjective('appointment-1', null), isNull);
      expect(requests[1].url.path, '/api/v1/tasks/task-1/objective');
      expect(
        requests[2].url.path,
        '/api/v1/appointments/appointment-1/objective',
      );
      expect(requests[3].method, 'PUT');
      expect(jsonDecode(requests[4].body), {'objectiveId': null});
    },
  );

  test(
    'expone errores temporales y no reintenta una creación rechazada',
    () async {
      var calls = 0;
      final api = Cycle2Api(
        'http://example.test',
        client: MockClient((request) async {
          calls++;
          return jsonResponse({
            'error': {
              'code': 'TIME_ZONE_CHANGED',
              'message': 'Zona cambiada',
              'details': [],
            },
          }, 409);
        }),
      );
      addTearDown(api.close);

      await expectLater(
        api.createAppointment(
          title: 'Cita',
          localStart: '2027-04-15T10:00',
          expectedTimeZone: 'UTC',
        ),
        throwsA(
          isA<Cycle2ApiException>()
              .having((error) => error.code, 'code', 'TIME_ZONE_CHANGED')
              .having((error) => error.statusCode, 'status', 409)
              .having(
                (error) => error.outcomeUnknown,
                'resultado incierto',
                false,
              ),
        ),
      );
      expect(calls, 1);
    },
  );

  test(
    'zona no disponible es rechazo conocido y error 503 de base es incierto',
    () async {
      var code = 'TIME_ZONE_UNAVAILABLE';
      final api = Cycle2Api(
        'http://example.test',
        client: MockClient(
          (_) async => jsonResponse({
            'error': {'code': code, 'message': 'No disponible', 'details': []},
          }, 503),
        ),
      );
      addTearDown(api.close);
      Future<void> check(bool unknown) => expectLater(
        api.createAppointment(
          title: 'Cita',
          localStart: '2027-04-15T10:00',
          expectedTimeZone: 'UTC',
        ),
        throwsA(
          isA<Cycle2ApiException>()
              .having((error) => error.code, 'code', code)
              .having(
                (error) => error.outcomeUnknown,
                'resultado incierto',
                unknown,
              ),
        ),
      );
      await check(false);
      code = 'DATABASE_UNAVAILABLE';
      await check(true);
    },
  );

  test(
    'fallo de transporte o respuesta inválida no confirma escritura',
    () async {
      var calls = 0;
      final disconnected = Cycle2Api(
        'http://example.test',
        client: MockClient((_) async {
          calls++;
          throw http.ClientException('desconexión');
        }),
      );
      addTearDown(disconnected.close);
      await expectLater(
        disconnected.createObjective('Curso', ObjectivePriority.medium),
        throwsA(
          isA<Cycle2ApiException>().having(
            (error) => error.outcomeUnknown,
            'resultado incierto',
            true,
          ),
        ),
      );
      expect(calls, 1);

      final malformed = Cycle2Api(
        'http://example.test',
        client: MockClient((_) async => http.Response('{}', 200)),
      );
      addTearDown(malformed.close);
      await expectLater(
        malformed.setTaskObjective('task-1', null),
        throwsA(
          isA<Cycle2ApiException>().having(
            (error) => error.outcomeUnknown,
            'resultado incierto',
            true,
          ),
        ),
      );
    },
  );

  test('error de lectura no se presenta como escritura incierta', () async {
    final api = Cycle2Api(
      'http://example.test',
      client: MockClient((_) async => http.Response('error no JSON', 503)),
    );
    addTearDown(api.close);
    await expectLater(
      api.objectives(),
      throwsA(
        isA<Cycle2ApiException>()
            .having((error) => error.statusCode, 'status', 503)
            .having(
              (error) => error.outcomeUnknown,
              'resultado incierto',
              false,
            ),
      ),
    );
  });
}
