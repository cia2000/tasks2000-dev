import 'package:material_ui/material_ui.dart';

import '../../models/objective.dart';
import '../../services/cycle2_api.dart';

/// Returns a human-readable label for the given objective priority.
String _priorityLabel(ObjectivePriority priority) => switch (priority) {
  ObjectivePriority.high => 'Alta',
  ObjectivePriority.medium => 'Media',
  ObjectivePriority.low => 'Baja',
};

// Enum representing the result of the objective form, indicating whether 
// the objective was saved or if the outcome is uncertain.
enum _FormResult { saved, uncertain }

/// The ObjectivesPage widget displays a list of objectives and allows users 
/// to create or edit objectives. It fetches the objectives from the API and 
/// handles loading, error states
class ObjectivesPage extends StatefulWidget {
  const ObjectivesPage({super.key, required this.api});

  final Cycle2Api api;

  // Creates a new instance of the ObjectivesPage widget.
  @override
  State<ObjectivesPage> createState() => _ObjectivesPageState();
}

/// The state class for the ObjectivesPage widget. It manages the loading,
/// error states, and the list of objectives. It also handles the creation and
/// editing of objectives through a form.
class _ObjectivesPageState extends State<ObjectivesPage> {
  // ------------------------------------
  // STATE VARIABLES
  // ------------------------------------
  List<Objective> _objectives = [];
  bool _loading = true;
  String? _error;
  bool _uncertain = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ------------------------------------------------
  // PRIVATE METHODS
  // ------------------------------------------------ 

