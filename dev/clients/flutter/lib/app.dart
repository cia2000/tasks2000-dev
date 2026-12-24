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

/// The TasksApp class is a StatelessWidget that serves
/// as the main entry point for the application.
class TasksApp extends StatelessWidget {
  const TasksApp({super.key, required this.config, this.api, this.cycle2Api});

  final AppConfig config;
  final TaskApi? api;
  final Cycle2Api? cycle2Api;

  /// Builds the MaterialApp with the title 'Tasks2000' and sets the home
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Tasks2000',
    home: TaskPage(
      api: api ?? TaskApi(config.apiBaseUrl),
      cycle2Api: cycle2Api ?? Cycle2Api(config.apiBaseUrl),
    ),
  );
}

/// The TaskPage class is a StatefulWidget that represents the main page
/// of the application, displaying tasks and providing functionality to
/// create, classify, and complete tasks.
class TaskPage extends StatefulWidget {
  const TaskPage({super.key, required this.api, required this.cycle2Api});
  final TaskApi api;
  final Cycle2Api cycle2Api;

  /// Creates the mutable state for this widget.
  @override
  State<TaskPage> createState() => _TaskPageState();
}

/// The _TaskPageState class manages the state of the TaskPage widget,
/// including loading tasks, handling user interactions, and updating the UI.
class _TaskPageState extends State<TaskPage> {

  // ------------------------------------------------------
  //   STATE VARIABLES
  // ------------------------------------------------------

  // Form key and controllers for managing task creation inputs.
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();

  // List of tasks currently displayed on the page.
  List<Task> _tasks = [];

  // State variables for managing loading, saving, and error states.
  bool _loading = true;
  bool _saving = false;
  bool _createUncertain = false;

  // The currently selected objective for a new task, if any.
  Objective? _newTaskObjective;

  // Sets to track tasks that are being completed,
  // objectives that are loading or failed, and a map
  // for task objectives.
  final Set<String> _completing = {};
  final Map<String, Objective?> _taskObjectives = {};
  final Set<String> _objectivesLoading = {};
  final Set<String> _objectivesFailed = {};
  final Map<String, int> _objectiveRequests = {};

  // A sequence number to track the order of requests and ensure
  // that only the latest response is processed.
  int _requestSequence = 0;

  // Variable to hold any error messages that occur during loading or saving.
  String? _error;

  /// On initialization, load the tasks from the API.
  @override
  void initState() {
    super.initState();
    _load();
  }


  // ------------------------------------------------------
  //   METHODS FOR LOADING AND MANAGING TASKS
  // ------------------------------------------------------ 

