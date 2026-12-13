import 'package:material_ui/material_ui.dart';

import 'config/app_config.dart';
import 'features/tasks/classification_dialog.dart';
import 'models/task.dart';
import 'services/task_api.dart';

class TasksApp extends StatelessWidget {
  const TasksApp({super.key, required this.config, this.api});

  final AppConfig config;
  final TaskApi? api;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Tasks2000',
    home: TaskPage(api: api ?? TaskApi(config.apiBaseUrl)),
  );
}

class TaskPage extends StatefulWidget {
  const TaskPage({super.key, required this.api});
  final TaskApi api;

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  List<Task> _tasks = [];
  bool _loading = true;
  bool _saving = false;
  final Set<String> _completing = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final tasks = await widget.api.pending();
      if (mounted) setState(() => _tasks = tasks);
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'No se pudieron cargar las tareas. Comprueba la conexión e inténtalo de nuevo.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _create() async {
    if (!_form.currentState!.validate() || _saving) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final task = await widget.api.create(
        _title.text.trim(),
        _description.text.isEmpty ? null : _description.text,
      );
      if (!mounted) return;
      setState(() {
        _tasks = [..._tasks, task];
        _title.clear();
        _description.clear();
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Tarea creada.')));
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'No se pudo crear la tarea. Comprueba la conexión antes de volver a intentarlo.',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _classify(Task task) async {
    final updated = await showDialog<Task>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ClassificationDialog(task: task, api: widget.api),
    );
    if (updated != null && mounted) {
      setState(
        () => _tasks = _tasks
            .map((item) => item.id == updated.id ? updated : item)
            .toList(),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Clasificación guardada.')));
    }
  }

  Future<void> _complete(Task task) async {
    if (_completing.contains(task.id)) return;
    setState(() {
      _completing.add(task.id);
      _error = null;
    });
    try {
      await widget.api.complete(task.id);
      if (!mounted) return;
      setState(() => _tasks.removeWhere((item) => item.id == task.id));
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Tarea completada.')));
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'No se pudo confirmar la finalización. Comprueba la conexión y vuelve a cargar las tareas.',
        );
      }
    } finally {
      if (mounted) setState(() => _completing.remove(task.id));
    }
  }

  Widget _section(String title, List<Task> tasks) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          if (tasks.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('Sin tareas.'),
            ),
          ...tasks.map(
            (task) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                Text(task.title),
                if (task.description != null) Text(task.description!),
                Wrap(
                  children: [
                    TextButton(
                      onPressed: _completing.contains(task.id)
                          ? null
                          : () => _classify(task),
                      child: const Text('Clasificar'),
                    ),
                    TextButton(
                      onPressed: _completing.contains(task.id)
                          ? null
                          : () => _complete(task),
                      child: Text(
                        _completing.contains(task.id)
                            ? 'Guardando…'
                            : 'Completar',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _matrix() {
    final groups = [
      ('Importante y urgente', true, true),
      ('Importante y no urgente', true, false),
      ('No importante y urgente', false, true),
      ('No importante y no urgente', false, false),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth >= 500
            ? constraints.maxWidth / 2
            : constraints.maxWidth;
        return Wrap(
          children: [
            for (final (label, important, urgent) in groups)
              SizedBox(
                width: width,
                child: _section(
                  label,
                  _tasks
                      .where(
                        (task) =>
                            task.important == important &&
                            task.urgent == urgent,
                      )
                      .toList(),
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    widget.api.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tasks2000')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Form(
                key: _form,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _title,
                      decoration: const InputDecoration(labelText: 'Título'),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Introduce un título.'
                          : null,
                    ),
                    TextFormField(
                      controller: _description,
                      decoration: const InputDecoration(
                        labelText: 'Descripción (opcional)',
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _saving ? null : _create,
                      child: Text(_saving ? 'Guardando…' : 'Crear tarea'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Tareas pendientes', style: TextStyle(fontSize: 20)),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                TextButton(
                  onPressed: _loading ? null : _load,
                  child: const Text('Volver a cargar'),
                ),
              ],
              if (_loading)
                const Center(child: CircularProgressIndicator())
              else ...[
                _section(
                  'Sin clasificar',
                  _tasks
                      .where(
                        (task) => task.important == null || task.urgent == null,
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Matriz de Eisenhower',
                  style: TextStyle(fontSize: 20),
                ),
                _matrix(),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