  /// Loads the list of objectives from the API and updates the state accordingly.
  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final objectives = await widget.api.objectives();
      if (mounted) setState(() => _objectives = objectives);
    } on Cycle2ApiException {
      if (mounted) {
        setState(
          () => _error =
              'No se pudieron cargar los objetivos. Comprueba la conexión.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Opens the objective form for creating a new objective or editing an existing one.
  Future<void> _openForm([Objective? objective]) async {
    final result = await Navigator.of(context).push<_FormResult>(
      MaterialPageRoute(
        builder: (_) => _ObjectiveForm(api: widget.api, objective: objective),
      ),
    );
    if (!mounted || result == null) return;
    setState(() => _uncertain = result == _FormResult.uncertain);
    await _load();
    if (mounted && result == _FormResult.saved) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Objetivo guardado.')));
    }
  }

  // ----------------------------------------------------------------
  // UI WIDGETS
  // ----------------------------------------------------------------

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Objetivos')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Button for creating a new objective.
              ElevatedButton(
                // Opens the objective form for creating a new objective.
                onPressed: () => _openForm(),
                child: const Text('Crear objetivo'),
              ),
              if (_uncertain)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'No se confirmó el guardado. Consulta la lista antes de volver a intentarlo; '
                    'puede haber objetivos con el mismo nombre.',
                  ),
                ),
              if (_error != null) ...[
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                // Button for reloading the objectives when an error occurs.
                TextButton(
                  onPressed: _loading ? null : _load,
                  child: const Text('Volver a cargar'),
                ),
              ],
              if (_loading)
                const Center(child: CircularProgressIndicator())
              else if (_error == null && _objectives.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No hay objetivos.'),
                )
              else if (_error == null)
                // Displays a list of objectives with options to edit each one.
                ..._objectives.map(
                  // Displays a card for each objective, showing its 
                  // details and an edit button.
                  (objective) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            objective.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Prioridad: ${_priorityLabel(objective.priority)}',
                          ),
                          const Text('Identificador:'),
                          SelectableText(objective.id),
                          // Button for editing the objective. It opens the 
                          // objective form with the current objective's details.  
                          TextButton(
                            onPressed: () => _openForm(objective),
                            child: const Text('Editar'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}


/// The _ObjectiveForm widget provides a form for creating or editing an objective.
class _ObjectiveForm extends StatefulWidget {
  const _ObjectiveForm({required this.api, this.objective});

  final Cycle2Api api;
  final Objective? objective;

  /// Creates a new instance of the _ObjectiveForm widget.
  @override
  State<_ObjectiveForm> createState() => _ObjectiveFormState();
}

/// The state class for the _ObjectiveForm widget. It manages the form fields,
/// validation, saving state, and error handling for creating or editing an objective.
class _ObjectiveFormState extends State<_ObjectiveForm> {
  
  // ------------------------------------
  // STATE VARIABLES
  // ------------------------------------

  final _form = GlobalKey<FormState>();
  late final TextEditingController _name;
  late ObjectivePriority _priority;
  bool _saving = false;
  bool _uncertain = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.objective?.name ?? '');
    _priority = widget.objective?.priority ?? ObjectivePriority.medium;
  }

  // ----------------------------------------------------------------
  // LIFECYCLE METHODS
  // ----------------------------------------------------------------

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }


  // ------------------------------------------------
  // PRIVATE METHODS
  // ------------------------------------------------

  /// Saves the objective by sending the data to the API. It handles validation,
  /// saving state, and error handling. If the save is successful, it pops the
  /// form with a result indicating that the objective was saved. If the outcome
  /// is uncertain, it sets the state to reflect that and displays an error message.
  Future<void> _save() async {
    if (_saving || _uncertain || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final objective = widget.objective;
      if (objective == null) {
        await widget.api.createObjective(_name.text.trim(), _priority);
      } else {
        await widget.api.updateObjective(
          objective.id,
          name: _name.text.trim(),
          priority: _priority,
        );
      }
      if (mounted) Navigator.of(context).pop(_FormResult.saved);
    } on Cycle2ApiException catch (error) {
      if (mounted) {
        setState(() {
          _uncertain = error.outcomeUnknown;
          _error = error.outcomeUnknown
              ? 'No se pudo confirmar el guardado. El cambio puede haberse realizado. '
                    'Vuelve a la lista y comprueba los datos antes de intentarlo de nuevo.'
              : error.message;
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ----------------------------------------------------------------
  // UI WIDGETS
  // ----------------------------------------------------------------
  @override
  Widget build(BuildContext context) => PopScope<_FormResult>(
    // Prevents the user from navigating back while saving or if the outcome 
    // is uncertain.
    canPop: !_saving && !_uncertain,
    // Handles the case where the user tries to navigate back while the 
    // outcome is uncertain.
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _uncertain && !_saving) {
        Navigator.of(context).pop(_FormResult.uncertain);
      }
    },
    //
    child: Scaffold(
      appBar: AppBar(
        title: Text(
          widget.objective == null ? 'Crear objetivo' : 'Editar objetivo',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Text field for entering the objective name. It is 
                  // disabled while saving or if the outcome is uncertain.
                  TextFormField(
                    controller: _name,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Introduce un nombre.'
                        : null,
                  ),
                  // Dropdown for selecting the objective priority. It is 
                  // disabled while saving or if the outcome is uncertain.
                  const SizedBox(height: 12),
                  // Dropdown for selecting the objective priority. It is 
                  // disabled while saving or if the outcome is uncertain.
                  DropdownButtonFormField<ObjectivePriority>(
                    initialValue: _priority,
                    decoration: const InputDecoration(labelText: 'Prioridad'),
                    items: [
                      for (final priority in ObjectivePriority.values)
                        // Creates a dropdown menu item for each priority level,
                        // displaying its human-readable label.
                        DropdownMenuItem(
                          value: priority,
                          child: Text(_priorityLabel(priority)),
                        ),
                    ],
                    // Updates the selected priority when the dropdown value changes,
                    onChanged: _saving || _uncertain
                        ? null
                        : (value) {
                            if (value != null) {
                              setState(() => _priority = value);
                            }
                          },
                  ),
                  if (widget.objective != null) ...[
                    const SizedBox(height: 12),
                    const Text('Identificador:'),
                    SelectableText(widget.objective!.id),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  // Button for saving the objective. It is disabled while 
                  // saving or if the outcome is uncertain. When pressed, 
                  // it invokes the _save method.
                  ElevatedButton(
                    onPressed: _saving || _uncertain ? null : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar objetivo'),
                  ),
                  if (_uncertain)
                    // Button for returning to the list when the outcome is uncertain.
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pop(_FormResult.uncertain),
                      child: const Text('Volver a la lista'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