  /// Loads the list of pending tasks from the API and updates
  /// the state accordingly.
  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // Fetch the list of pending tasks from the API.
      final tasks = await widget.api.pending();
      // If the widget is still mounted, update the state with the loaded tasks.
      if (mounted) {
        setState(() {
          _tasks = tasks;
          _createUncertain = false;
          _taskObjectives.clear();
          _objectivesLoading.clear();
          _objectivesFailed.clear();
          _objectiveRequests.clear();
        });
        // Refresh the objectives for each loaded task.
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

  /// Refreshes the objective associated with a specific task by its ID.
  Future<void> _refreshObjective(String taskId) async {
    final request = ++_requestSequence;
    setState(() {
      _objectiveRequests[taskId] = request;
      _objectivesLoading.add(taskId);
      _objectivesFailed.remove(taskId);
    });
    try {
      // Fetch the objective associated with the task from the Cycle2 API.
      final objective = await widget.cycle2Api.taskObjective(taskId);
      // If the widget is still mounted and the request is the latest
      //for this task, update the state with the fetched objective.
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

  /// Creates a new task with the title and description provided in the form.
  /// If an objective is selected, it will be associated with the new task.
  Future<void> _create() async {
    // Validate the form and check if a save operation is already in progress
    // or if the creation outcome is uncertain.
    if (!_form.currentState!.validate() || _saving || _createUncertain) return;

    // Set the saving state to true and clear any previous error messages.
    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      // Create the new task using the appropriate API based on
      //whether an objective is selected.
      final task = _newTaskObjective == null
          // If no objective is selected, create the task using the TaskApi.
          ? await widget.api.create(
              _title.text.trim(),
              _description.text.isEmpty ? null : _description.text,
            )
          // If an objective is selected, create the task using the Cycle2Api
          : await widget.cycle2Api.createTask(
              title: _title.text.trim(),
              description: _description.text.isEmpty ? null : _description.text,
              objectiveId: _newTaskObjective!.id,
            );
      // If the widget is still mounted, update the state with the new task,
      // clear the form fields, and refresh the objective for the new task.
      if (!mounted) return;
      setState(() {
        _tasks = [..._tasks, task];
        _title.clear();
        _description.clear();
        _newTaskObjective = null;
      });
      _refreshObjective(task.id);

      // Show a SnackBar to inform the user that the task has been created successfully.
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

  /// Allows the user to select a new objective for the task.
  Future<void> _selectNewObjective() async {
    // Navigate to the ObjectiveSelectionPage and wait for the user
    // to select an objective.
    final result = await Navigator.of(context).push<ObjectiveSelection>(
      // Use MaterialPageRoute to navigate to the ObjectiveSelectionPage.
      MaterialPageRoute(
        // Pass the Cycle2Api instance and the currently selected
        // objective to the page.
        builder: (_) => ObjectiveSelectionPage(
          api: widget.cycle2Api,
          selected: _newTaskObjective,
        ),
      ),
    );

    // If the widget is still mounted and the user selected an objective,
    // update the state with the new objective.
    if (mounted && result != null) {
      setState(() => _newTaskObjective = result.objective);
    }
  }

  /// Associates the task with another item.
  Future<void> _association(Task task) async {
    await Navigator.of(context).push<bool>(
      // Navigate to the AssociationPage to allow the user
      // to associate the task with another item.
      MaterialPageRoute(
        builder: (_) => AssociationPage(
          api: widget.cycle2Api,
          itemId: task.id,
          itemTitle: task.title,
          isAppointment: false,
        ),
      ),
    );

    // After returning from the AssociationPage, refresh the objective
    // for the task if it is still present in the list of tasks.
    if (mounted && _tasks.any((item) => item.id == task.id)) {
      await _refreshObjective(task.id);
    }
  }

  /// Opens the ObjectivesPage to display the list of objectives.
  /// After returning, refreshes the objectives for all tasks.
  Future<void> _openObjectives() async {
    await Navigator.of(context).push(
      // Navigate to the ObjectivesPage to display the list of objectives.
      MaterialPageRoute<void>(
        builder: (_) => ObjectivesPage(api: widget.cycle2Api),
      ),
    );
    // After returning from the ObjectivesPage,
    // refresh the objectives for all tasks.
    if (!mounted) return;
    for (final task in _tasks) {
      _refreshObjective(task.id);
    }
  }

  /// Shows the ClassificationDialog to allow the user to classify the task.
  Future<void> _classify(Task task) async {
    // Show the ClassificationDialog and wait for the user to classify the task.
    final updated = await showDialog<Task>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ClassificationDialog(task: task, api: widget.api),
    );

    // If the widget is still mounted and the task was updated,
    // update the state with the updated task and show a SnackBar to inform
    // the user that the classification has been saved.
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

  /// Marks the specified task as completed and removes it from the list of tasks.
  Future<void> _complete(Task task) async {
    if (_completing.contains(task.id)) return;
    setState(() {
      _completing.add(task.id);
      _error = null;
    });
    try {
      // Call the API to mark the task as completed.
      await widget.api.complete(task.id);

      // If the widget is still mounted, update the state to
      // remove the completed task and show a SnackBar to inform
      // the user that the task has been completed.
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


  // ------------------------------------------------------
  //   UI WIDGETS
  // ------------------------------------------------------ 

  /// Builds a section of the UI displaying a list of tasks
  /// with the given title.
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
          // Map each task to a Column widget displaying
          // its details and actions.
          ...tasks.map(
            (task) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                // Display the task title and description, along with
                // the status of the associated objective.
                Text(task.title),
                if (task.description != null) Text(task.description!),
                if (_objectivesLoading.contains(task.id))
                  Text(
                    'Objetivo: consultando…',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else if (_objectivesFailed.contains(task.id))
                  // Display a message and a retry button if the objective
                  // could not be fetched for the task.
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
                  // Display the name of the associated objective for the task.
                  Text(
                    'Objetivo: ${_taskObjectives[task.id]!.name}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                // Display action buttons for associating, classifying, 
                // and completing the task.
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

  /// Builds a matrix layout to display tasks based on their 
  /// importance and urgency.
  Widget _matrix() {
    final groups = [
      ('Importante y urgente', true, true),
      ('Importante y no urgente', true, false),
      ('No importante y urgente', false, true),
      ('No importante y no urgente', false, false),
    ];
    // Use LayoutBuilder to determine the available width 
    // and adjust the layout accordingly.
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth >= 500
            ? constraints.maxWidth / 2
            : constraints.maxWidth;
        // Use Wrap to create a responsive layout for the matrix sections.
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


  // ------------------------------------------------------
  //   LIFECYCLE METHODS
  // ------------------------------------------------------

  /// Disposes of the controllers and closes the API clients 
  /// when the widget is removed from the widget tree.
  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    widget.api.close();
    widget.cycle2Api.close();
    super.dispose();
  }

  /// ------------------------------------------------------
  ///  UI BUILD METHOD
  /// ------------------------------------------------------

  /// Builds the main UI of the TaskPage, including the app bar,
  /// task creation form, and sections for displaying tasks.
  @override
  Widget build(BuildContext context) => Scaffold(
    // App bar with title and action buttons for navigating to
    // the AppointmentsPage and ObjectivesPage.
    appBar: AppBar(
      title: const Text('Tasks2000'),
      actions: [
        TextButton(
          // Navigates to the AppointmentsPage when the "Citas" button 
          // is pressed.
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => AppointmentsPage(api: widget.cycle2Api),
            ),
          ),
          child: const Text('Citas'),
        ),
        // Navigates to the ObjectivesPage when the "Objetivos" button 
        // is pressed.
        TextButton(onPressed: _openObjectives, child: const Text('Objetivos')),
      ],
    ),
    // The body of the page contains a scrollable view with padding,
    // centered content, and a constrained width for better readability.
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Form for creating a new task, including fields for title,
              // description, and selecting an objective.
              Form(
                key: _form,
                child: Column(
                  children: [
                    // TextFormField for entering the title of the new task.
                    TextFormField(
                      controller: _title,
                      decoration: const InputDecoration(labelText: 'Título'),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Introduce un título.'
                          : null,
                    ),
                    // TextFormField for entering an optional 
                    // description of the new task.
                    TextFormField(
                      controller: _description,
                      decoration: const InputDecoration(
                        labelText: 'Descripción (opcional)',
                      ),
                    ),
                    // Displays the currently selected objective for the new task,
                    // along with a button to choose a different objective.
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Displays the name of the selected objective or 
                          // indicates that none is selected.
                          Text(
                            _newTaskObjective == null
                                ? 'Objetivo: ninguno'
                                : 'Objetivo: ${_newTaskObjective!.name}',
                          ),
                          if (_newTaskObjective != null)
                            SelectableText('ID: ${_newTaskObjective!.id}'),
                          // TextButton for selecting a new objective 
                          // for the task.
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
                    // ElevatedButton for creating the new task.
                    // It is disabled if a save operation is in progress 
                    // or if the creation outcome is uncertain.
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
                // Displays an error message in red if there was an error 
                // loading or saving tasks.
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                // TextButton for retrying the loading of tasks if 
                // there was an error.
                TextButton(
                  onPressed: _loading ? null : _load,
                  child: const Text('Volver a cargar'),
                ),
              ],
              // Displays a CircularProgressIndicator while tasks are loading.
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
                // Displays the matrix layout of tasks based on 
                // their importance and urgency.
                _matrix(),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
