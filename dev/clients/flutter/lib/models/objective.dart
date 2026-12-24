enum ObjectivePriority {
  high,
  medium,
  low;

  String get apiValue => name.toUpperCase();

  static ObjectivePriority fromApi(String value) => switch (value) {
    'HIGH' => ObjectivePriority.high,
    'MEDIUM' => ObjectivePriority.medium,
    'LOW' => ObjectivePriority.low,
    _ => throw FormatException('Prioridad de objetivo desconocida: $value'),
  };
}

class Objective {
  const Objective({
    required this.id,
    required this.name,
    required this.priority,
  });

  factory Objective.fromJson(Map<String, dynamic> json) => Objective(
    id: json['id'] as String,
    name: json['name'] as String,
    priority: ObjectivePriority.fromApi(json['priority'] as String),
  );

  final String id;
  final String name;
  final ObjectivePriority priority;
}
