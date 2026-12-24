import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../models/appointment.dart';
import '../../models/objective.dart';
import '../../services/cycle2_api.dart';
import '../objectives/association_page.dart';
import '../objectives/objective_selection_page.dart';

/// Enum representing the result of creating an appointment.
enum _Result { saved, uncertain }

/// Displays the start time of an appointment in the local time zone,
/// formatted as "YYYY-MM-DD HH:MM (TimeZone)".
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

/// The AppointmentsPage widget displays a list of pending appointments
/// and allows the user to create new appointments or manage their objectives.
class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key, required this.api});
  final Cycle2Api api;

  // Creates the state for the AppointmentsPage widget.
  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

/// The state class for the AppointmentsPage widget, managing the list of 
/// appointments, loading state, and error handling.
class _AppointmentsPageState extends State<AppointmentsPage> {

  // -----------------------------------------
  // STATE VARIABLES
  // -----------------------------------------
  List<Appointment> _appointments = [];
  bool _loading = true;
  bool _uncertain = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // -----------------------------------------
  // METHODS
  // -----------------------------------------
  
  /// Loads the list of pending appointments from the 
  /// API and updates the state accordingly.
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

  /// Navigates to the appointment creation form and handles the result.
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

  /// Navigates to the association page for managing the o
  /// bjective of an appointment.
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

