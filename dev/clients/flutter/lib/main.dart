import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'config/app_config.dart';


// The entry point of the application.
void main() {
  // Run the app with the configuration loaded from the environment variables.
  runApp(
    // Initialize the TasksApp widget with the configuration.
    TasksApp(config: AppConfig.fromEnvironment())
  );
}
