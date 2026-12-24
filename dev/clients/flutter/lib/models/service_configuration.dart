class ServiceConfiguration {
  const ServiceConfiguration({required this.appointmentTimeZone});

  factory ServiceConfiguration.fromJson(Map<String, dynamic> json) =>
      ServiceConfiguration(
        appointmentTimeZone: json['appointmentTimeZone'] as String,
      );

  final String appointmentTimeZone;
}
