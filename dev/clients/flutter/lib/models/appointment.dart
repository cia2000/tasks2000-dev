import 'objective.dart';

class Appointment {
  const Appointment({
    required this.id,
    required this.title,
    required this.description,
    required this.startInstant,
    required this.startTimeZone,
    required this.objective,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    final objective = json['objective'];
    return Appointment(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      startInstant: DateTime.parse(json['startInstant'] as String).toUtc(),
      startTimeZone: json['startTimeZone'] as String,
      objective: objective == null
          ? null
          : Objective.fromJson(objective as Map<String, dynamic>),
    );
  }

  final String id;
  final String title;
  final String? description;

  /// Instante inequívoco en UTC; no es la fecha local de la cita.
  final DateTime startInstant;

  /// Identificador IANA de la zona usada al crear la cita.
  final String startTimeZone;

  final Objective? objective;
}
