import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks2000_client/app.dart';
import 'package:tasks2000_client/config/app_config.dart';
import 'package:tasks2000_client/services/task_api.dart';

void main() {
  testWidgets('validates title and creates a task', (tester) async {
    var posts = 0;
    final client = MockClient((request) async {
      if (request.method == 'GET') return http.Response('[]', 200);
      posts++;
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      return http.Response(
        jsonEncode({
          'id': '1',
          'title': body['title'],
          'description': body['description'],
        }),
        201,
      );
    });
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear tarea'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce un título.'), findsOneWidget);
    expect(posts, 0);
    await tester.enterText(
      find.byType(TextFormField).first,
      'Preparar reunión',
    );
    await tester.tap(find.text('Crear tarea'));
    await tester.pumpAndSettle();
    expect(posts, 1);
    expect(find.text('Preparar reunión'), findsOneWidget);
  });

  testWidgets('shows connection errors', (tester) async {
    final client = MockClient((_) async => http.Response('', 503));
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.textContaining('No se pudieron cargar las tareas'),
      findsOneWidget,
    );
  });

  testWidgets('classifies a task at mobile size', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final Map<String, dynamic> task = {
      'id': '1',
      'title': 'Preparar reunión',
      'description': null,
      'important': null,
      'urgent': null,
    };
    final client = MockClient((request) async {
      if (request.method == 'PATCH') {
        task.addAll(jsonDecode(request.body) as Map<String, dynamic>);
        return http.Response(jsonEncode(task), 200);
      }
      return http.Response(jsonEncode([task]), 200);
    });
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Clasificar').first);
    await tester.tap(find.text('Clasificar').first);
    await tester.pumpAndSettle();
    final dropdowns = find.byType(DropdownButtonFormField<String>);
    await tester.tap(dropdowns.first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Importante').last);
    await tester.pumpAndSettle();
    await tester.tap(dropdowns.last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Urgente').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(task['important'], true);
    expect(task['urgent'], true);
    expect(find.text('Clasificación guardada.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('displays complete and partial classifications separately', (
    tester,
  ) async {
    final tasks = [
      {
        'id': '1',
        'title': 'Pendiente parcial',
        'important': true,
        'urgent': null,
      },
      {'id': '2', 'title': 'Primero', 'important': true, 'urgent': true},
      {'id': '3', 'title': 'Planificar', 'important': true, 'urgent': false},
      {'id': '4', 'title': 'Delegar', 'important': false, 'urgent': true},
      {'id': '5', 'title': 'Posponer', 'important': false, 'urgent': false},
    ];
    final client = MockClient(
      (_) async => http.Response(jsonEncode(tasks), 200),
    );
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    for (final title in [
      'Pendiente parcial',
      'Primero',
      'Planificar',
      'Delegar',
      'Posponer',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    for (final heading in [
      'Sin clasificar',
      'Importante y urgente',
      'Importante y no urgente',
      'No importante y urgente',
      'No importante y no urgente',
    ]) {
      expect(find.text(heading), findsOneWidget);
    }
  });

  testWidgets('completes classified and unclassified tasks', (tester) async {
    final tasks = [
      {'id': '1', 'title': 'Sin clasificar', 'important': null, 'urgent': null},
      {
        'id': '2',
        'title': 'Tarea prioritaria',
        'important': true,
        'urgent': true,
      },
    ];
    final client = MockClient((request) async {
      if (request.method == 'PATCH') {
        final id = request.url.pathSegments[3];
        final task = tasks.firstWhere((task) => task['id'] == id);
        tasks.remove(task);
        return http.Response(jsonEncode({...task, 'status': 'completed'}), 200);
      }
      return http.Response(jsonEncode(tasks), 200);
    });
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Completar').first);
    await tester.tap(find.text('Completar').first);
    await tester.pumpAndSettle();
    expect(tasks.length, 1);
    await tester.ensureVisible(find.text('Completar').first);
    await tester.tap(find.text('Completar').first);
    await tester.pumpAndSettle();
    expect(tasks, isEmpty);
    expect(find.text('Tarea prioritaria'), findsNothing);
  });

  testWidgets('keeps task visible if completion fails', (tester) async {
    final client = MockClient((request) async {
      if (request.method == 'PATCH') return http.Response('', 503);
      return http.Response(
        jsonEncode([
          {'id': '1', 'title': 'Tarea pendiente'},
        ]),
        200,
      );
    });
    await tester.pumpWidget(
      TasksApp(
        config: const AppConfig(apiBaseUrl: 'http://example.test'),
        api: TaskApi('http://example.test', client: client),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Completar'));
    await tester.tap(find.text('Completar'));
    await tester.pumpAndSettle();
    expect(find.text('Tarea pendiente'), findsOneWidget);
    expect(
      find.textContaining('No se pudo confirmar la finalización'),
      findsOneWidget,
    );
  });
}
