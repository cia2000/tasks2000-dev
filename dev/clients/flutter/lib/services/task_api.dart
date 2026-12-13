import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/task.dart';

class TaskApiException implements Exception {
  const TaskApiException(this.message);
  final String message;
}

class TaskApi {
  TaskApi(this.baseUrl, {http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Uri get _tasks => Uri.parse('$baseUrl/api/v1/tasks');

  Future<List<Task>> pending() async {
    final response = await _client.get(
      _tasks.replace(queryParameters: {'status': 'pending'}),
    );
    _check(response);
    return (jsonDecode(response.body) as List)
        .map((item) => Task.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Task> create(String title, String? description) async {
    final response = await _client.post(
      _tasks,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'title': title, 'description': description}),
    );
    _check(response);
    return Task.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Task> classify(String id, bool? important, bool? urgent) async {
    final response = await _client.patch(
      Uri.parse(
        '${_tasks.toString()}/${Uri.encodeComponent(id)}/classification',
      ),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'important': important, 'urgent': urgent}),
    );
    _check(response);
    return Task.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Task> complete(String id) async {
    final response = await _client.patch(
      Uri.parse('${_tasks.toString()}/${Uri.encodeComponent(id)}/complete'),
    );
    _check(response);
    return Task.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  void _check(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;
    throw TaskApiException(
      'No se pudo completar la operación (HTTP ${response.statusCode}).',
    );
  }

  void close() => _client.close();
}
