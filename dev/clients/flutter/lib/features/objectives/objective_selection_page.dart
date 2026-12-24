import 'package:material_ui/material_ui.dart';

import '../../models/objective.dart';
import '../../services/cycle2_api.dart';

/// El resultado no nulo distingue confirmar "sin objetivo" de cancelar.
class ObjectiveSelection {
  const ObjectiveSelection(this.objective);
  final Objective? objective;
}

class ObjectiveSelectionPage extends StatefulWidget {
  const ObjectiveSelectionPage({super.key, required this.api, this.selected});
  final Cycle2Api api;
  final Objective? selected;

  @override
  State<ObjectiveSelectionPage> createState() => _ObjectiveSelectionPageState();
}

class _ObjectiveSelectionPageState extends State<ObjectiveSelectionPage> {
  List<Objective> _objectives = [];
  Objective? _selected;
  bool _loading = true;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.selected;
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = false;
    });
    try {
      final objectives = await widget.api.objectives();
      if (mounted) setState(() => _objectives = objectives);
    } on Cycle2ApiException {
      if (mounted) setState(() => _error = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Seleccionar objetivo')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_loading)
                const Center(child: CircularProgressIndicator())
              else if (_error) ...[
                const Text('No se pudieron cargar los objetivos.'),
                TextButton(
                  onPressed: _load,
                  child: const Text('Volver a cargar'),
                ),
              ] else ...[
                ListTile(
                  title: const Text('Sin objetivo'),
                  leading: Icon(
                    _selected == null
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                  ),
                  onTap: () => setState(() => _selected = null),
                ),
                if (_objectives.isEmpty)
                  const Text('No hay objetivos disponibles.'),
                for (final objective in _objectives)
                  ListTile(
                    title: Text(objective.name),
                    subtitle: Text(
                      'ID: ${objective.id}\nPrioridad: ${objective.priority.apiValue}',
                    ),
                    isThreeLine: true,
                    leading: Icon(
                      _selected?.id == objective.id
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                    ),
                    onTap: () => setState(() => _selected = objective),
                  ),
                if (_selected != null &&
                    !_objectives.any((o) => o.id == _selected!.id))
                  const Text(
                    'El objetivo seleccionado ya no está disponible. Selecciona otro o elige sin objetivo.',
                  ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed:
                      _selected != null &&
                          !_objectives.any((o) => o.id == _selected!.id)
                      ? null
                      : () =>
                            Navigator.of(context)
                                .pop(ObjectiveSelection(_selected)),
                  child: const Text('Confirmar selección'),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
