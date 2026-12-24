import 'package:material_ui/material_ui.dart';

import '../../models/task.dart';
import '../../services/task_api.dart';

/// The ClassificationDialog widget allows users to classify a task 
/// as important or urgent.
class ClassificationDialog extends StatefulWidget {
  const ClassificationDialog({
    super.key,
    required this.task,
    required this.api,
  });
  // The task to be classified.
  final Task task;
  // The API service used to classify the task.
  final TaskApi api;

  /// Creates a new instance of the ClassificationDialog widget.
  @override
  State<ClassificationDialog> createState() => _ClassificationDialogState();
}

/// The state class for the ClassificationDialog widget. It manages the
/// classification process, including saving the classification and handling errors.
class _ClassificationDialogState extends State<ClassificationDialog> {
  
  // ------------------------------------
  // STATE VARIABLES
  // ------------------------------------

  late String important;
  late String urgent;
  bool saving = false;
  String? error;

  // encodes a boolean value into a string representation for the dropdown menu.
  String encode(bool? value) =>
      value == null ? 'unset' : (value ? 'yes' : 'no');
  bool? decode(String value) => value == 'unset' ? null : value == 'yes';

  @override
  void initState() {
    super.initState();
    important = encode(widget.task.important);
    urgent = encode(widget.task.urgent);
  }

  // ------------------------------------------------
  // PRIVATE METHODS
  // ------------------------------------------------ 

  /// Saves the classification of the task by sending a request to the API.
  Future<void> save() async {
    setState(() {
      saving = true;
      error = null;
    });
    try {
      final task = await widget.api.classify(
        widget.task.id,
        decode(important),
        decode(urgent),
      );
      if (mounted) Navigator.of(context).pop(task);
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'No se pudo guardar la clasificación. Comprueba la conexión e inténtalo de nuevo.',
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  // ----------------------------------------------------------------
  // UI WIDGETS
  // ----------------------------------------------------------------

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    // Handles the case where the user tries to navigate back while saving.
    child: AlertDialog(
      title: const Text('Clasificar tarea'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.task.title),
            // Dropdown for selecting the importance of the task. 
            // It is disabled while saving.
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: important,
              decoration: const InputDecoration(labelText: 'Importancia'),
              items: const [
                DropdownMenuItem(value: 'unset', child: Text('Sin indicar')),
                DropdownMenuItem(value: 'yes', child: Text('Importante')),
                DropdownMenuItem(value: 'no', child: Text('No importante')),
              ],
              // Updates the selected importance when the dropdown value changes,
              onChanged: saving
                  ? null
                  : (value) => setState(() => important = value!),
            ),
            // Dropdown for selecting the urgency of the task.
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: urgent,
              decoration: const InputDecoration(labelText: 'Urgencia'),
              items: const [
                DropdownMenuItem(value: 'unset', child: Text('Sin indicar')),
                DropdownMenuItem(value: 'yes', child: Text('Urgente')),
                DropdownMenuItem(value: 'no', child: Text('No urgente')),
              ],
              // Updates the selected urgency when the dropdown value changes,
              onChanged: saving
                  ? null
                  : (value) => setState(() => urgent = value!),
            ),
            if (error != null)
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
      // Action buttons for cancelling or saving the classification.
      actions: [
        TextButton(
          onPressed: saving ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: saving ? null : save,
          child: Text(saving ? 'Guardando…' : 'Guardar'),
        ),
      ],
    ),
  );
}
