
/// Represents the priority of an objective, with three possible 
/// levels: high, medium, and low.
enum ObjectivePriority {
  high,
  medium,
  low;

  // Returns the string representation of the priority in uppercase,
  // which is used in API requests and responses.
  String get apiValue => name.toUpperCase();

  // Creates an ObjectivePriority instance from a string value received from the API.
  static ObjectivePriority fromApi(String value) => switch (value) {
    'HIGH' => ObjectivePriority.high,
    'MEDIUM' => ObjectivePriority.medium,
    'LOW' => ObjectivePriority.low,
    _ => throw FormatException('Prioridad de objetivo desconocida: $value'),
  };
}

/// The Objective class represents an objective with its unique identifier,
/// name, and priority level. It provides methods for JSON serialization 
/// and deserialization.
class Objective {
  const Objective({
    required this.id,
    required this.name,
    required this.priority,
  });

  /// Creates an Objective instance from a JSON map. It parses the necessary
  /// fields and handles the priority field using the ObjectivePriority enum.
  factory Objective.fromJson(Map<String, dynamic> json) => Objective(
    id: json['id'] as String,
    name: json['name'] as String,
    priority: ObjectivePriority.fromApi(json['priority'] as String),
  );

  final String id;
  final String name;
  final ObjectivePriority priority;
}
