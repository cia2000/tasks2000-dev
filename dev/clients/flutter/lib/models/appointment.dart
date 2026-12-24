import 'objective.dart';

/// The Appointment class represents an appointment with its details, including
/// its title, description, start time, time zone, and associated objective.
class Appointment {
  const Appointment({
    required this.id,
    required this.title,
    required this.description,
    required this.startInstant,
    required this.startTimeZone,
    required this.objective,
  });

  /// Creates an Appointment instance from a JSON map. It parses the necessary 
  /// fields and handles the optional objective field. 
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

  // values of the appointment, including its unique identifier, 
  // title and description, start time in UTC, time zone, 
  // and associated objective.
  final String id;
  final String title;
  final String? description;
  // Instante inequívoco en UTC; no es la fecha local de la cita.
  final DateTime startInstant;
  // Identificador IANA de la zona usada al crear la cita.
  final String startTimeZone;
  final Objective? objective;
}
