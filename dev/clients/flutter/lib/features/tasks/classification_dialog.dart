import 'package:material_ui/material_ui.dart';

import '../../models/task.dart';
import '../../services/task_api.dart';

class ClassificationDialog extends StatefulWidget {
  const ClassificationDialog({
    super.key,
    required this.task,
    required this.api,
  });
  final Task task;
  final TaskApi api;

  @override
  State<ClassificationDialog> createState() => _ClassificationDialogState();
}

class _ClassificationDialogState extends State<ClassificationDialog> {
  late String important;
  late String urgent;
  bool saving = false;
  String? error;

  String encode(bool? value) =>
      value == null ? 'unset' : (value ? 'yes' : 'no');
  bool? decode(String value) => value == 'unset' ? null : value == 'yes';

  @override
  void initState() {
    super.initState();
    important = encode(widget.task.important);
    urgent = encode(widget.task.urgent);
  }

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

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: AlertDialog(
      title: const Text('Clasificar tarea'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.task.title),
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: important,
              decoration: const InputDecoration(labelText: 'Importancia'),
              items: const [
                DropdownMenuItem(value: 'unset', child: Text('Sin indicar')),
                DropdownMenuItem(value: 'yes', child: Text('Importante')),
                DropdownMenuItem(value: 'no', child: Text('No importante')),
              ],
              onChanged: saving
                  ? null
                  : (value) => setState(() => important = value!),
            ),
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: urgent,
              decoration: const InputDecoration(labelText: 'Urgencia'),
              items: const [
                DropdownMenuItem(value: 'unset', child: Text('Sin indicar')),
                DropdownMenuItem(value: 'yes', child: Text('Urgente')),
                DropdownMenuItem(value: 'no', child: Text('No urgente')),
              ],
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
