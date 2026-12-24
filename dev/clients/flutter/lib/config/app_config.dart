// This file defines the configuration for the application.

/// The AppConfig class holds the configuration values for the application.
class AppConfig {
  const AppConfig({required this.apiBaseUrl});

  // Factory constructor to create an AppConfig instance 
  // from environment variables.
  factory AppConfig.fromEnvironment() => const AppConfig(
    apiBaseUrl: String.fromEnvironment(
      // URL of data service API, defaulting 
      // to http://localhost:8000 if not set.
      'API_BASE_URL',
      defaultValue: 'http://localhost:8000',
    ),
  );

  final String apiBaseUrl;
}
