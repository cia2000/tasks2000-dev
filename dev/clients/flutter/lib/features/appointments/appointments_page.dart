import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../models/appointment.dart';
import '../../models/objective.dart';
import '../../services/cycle2_api.dart';
import '../objectives/association_page.dart';
import '../objectives/objective_selection_page.dart';

enum _Result { saved, uncertain }

String _displayStart(Appointment appointment) {
  try {
    tzdata.initializeTimeZones();
    final local = tz.TZDateTime.from(
      appointment.startInstant,
      tz.getLocation(appointment.startTimeZone),
    );
    String two(int value) => value.toString().padLeft(2, '0');
    return '${local.year.toString().padLeft(4, '0')}-${two(local.month)}-${two(local.day)} '
        '${two(local.hour)}:${two(local.minute)} (${appointment.startTimeZone})';
  } on tz.LocationNotFoundException {
    return 'No se puede convertir a ${appointment.startTimeZone}. '
        'Instante UTC: ${appointment.startInstant.toIso8601String()}';
  }
}

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key, required this.api});
  final Cycle2Api api;

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  List<Appointment> _appointments = [];
  bool _loading = true;
  bool _uncertain = false;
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
      final appointments = await widget.api.appointments();
      if (mounted) setState(() => _appointments = appointments);
    } on Cycle2ApiException {
      if (mounted) {
        setState(
          () => _error =
              'No se pudieron cargar las citas. Comprueba la conexión.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _create() async {
    final result = await Navigator.of(context).push<_Result>(
      MaterialPageRoute(builder: (_) => _AppointmentForm(api: widget.api)),
    );
    if (!mounted || result == null) return;
    setState(() => _uncertain = result == _Result.uncertain);
    await _load();
    if (mounted && result == _Result.saved) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Cita creada.')));
    }
  }

  Future<void> _association(Appointment appointment) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AssociationPage(
          api: widget.api,
          itemId: appointment.id,
          itemTitle: appointment.title,
          isAppointment: true,
        ),
      ),
    );
    if (mounted && changed == true) await _load();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Citas pendientes')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                onPressed: _create,
                child: const Text('Crear cita'),
              ),
              if (_uncertain)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'No se confirmó la creación. Consulta las citas antes de volver a intentarlo; podría haberse guardado.',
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
              else if (_error == null && _appointments.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No hay citas pendientes.'),
                )
              else if (_error == null)
                ..._appointments.map(
                  (appointment) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appointment.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (appointment.description != null)
                            Text(appointment.description!),
                          Text(_displayStart(appointment)),
                          if (appointment.objective != null)
                            Text('Objetivo: ${appointment.objective!.name}'),
                          if (appointment.objective == null)
                            const Text('Objetivo: ninguno'),
                          TextButton(
                            onPressed: () => _association(appointment),
                            child: const Text('Gestionar objetivo'),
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

class _AppointmentForm extends StatefulWidget {
  const _AppointmentForm({required this.api});
  final Cycle2Api api;

  @override
  State<_AppointmentForm> createState() => _AppointmentFormState();
}

class _AppointmentFormState extends State<_AppointmentForm> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();
  String? _zone;
  String? _error;
  bool _loadingZone = true;
  bool _saving = false;
  bool _uncertain = false;
  Objective? _selectedObjective;

  @override
  void initState() {
    super.initState();
    _loadZone();
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  Future<void> _loadZone({bool changed = false}) async {
    setState(() {
      _loadingZone = true;
      _zone = null;
      _error = changed
          ? 'La zona configurada ha cambiado. Revisa la hora y confirma de nuevo.'
          : null;
    });
    try {
      final config = await widget.api.configuration();
      if (mounted) setState(() => _zone = config.appointmentTimeZone);
    } on Cycle2ApiException {
      if (mounted) {
        setState(
          () => _error = 'No se pudo obtener la zona horaria. Vuelve a cargarla antes de guardar.',
        );
      }
    } finally {
      if (mounted) setState(() => _loadingZone = false);
    }
  }

  String? _validateDate(String? value) {
    final text = value?.trim() ?? '';
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(text)) {
      return 'Usa AAAA-MM-DD.';
    }
    final parts = text.split('-').map(int.parse).toList();
    if (parts[0] < 1) return 'Introduce una fecha válida.';
    final date = DateTime.utc(parts[0], parts[1], parts[2]);
    if (date.year != parts[0] ||
        date.month != parts[1] ||
        date.day != parts[2]) {
      return 'Introduce una fecha válida.';
    }
    return null;
  }

  String? _validateTime(String? value) {
    final text = value?.trim() ?? '';
    if (!RegExp(r'^\d{2}:\d{2}$').hasMatch(text)) return 'Usa HH:MM.';
    final parts = text.split(':').map(int.parse).toList();
    if (parts[0] > 23 || parts[1] > 59) return 'Introduce una hora válida.';
    return null;
  }

  DateTime _suggestedNow() {
    try {
      tzdata.initializeTimeZones();
      return tz.TZDateTime.now(tz.getLocation(_zone!));
    } catch (_) {
      return DateTime.now();
    }
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final now = _suggestedNow();
    final initial = _validateDate(_date.text) == null
        ? DateTime.parse(_date.text.trim())
        : DateTime(now.year, now.month, now.day);
    final selected = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1),
      lastDate: DateTime(9999, 12, 31),
      helpText: 'Seleccionar fecha',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (!mounted || selected == null) return;
    String two(int value) => value.toString().padLeft(2, '0');
    _date.text =
        '${selected.year.toString().padLeft(4, '0')}-${two(selected.month)}-${two(selected.day)}';
  }

  Future<void> _pickTime() async {
    FocusScope.of(context).unfocus();
    final now = _suggestedNow();
    final parts = _validateTime(_time.text) == null
        ? _time.text.trim().split(':').map(int.parse).toList()
        : [now.hour, now.minute];
    final selected = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: parts[0], minute: parts[1]),
      orientation: Orientation.portrait,
      helpText: 'Seleccionar hora',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (!mounted || selected == null) return;
    _time.text =
        '${selected.hour.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _save() async {
    if (_saving ||
        _uncertain ||
        _zone == null ||
        !_form.currentState!.validate()) {
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.api.createAppointment(
        title: _title.text.trim(),
        description: _description.text.isEmpty ? null : _description.text,
        localStart: '${_date.text.trim()}T${_time.text.trim()}',
        expectedTimeZone: _zone!,
        objectiveId: _selectedObjective?.id,
      );
      if (mounted) Navigator.of(context).pop(_Result.saved);
    } on Cycle2ApiException catch (error) {
      if (!mounted) return;
      if (error.code == 'TIME_ZONE_CHANGED') {
        await _loadZone(changed: true);
      } else {
        setState(() {
          _uncertain = error.outcomeUnknown;
          _error = error.outcomeUnknown
              ? 'No se pudo confirmar la creación. La cita puede haberse guardado. Vuelve a la lista y comprueba antes de intentarlo de nuevo.'
              : error.message;
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _selectObjective() async {
    final result = await Navigator.of(context).push<ObjectiveSelection>(
      MaterialPageRoute(
        builder: (_) => ObjectiveSelectionPage(
          api: widget.api,
          selected: _selectedObjective,
        ),
      ),
    );
    if (mounted && result != null) {
      setState(() => _selectedObjective = result.objective);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope<_Result>(
    canPop: !_saving && !_uncertain,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _uncertain && !_saving) {
        Navigator.of(context).pop(_Result.uncertain);
      }
    },
    child: Scaffold(
      appBar: AppBar(title: const Text('Crear cita')),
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
                    controller: _title,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(labelText: 'Título'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Introduce un título.'
                        : null,
                  ),
                  TextFormField(
                    controller: _description,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(
                      labelText: 'Descripción (opcional)',
                    ),
                  ),
                  TextFormField(
                    controller: _date,
                    enabled: !_saving && !_uncertain,
                    decoration: InputDecoration(
                      labelText: 'Fecha (AAAA-MM-DD)',
                      hintText: '2027-04-15',
                      suffixIcon: IconButton(
                        tooltip: 'Seleccionar fecha',
                        onPressed: _saving || _uncertain ? null : _pickDate,
                        icon: const Icon(Icons.calendar_today),
                      ),
                    ),
                    validator: _validateDate,
                  ),
                  TextFormField(
                    controller: _time,
                    enabled: !_saving && !_uncertain,
                    decoration: InputDecoration(
                      labelText: 'Hora (HH:MM)',
                      hintText: '10:00',
                      suffixIcon: IconButton(
                        tooltip: 'Seleccionar hora',
                        onPressed: _saving || _uncertain ? null : _pickTime,
                        icon: const Icon(Icons.access_time),
                      ),
                    ),
                    validator: _validateTime,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _loadingZone
                        ? 'Cargando zona horaria…'
                        : _zone == null
                        ? 'Zona horaria no disponible.'
                        : 'Zona horaria: $_zone',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _selectedObjective == null
                        ? 'Objetivo: ninguno'
                        : 'Objetivo: ${_selectedObjective!.name}',
                  ),
                  if (_selectedObjective != null)
                    SelectableText('ID: ${_selectedObjective!.id}'),
                  TextButton(
                    onPressed: _saving || _uncertain ? null : _selectObjective,
                    child: const Text('Elegir objetivo para la cita'),
                  ),
                  if (_zone == null && !_loadingZone)
                    TextButton(
                      onPressed: _saving ? null : _loadZone,
                      child: const Text('Volver a cargar zona'),
                    ),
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
                    onPressed: _saving || _uncertain || _zone == null
                        ? null
                        : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar cita'),
                  ),
                  if (_uncertain)
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pop(_Result.uncertain),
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
