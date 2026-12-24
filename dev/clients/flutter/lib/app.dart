import 'package:material_ui/material_ui.dart';

import 'config/app_config.dart';
import 'features/appointments/appointments_page.dart';
import 'features/objectives/association_page.dart';
import 'features/objectives/objective_selection_page.dart';
import 'features/objectives/objectives_page.dart';
import 'features/tasks/classification_dialog.dart';
import 'models/objective.dart';
import 'models/task.dart';
import 'services/cycle2_api.dart';
import 'services/task_api.dart';

class TasksApp extends StatelessWidget {
  const TasksApp({super.key, required this.config, this.api, this.cycle2Api});

  final AppConfig config;
  final TaskApi? api;
  final Cycle2Api? cycle2Api;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Tasks2000',
    home: TaskPage(
      api: api ?? TaskApi(config.apiBaseUrl),
      cycle2Api: cycle2Api ?? Cycle2Api(config.apiBaseUrl),
    ),
  );
}

class TaskPage extends StatefulWidget {
  const TaskPage({super.key, required this.api, required this.cycle2Api});
  final TaskApi api;
  final Cycle2Api cycle2Api;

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
  bool _createUncertain = false;
  Objective? _newTaskObjective;
  final Set<String> _completing = {};
  final Map<String, Objective?> _taskObjectives = {};
  final Set<String> _objectivesLoading = {};
  final Set<String> _objectivesFailed = {};
  final Map<String, int> _objectiveRequests = {};
  int _requestSequence = 0;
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
      if (mounted) {
        setState(() {
          _tasks = tasks;
          _createUncertain = false;
          _taskObjectives.clear();
          _objectivesLoading.clear();
          _objectivesFailed.clear();
          _objectiveRequests.clear();
        });
        for (final task in tasks) {
          _refreshObjective(task.id);
        }
      }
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

  Future<void> _refreshObjective(String taskId) async {
    final request = ++_requestSequence;
    setState(() {
      _objectiveRequests[taskId] = request;
      _objectivesLoading.add(taskId);
      _objectivesFailed.remove(taskId);
    });
    try {
      final objective = await widget.cycle2Api.taskObjective(taskId);
      if (mounted && _objectiveRequests[taskId] == request) {
        setState(() => _taskObjectives[taskId] = objective);
      }
    } on Cycle2ApiException {
      if (mounted && _objectiveRequests[taskId] == request) {
        setState(() => _objectivesFailed.add(taskId));
      }
    } finally {
      if (mounted && _objectiveRequests[taskId] == request) {
        setState(() => _objectivesLoading.remove(taskId));
      }
    }
  }

  Future<void> _create() async {
    if (!_form.currentState!.validate() || _saving || _createUncertain) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final task = _newTaskObjective == null
          ? await widget.api.create(
              _title.text.trim(),
              _description.text.isEmpty ? null : _description.text,
            )
          : await widget.cycle2Api.createTask(
              title: _title.text.trim(),
              description: _description.text.isEmpty ? null : _description.text,
              objectiveId: _newTaskObjective!.id,
            );
      if (!mounted) return;
      setState(() {
        _tasks = [..._tasks, task];
        _title.clear();
        _description.clear();
        _newTaskObjective = null;
      });
      _refreshObjective(task.id);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Tarea creada.')));
    } on Cycle2ApiException catch (error) {
      if (mounted) {
        setState(() {
          _createUncertain = error.outcomeUnknown;
          _error = error.outcomeUnknown
              ? 'No se confirmó la creación. La tarea puede haberse guardado; vuelve a cargar y comprueba antes de reintentar.'
              : error.message;
        });
      }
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

  Future<void> _selectNewObjective() async {
    final result = await Navigator.of(context).push<ObjectiveSelection>(
      MaterialPageRoute(
        builder: (_) => ObjectiveSelectionPage(
          api: widget.cycle2Api,
          selected: _newTaskObjective,
        ),
      ),
    );
    if (mounted && result != null) {
      setState(() => _newTaskObjective = result.objective);
    }
  }

  Future<void> _association(Task task) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AssociationPage(
          api: widget.cycle2Api,
          itemId: task.id,
          itemTitle: task.title,
          isAppointment: false,
        ),
      ),
    );
    if (mounted && _tasks.any((item) => item.id == task.id)) {
      await _refreshObjective(task.id);
    }
  }

  Future<void> _openObjectives() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ObjectivesPage(api: widget.cycle2Api),
      ),
    );
    if (!mounted) return;
    for (final task in _tasks) {
      _refreshObjective(task.id);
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
      setState(() {
        _tasks.removeWhere((item) => item.id == task.id);
        _taskObjectives.remove(task.id);
        _objectivesLoading.remove(task.id);
        _objectivesFailed.remove(task.id);
        _objectiveRequests.remove(task.id);
      });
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
                if (_objectivesLoading.contains(task.id))
                  Text(
                    'Objetivo: consultando…',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else if (_objectivesFailed.contains(task.id))
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Objetivo: no se pudo consultar.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextButton(
                        onPressed: () => _refreshObjective(task.id),
                        child: const Text('Reintentar'),
                      ),
                    ],
                  )
                else if (_taskObjectives[task.id] != null)
                  Text(
                    'Objetivo: ${_taskObjectives[task.id]!.name}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                Wrap(
                  children: [
                    TextButton(
                      onPressed: _completing.contains(task.id)
                          ? null
                          : () => _association(task),
                      child: const Text('Objetivo'),
                    ),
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
    widget.cycle2Api.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Tasks2000'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => AppointmentsPage(api: widget.cycle2Api),
            ),
          ),
          child: const Text('Citas'),
        ),
        TextButton(onPressed: _openObjectives, child: const Text('Objetivos')),
      ],
    ),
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
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _newTaskObjective == null
                                ? 'Objetivo: ninguno'
                                : 'Objetivo: ${_newTaskObjective!.name}',
                          ),
                          if (_newTaskObjective != null)
                            SelectableText('ID: ${_newTaskObjective!.id}'),
                          TextButton(
                            onPressed: _saving || _createUncertain
                                ? null
                                : _selectNewObjective,
                            child: const Text('Elegir objetivo para la tarea'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _saving || _createUncertain ? null : _create,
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
