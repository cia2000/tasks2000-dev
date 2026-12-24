import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/appointment.dart';
import '../models/objective.dart';
import '../models/service_configuration.dart';
import '../models/task.dart';

/// Error de la API C2. Si [outcomeUnknown] es verdadero, una escritura pudo
/// haberse efectuado: la interfaz debe permitir consultar antes de reintentar.
class Cycle2ApiException implements Exception {
  const Cycle2ApiException({
    required this.message,
    this.code,
    this.statusCode,
    this.outcomeUnknown = false,
  });

  final String message;
  final String? code;
  final int? statusCode;
  final bool outcomeUnknown;

  @override
  String toString() => message;
}

/// The Cycle2Api class provides methods to interact with the Cycle2 API.
/// Estos métodos son necesarios para la operativa incluida en el ciclo 2 del 
/// proceso de desarrollo del proyecto.
class Cycle2Api {
  Cycle2Api(this.baseUrl, {http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Uri _uri(String path) => Uri.parse('$baseUrl/api/v1/$path');

  String _id(String id) => Uri.encodeComponent(id);

  /// Sends an HTTP request and processes the response.
  Future<T> _request<T>(
    Future<http.Response> Function() send,
    T Function(dynamic) parse, {
    bool write = false,
  }) async {
    final http.Response response;
    try {
      response = await send();
    } catch (_) {
      throw Cycle2ApiException(
        message: 'No se pudo contactar con el servicio.',
        outcomeUnknown: write,
      );
    }

    // Checks the response status and throws an exception if it's not successful.
    if (response.statusCode < 200 || response.statusCode >= 300) {
      String? code;
      var message = 'No se pudo completar la operación.';
      try {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        final error = body['error'] as Map<String, dynamic>;
        code = error['code'] as String?;
        message = error['message'] as String? ?? message;
      } catch (_) {
        // El estado HTTP sigue siendo útil aunque el cuerpo no sea el esperado.
      }
      throw Cycle2ApiException(
        message: message,
        code: code,
        statusCode: response.statusCode,
        outcomeUnknown:
            write &&
            response.statusCode >= 500 &&
            code != 'TIME_ZONE_UNAVAILABLE',
      );
    }

    try {
      // Parses the JSON response and converts it into the expected type.
      return parse(jsonDecode(response.body));
    } catch (_) {
      // Throws an exception if the response format is not as expected.
      throw Cycle2ApiException(
        message: 'La respuesta del servicio no tiene el formato esperado.',
        statusCode: response.statusCode,
        outcomeUnknown: write,
      );
    }
  }

  /// Fetches the service configuration from the API.
  Future<ServiceConfiguration> configuration() => _request(
    () => _client.get(_uri('configuration')),
    (json) => ServiceConfiguration.fromJson(json as Map<String, dynamic>),
  );

  /// Fetches the list of objectives from the API.
  Future<List<Objective>> objectives() => _request(
    () => _client.get(_uri('objectives')),
    (json) => (json as List)
        .map((item) => Objective.fromJson(item as Map<String, dynamic>))
        .toList(),
  );

  /// Fetches a specific objective by its ID from the API.
  Future<Objective> objective(String id) => _request(
    () => _client.get(_uri('objectives/${_id(id)}')),
    (json) => Objective.fromJson(json as Map<String, dynamic>),
  );

  /// Creates a new objective with the given name and priority.
  Future<Objective> createObjective(String name, ObjectivePriority priority) =>
      _request(
        () => _client.post(
          _uri('objectives'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'name': name, 'priority': priority.apiValue}),
        ),
        (json) => Objective.fromJson(json as Map<String, dynamic>),
        write: true,
      );

  /// Updates an existing objective identified by its ID 
  /// with the provided name and/or priority.
  Future<Objective> updateObjective(
    String id, {
    String? name,
    ObjectivePriority? priority,
  }) {
    if (name == null && priority == null) {
      throw ArgumentError('Indica al menos un campo para modificar.');
    }
    return _request(
      () => _client.patch(
        _uri('objectives/${_id(id)}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': ?name,
          if (priority != null) 'priority': priority.apiValue,
        }),
      ),
      (json) => Objective.fromJson(json as Map<String, dynamic>),
      write: true,
    );
  }

  /// List of pending appointments from the API.
  Future<List<Appointment>> appointments() => _request(
    () => _client.get(
      _uri('appointments').replace(queryParameters: {'status': 'pending'}),
    ),
    (json) => (json as List)
        .map((item) => Appointment.fromJson(item as Map<String, dynamic>))
        .toList(),
  );

  /// Fetches a specific appointment by its ID from the API.  
  Future<Appointment> appointment(String id) => _request(
    () => _client.get(_uri('appointments/${_id(id)}')),
    (json) => Appointment.fromJson(json as Map<String, dynamic>),
  );

  /// Creates a new appointment with the given details.
  /// [localStart] es hora local `AAAA-MM-DDTHH:MM`, sin conversión del equipo.
  /// [expectedTimeZone] es la zona horaria esperada para la cita,
  Future<Appointment> createAppointment({
    required String title,
    String? description,
    required String localStart,
    required String expectedTimeZone,
    String? objectiveId,
  }) => _request(
    () => _client.post(
      _uri('appointments'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
        'localStart': localStart,
        'expectedTimeZone': expectedTimeZone,
        'objectiveId': objectiveId,
      }),
    ),
    (json) => Appointment.fromJson(json as Map<String, dynamic>),
    write: true,
  );

  /// Creates a new task with the given title, optional description, 
  /// and optional objective ID.
  Future<Task> createTask({
    required String title,
    String? description,
    String? objectiveId,
  }) => _request(
    () => _client.post(
      _uri('tasks'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
        'objectiveId': ?objectiveId,
      }),
    ),
    (json) => Task.fromJson(json as Map<String, dynamic>),
    write: true,
  );

  /// Fetches the objective associated with a specific task by its ID.
  Future<Objective?> taskObjective(String taskId) =>
      _getAssociation('tasks/${_id(taskId)}/objective');

  /// Fetches the objective associated with a specific appointment by its ID.
  Future<Objective?> appointmentObjective(String appointmentId) =>
      _getAssociation('appointments/${_id(appointmentId)}/objective');

  /// Sets the objective for a specific task by its ID.
  Future<Objective?> setTaskObjective(String taskId, String? objectiveId) =>
      _setAssociation('tasks/${_id(taskId)}/objective', objectiveId);

  /// Sets the objective for a specific appointment by its ID.
  Future<Objective?> setAppointmentObjective(
    String appointmentId,
    String? objectiveId,
  ) => _setAssociation(
    'appointments/${_id(appointmentId)}/objective',
    objectiveId,
  );

  /// Fetches the objective associated with a specific task or appointment by its ID.
  Future<Objective?> _getAssociation(String path) =>
      _request(() => _client.get(_uri(path)), _parseAssociation);

  /// Sets the objective for a specific task or appointment by its ID.
  Future<Objective?> _setAssociation(String path, String? objectiveId) =>
      _request(
        () => _client.put(
          _uri(path),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'objectiveId': objectiveId}),
        ),
        _parseAssociation,
        write: true,
      );

  /// Parses the JSON response to extract the associated objective.
  Objective? _parseAssociation(dynamic json) {
    final body = json as Map<String, dynamic>;
    if (!body.containsKey('objective')) {
      throw const FormatException('Falta el objetivo de la asociación.');
    }
    final objective = body['objective'];
    return objective == null
        ? null
        : Objective.fromJson(objective as Map<String, dynamic>);
  }

  void close() => _client.close();
}
