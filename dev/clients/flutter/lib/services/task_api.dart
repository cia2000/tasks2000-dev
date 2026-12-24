import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/task.dart';

class TaskApiException implements Exception {
  const TaskApiException(this.message);
  final String message;
}

/// The TaskApi class provides methods to interact with the task API.
class TaskApi {
  TaskApi(this.baseUrl, {http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  // Constructs the URI for the tasks endpoint.
  Uri get _tasks => Uri.parse('$baseUrl/api/v1/tasks');

  // Fetches the list of pending tasks from the API.
  Future<List<Task>> pending() async {
    // Sends a GET request to the tasks endpoint with a query 
    //parameter for pending status.
    final response = await _client.get(
      _tasks.replace(queryParameters: {'status': 'pending'}),
    );
    // Checks the response status and throws an exception 
    //if it's not successful.
    _check(response);
    // Parses the JSON response and converts it into a list of Task objects.
    return (jsonDecode(response.body) as List)
        .map((item) => Task.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  // Creates a new task with the given title and optional description.
  Future<Task> create(String title, String? description) async {
    // Sends a POST request to the tasks endpoint 
    // with the task data in JSON format.
    final response = await _client.post(
      _tasks,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'title': title, 'description': description}),
    );
    _check(response);
    return Task.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  // Updates the classification of a task identified by its ID.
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

  // Marks a task as completed based on its ID.
  Future<Task> complete(String id) async {
    final response = await _client.patch(
      Uri.parse('${_tasks.toString()}/${Uri.encodeComponent(id)}/complete'),
    );
    _check(response);
    return Task.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  // Checks the response status and throws an 
  // exception if it's not successful.
  void _check(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;
    throw TaskApiException(
      'No se pudo completar la operación (HTTP ${response.statusCode}).',
    );
  }

  void close() => _client.close();
}
