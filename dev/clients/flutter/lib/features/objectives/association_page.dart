import 'package:material_ui/material_ui.dart';

import '../../models/objective.dart';
import '../../services/cycle2_api.dart';
import 'objective_selection_page.dart';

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

  @override
  State<AssociationPage> createState() => _AssociationPageState();
}

class _AssociationPageState extends State<AssociationPage> {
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

  Future<void> _select() async {
    final result = await Navigator.of(context).push<ObjectiveSelection>(
      MaterialPageRoute(
        builder: (_) =>
            ObjectiveSelectionPage(api: widget.api, selected: _selected),
      ),
    );
    if (mounted && result != null) setState(() => _selected = result.objective);
  }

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

  @override
  Widget build(BuildContext context) => PopScope<bool>(
    canPop: !_saving && !_changed,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && !_saving && _changed) Navigator.of(context).pop(true);
    },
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
                  TextButton(
                    onPressed: _saving || _uncertain ? null : _select,
                    child: const Text('Elegir objetivo'),
                  ),
                  ElevatedButton(
                    onPressed:
                        _saving || _uncertain || _current?.id == _selected?.id
                        ? null
                        : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar asociación'),
                  ),
                  if (_error != null) Text(_error!),
                  if (_uncertain)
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
