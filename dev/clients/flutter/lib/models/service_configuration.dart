
/// Represents the configuration of the service, including the appointment time zone.
class ServiceConfiguration {
  const ServiceConfiguration({required this.appointmentTimeZone});

  // Creates a ServiceConfiguration instance from a JSON map. It parses the 
  // necessary fields and handles the appointment time zone.  
  factory ServiceConfiguration.fromJson(Map<String, dynamic> json) =>
      ServiceConfiguration(
        // Extracts the appointment time zone from the JSON map, ensuring it is a string.
        appointmentTimeZone: json['appointmentTimeZone'] as String,
      );

  final String appointmentTimeZone;
}
