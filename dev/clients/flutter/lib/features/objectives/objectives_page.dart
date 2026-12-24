import 'package:material_ui/material_ui.dart';

import '../../models/objective.dart';
import '../../services/cycle2_api.dart';

String _priorityLabel(ObjectivePriority priority) => switch (priority) {
  ObjectivePriority.high => 'Alta',
  ObjectivePriority.medium => 'Media',
  ObjectivePriority.low => 'Baja',
};

enum _FormResult { saved, uncertain }

class ObjectivesPage extends StatefulWidget {
  const ObjectivesPage({super.key, required this.api});

  final Cycle2Api api;

  @override
  State<ObjectivesPage> createState() => _ObjectivesPageState();
}

class _ObjectivesPageState extends State<ObjectivesPage> {
  List<Objective> _objectives = [];
  bool _loading = true;
  String? _error;
  bool _uncertain = false;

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
              ElevatedButton(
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
                ..._objectives.map(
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

class _ObjectiveForm extends StatefulWidget {
  const _ObjectiveForm({required this.api, this.objective});

  final Cycle2Api api;
  final Objective? objective;

  @override
  State<_ObjectiveForm> createState() => _ObjectiveFormState();
}

class _ObjectiveFormState extends State<_ObjectiveForm> {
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

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) => PopScope<_FormResult>(
    canPop: !_saving && !_uncertain,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _uncertain && !_saving) {
        Navigator.of(context).pop(_FormResult.uncertain);
      }
    },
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
                  TextFormField(
                    controller: _name,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Introduce un nombre.'
                        : null,
                  ),
                  DropdownButtonFormField<ObjectivePriority>(
                    initialValue: _priority,
                    decoration: const InputDecoration(labelText: 'Prioridad'),
                    items: [
                      for (final priority in ObjectivePriority.values)
                        DropdownMenuItem(
                          value: priority,
                          child: Text(_priorityLabel(priority)),
                        ),
                    ],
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
                  ElevatedButton(
                    onPressed: _saving || _uncertain ? null : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar objetivo'),
                  ),
                  if (_uncertain)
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
