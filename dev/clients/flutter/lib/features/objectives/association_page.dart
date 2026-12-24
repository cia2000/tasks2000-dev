import 'package:material_ui/material_ui.dart';

import '../../models/objective.dart';
import '../../services/cycle2_api.dart';
import 'objective_selection_page.dart';

/// The AssociationPage widget allows users to view and manage the association
/// of an appointment or task with an objective. It provides functionality to
/// load the current association, select a new objective, and save changes.
class AssociationPage extends StatefulWidget {
  const AssociationPage({
    super.key,
    required this.api,
    required this.itemId,
    required this.itemTitle,
    required this.isAppointment,
  });
  final Cycle2Api api;
  final String itemId;
  final String itemTitle;
  final bool isAppointment;

  // Creates a new instance of the AssociationPage widget.
  @override
  State<AssociationPage> createState() => _AssociationPageState();
}

/// The state class for the AssociationPage widget. It manages the loading, 
/// selection, and saving of the association between an appointment or task and an objective.
class _AssociationPageState extends State<AssociationPage> {
  
  // ------------------------------------
  // STATE VARIABLES
  // ------------------------------------

  Objective? _current;
  Objective? _selected;
  bool _loading = true;
  bool _saving = false;
  bool _uncertain = false;
  bool _changed = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ------------------------------------------------
  // PRIVATE METHODS
  // ------------------------------------------------

  // Loads the current association of the appointment or task with an objective.
  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final objective = widget.isAppointment
          ? await widget.api.appointmentObjective(widget.itemId)
          : await widget.api.taskObjective(widget.itemId);
      if (mounted) {
        setState(() {
          _current = objective;
          _selected = objective;
          _uncertain = false;
        });
      }
    } on Cycle2ApiException {
      if (mounted) {
        setState(
          () =>
              _error = 'No se pudo consultar la asociación. Vuelve a cargarla.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Opens the ObjectiveSelectionPage to allow the user to select a new objective.
  Future<void> _select() async {
    final result = await Navigator.of(context).push<ObjectiveSelection>(
      MaterialPageRoute(
        builder: (_) =>
            ObjectiveSelectionPage(api: widget.api, selected: _selected),
      ),
    );
    if (mounted && result != null) setState(() => _selected = result.objective);
  }

  // Saves the selected objective as the new association for the appointment or task.
  Future<void> _save() async {
    if (_saving || _loading || _uncertain) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final objective = widget.isAppointment
          ? await widget.api.setAppointmentObjective(
              widget.itemId,
              _selected?.id,
            )
          : await widget.api.setTaskObjective(widget.itemId, _selected?.id);
      if (mounted) {
        setState(() {
          _current = objective;
          _selected = objective;
          _changed = true;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Asociación guardada.')));
      }
    } on Cycle2ApiException catch (error) {
      if (mounted) {
        setState(() {
          _uncertain = error.outcomeUnknown;
          if (_uncertain) _changed = true;
          _error = _uncertain
              ? 'No se confirmó el cambio. Puede haberse guardado; consulta la asociación antes de volver a intentarlo.'
              : error.message;
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ----------------------------------------------------------------
  // WIDGETS
  // ----------------------------------------------------------------

  // Displays the details of the given objective, or indicates that no 
  // objective is associated.
  Widget _objectiveDetails(Objective? objective) => objective == null
      ? const Text('Sin objetivo')
      : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(objective.name),
            SelectableText('ID: ${objective.id}'),
            Text('Prioridad: ${objective.priority.apiValue}'),
          ],
        );

  // ----------------------------------------------------------------
  // UI BUILD METHOD
  // ----------------------------------------------------------------

  @override
  Widget build(BuildContext context) => PopScope<bool>(
    // Determines whether the page can be popped based 
    // on the saving state and changes.
    canPop: !_saving && !_changed,
    // Handles the result when the page is popped, 
    // returning true if changes were made.
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && !_saving && _changed) Navigator.of(context).pop(true);
    },
    // Builds the main scaffold of the page, including the app bar and body content.
    child: Scaffold(
      appBar: AppBar(title: const Text('Objetivo asociado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.itemTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (_loading)
                  const Center(child: CircularProgressIndicator())
                else if (_error != null && !_uncertain) ...[
                  Text(_error!),
                  // Button for reloading the association when an error occurs.
                  TextButton(
                    onPressed: _load,
                    child: const Text('Volver a cargar'),
                  ),
                ] else ...[
                  const SizedBox(height: 12),
                  const Text('Asociación consultada:'),
                  _objectiveDetails(_current),
                  const SizedBox(height: 12),
                  const Text('Selección pendiente:'),
                  _objectiveDetails(_selected),
                  // Button for selecting a new objective. It is disabled 
                  // if a save operation is in progress or if the outcome is uncertain.
                  TextButton(
                    onPressed: _saving || _uncertain ? null : _select,
                    child: const Text('Elegir objetivo'),
                  ),
                  // Button for saving the selected objective. It is disabled if 
                  // a save operation is in progress, if the outcome is uncertain, 
                  // or if the selected objective is the same as the current one.
                  ElevatedButton(
                    onPressed:
                        _saving || _uncertain || _current?.id == _selected?.id
                        ? null
                        : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar asociación'),
                  ),
                  if (_error != null) Text(_error!),
                  if (_uncertain)
                    // Button for reloading the association when the 
                    // outcome is uncertain.
                    TextButton(
                      onPressed: _load,
                      child: const Text('Consultar asociación de nuevo'),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