  /// -----------------------------------------
  /// WIDGET BUILDING
  /// -----------------------------------------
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
              // ElevatedButton for creating a new appointment.
              // It is disabled if the loading state is true.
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
                // TextButton for retrying the loading of appointments if
                // there was an error.
                TextButton(
                  onPressed: _loading ? null : _load,
                  child: const Text('Volver a cargar'),
                ),
              ],
              if (_loading)
                // Displays a CircularProgressIndicator while 
                // appointments are loading.
                const Center(child: CircularProgressIndicator())
              else if (_error == null && _appointments.isEmpty)
                // Displays a message when there are no pending appointments.
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No hay citas pendientes.'),
                )
              else if (_error == null)
                // Displays the list of pending appointments in cards.
                ..._appointments.map(
                  // Each appointment is displayed in a Card widget with its details.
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
                          // TextButton for managing the objective of 
                          // the appointment.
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

/// The _AppointmentForm widget provides a form for creating a new appointment.
class _AppointmentForm extends StatefulWidget {
  const _AppointmentForm({required this.api});
  final Cycle2Api api;

  // Creates the state for the _AppointmentForm widget.
  @override
  State<_AppointmentForm> createState() => _AppointmentFormState();
}

/// The state class for the _AppointmentForm widget, managing the form fields,
/// loading state, and error handling.
class _AppointmentFormState extends State<_AppointmentForm> {

  // -----------------------------------------
  // STATE VARIABLES
  // -----------------------------------------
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

  // -----------------------------------------
  // LIFECYCLE METHODS
  // -----------------------------------------  
  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  // -----------------------------------------
  // METHODS
  // -----------------------------------------

  /// Loads the time zone configuration from the API and updates the state.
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

  // Validates the date input in "YYYY-MM-DD" format and 
  // checks for valid calendar dates.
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

  // Validates the time input in "HH:MM" format and checks 
  // for valid hour and minute values.
  String? _validateTime(String? value) {
    final text = value?.trim() ?? '';
    if (!RegExp(r'^\d{2}:\d{2}$').hasMatch(text)) return 'Usa HH:MM.';
    final parts = text.split(':').map(int.parse).toList();
    if (parts[0] > 23 || parts[1] > 59) return 'Introduce una hora válida.';
    return null;
  }

  /// Suggests the current date and time in the configured time zone,
  /// falling back to the system's local time if the time zone is unavailable.
  DateTime _suggestedNow() {
    try {
      tzdata.initializeTimeZones();
      return tz.TZDateTime.now(tz.getLocation(_zone!));
    } catch (_) {
      return DateTime.now();
    }
  }

  /// Allows the user to pick a date from a date picker.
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

  /// Allows the user to pick a time from a time picker.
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

  /// Saves the appointment to the API.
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

  /// Allows the user to select an objective from a list.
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

  /// -----------------------------------------
  /// WIDGET BUILDING
  /// -----------------------------------------
  @override
  Widget build(BuildContext context) => PopScope<_Result>(
    // Prevents popping the page if a save operation is in 
    // progress or if the outcome is uncertain.
    canPop: !_saving && !_uncertain,
    // Handles the pop action and returns the appropriate result based 
    // on the state.
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _uncertain && !_saving) {
        // If the user tries to pop the page while the outcome is uncertain,
        // return the uncertain result to indicate that the creation 
        // may have succeeded.
        Navigator.of(context).pop(_Result.uncertain);
      }
    },
    // Builds the main scaffold for the appointment creation form.
    child: Scaffold(
      // AppBar with the title "Crear cita".
      appBar: AppBar(title: const Text('Crear cita')),
      // The body of the scaffold contains a form for creating an appointment.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            // The form contains fields for title, description, 
            // date, time, and objective selection.
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  //
                  TextFormField(
                    controller: _title,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(labelText: 'Título'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Introduce un título.'
                        : null,
                  ),
                  // TextFormField for the optional description of the appointment.
                  // It is disabled if a save operation is in progress or 
                  // if the outcome is uncertain.
                  TextFormField(
                    controller: _description,
                    enabled: !_saving && !_uncertain,
                    decoration: const InputDecoration(
                      labelText: 'Descripción (opcional)',
                    ),
                  ),
                  // TextFormField for the date of the appointment in
                  // "YYYY-MM-DD" format. It is disabled if a save operation 
                  // is in progress or if the outcome is uncertain.
                  // It includes a suffix icon button to open a date picker.
                  TextFormField(
                    controller: _date,
                    enabled: !_saving && !_uncertain,
                    decoration: InputDecoration(
                      labelText: 'Fecha (AAAA-MM-DD)',
                      hintText: '2027-04-15',
                      suffixIcon: IconButton(
                        tooltip: 'Seleccionar fecha',
                        // pickDate is called when the button is pressed, 
                        // allowing the user to select a date.
                        onPressed: _saving || _uncertain ? null : _pickDate,
                        icon: const Icon(Icons.calendar_today),
                      ),
                    ),
                    validator: _validateDate,
                  ),
                  // TextFormField for the time of the appointment in "HH:MM" format.
                  // It is disabled if a save operation is in progress or if 
                  // the outcome is uncertain. It includes a suffix icon button 
                  // to open a time picker.
                  TextFormField(
                    controller: _time,
                    enabled: !_saving && !_uncertain,
                    decoration: InputDecoration(
                      labelText: 'Hora (HH:MM)',
                      hintText: '10:00',
                      suffixIcon: IconButton(
                        tooltip: 'Seleccionar hora',
                        // pickTime is called when the button is pressed, 
                        // allowing the user to select a time.
                        onPressed: _saving || _uncertain ? null : _pickTime,
                        icon: const Icon(Icons.access_time),
                      ),
                    ),
                    validator: _validateTime,
                  ),
                  const SizedBox(height: 12),
                  // Displays the current time zone or a loading message.
                  Text(
                    _loadingZone
                        ? 'Cargando zona horaria…'
                        : _zone == null
                        ? 'Zona horaria no disponible.'
                        : 'Zona horaria: $_zone',
                  ),
                  // Displays the selected objective or indicates 
                  // that none is selected.
                  const SizedBox(height: 12),
                  Text(
                    _selectedObjective == null
                        ? 'Objetivo: ninguno'
                        : 'Objetivo: ${_selectedObjective!.name}',
                  ),
                  if (_selectedObjective != null)
                    SelectableText('ID: ${_selectedObjective!.id}'),
                  // TextButton for selecting an objective for the appointment.
                  // It is disabled if a save operation is in progress or
                  // if the outcome is uncertain.
                  TextButton(
                    onPressed: _saving || _uncertain ? null : _selectObjective,
                    child: const Text('Elegir objetivo para la cita'),
                  ),
                  if (_zone == null && !_loadingZone)
                    //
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
                  // ElevatedButton for saving the appointment.
                  // It is disabled if a save operation is in progress,
                  // if the outcome is uncertain, or if the time zone is unavailable.
                  ElevatedButton(
                    onPressed: _saving || _uncertain || _zone == null
                        ? null
                        : _save,
                    child: Text(_saving ? 'Guardando…' : 'Guardar cita'),
                  ),
                  
                  if (_uncertain)
                    // Button for returning to the list of appointments when 
                    // the outcome is uncertain.  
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
