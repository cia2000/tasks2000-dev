import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'config/app_config.dart';

void main() {
  runApp(TasksApp(config: AppConfig.fromEnvironment()));
}
