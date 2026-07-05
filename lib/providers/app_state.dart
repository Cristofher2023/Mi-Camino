import 'package:flutter/material.dart';
import '../models/medication.dart';
import '../models/symptom.dart';
import '../models/temperature.dart';
import '../models/mood.dart';
import '../models/hemogram.dart';
import '../models/event.dart';

class AppState extends ChangeNotifier {
  // Navigation State
  int _currentTab = 0;
  int get currentTab => _currentTab;
  set currentTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  // Auth State (Mocked)
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;
  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }
  void logout() {
    _isLoggedIn = false;
    _currentTab = 0;
    notifyListeners();
  }

  // Patient Info
  String patientName = "Martín";
  int currentDayOfCycle = 14;
  int currentCycle = 3;
  int totalCycles = 12;
  int completedCycles = 8;

  // Data Lists
  final List<Medication> _medications = [
    Medication(id: '1', name: 'Ondansetrón 8 mg', frequency: 'Cada 8 horas', timeOfDay: '8:00 AM', completedToday: false),
    Medication(id: '2', name: 'Orlanda 5 mg', frequency: 'Cada 24 horas', timeOfDay: '9:00 PM', completedToday: false),
    Medication(id: '3', name: 'Dexametasona 4 mg', frequency: 'Cada 12 horas', timeOfDay: '8:00 AM', completedToday: true),
  ];

  final List<SymptomLog> _symptomsLogs = [];

  final List<TemperatureReading> _temperatures = [
    TemperatureReading(id: '1', dateTime: DateTime(2024, 5, 12, 8, 0), value: 36.5, status: 'Normal'),
    TemperatureReading(id: '2', dateTime: DateTime(2024, 5, 13, 8, 0), value: 36.8, status: 'Normal'),
    TemperatureReading(id: '3', dateTime: DateTime(2024, 5, 14, 8, 0), value: 36.7, status: 'Normal'),
  ];

  final List<MoodRecord> _moodRecords = [
    MoodRecord(id: '1', dateTime: DateTime(2024, 5, 12), mood: 'Regular', note: 'Un poco cansado hoy.'),
    MoodRecord(id: '2', dateTime: DateTime(2024, 5, 13), mood: 'Bien', note: 'Mejor energía por la tarde.'),
    MoodRecord(id: '3', dateTime: DateTime(2024, 5, 14), mood: 'Bien', note: 'Paseé un rato.'),
  ];

  final List<HemogramRecord> _hemograms = [
    HemogramRecord(
      id: '1',
      date: DateTime(2024, 5, 8),
      leucocitos: 3200,
      neutrofilos: 1.5,
      hemoglobina: 10.2,
      plaquetas: 85000,
    ),
    HemogramRecord(
      id: '2',
      date: DateTime(2024, 5, 10),
      leucocitos: 2600,
      neutrofilos: 1.1,
      hemoglobina: 9.8,
      plaquetas: 69000,
    ),
    HemogramRecord(
      id: '3',
      date: DateTime(2024, 5, 12),
      leucocitos: 2150,
      neutrofilos: 0.8,
      hemoglobina: 9.4,
      plaquetas: 58000,
    ),
  ];

  final List<CalendarEvent> _events = [
    CalendarEvent(
      id: '1',
      date: DateTime(2024, 5, 10),
      title: 'Hemograma Completo',
      description: 'Control de rutina antes del ciclo.',
      category: 'Exámenes',
      time: '7:30 AM',
    ),
    CalendarEvent(
      id: '2',
      date: DateTime(2024, 5, 14),
      title: 'Control Oncología',
      description: 'Cita mensual con Dr. Pérez.',
      category: 'Control médico',
      time: '11:00 AM',
    ),
    CalendarEvent(
      id: '3',
      date: DateTime(2024, 5, 15),
      title: 'Quimioterapia - Ciclo 3',
      description: 'Infusión en Hospital de Día.',
      category: 'Control médico',
      time: '8:00 AM',
    ),
    CalendarEvent(
      id: '4',
      date: DateTime(2024, 5, 20),
      title: 'Inyección G-CSF',
      description: 'Estimulante de colonias.',
      category: 'Otros',
      time: '9:00 AM',
    ),
  ];

  // Getters
  List<Medication> get medications => _medications;
  List<SymptomLog> get symptomsLogs => _symptomsLogs;
  List<TemperatureReading> get temperatures => _temperatures;
  List<MoodRecord> get moodRecords => _moodRecords;
  List<HemogramRecord> get hemograms => _hemograms;
  List<CalendarEvent> get events => _events;

  // Derived Getters
  int get moodStreakCount => _moodRecords.length + 4; // Mock streak count + logs
  String get latestMood => _moodRecords.isNotEmpty ? _moodRecords.last.mood : 'Bien';

  // Actions
  void toggleMedicationCompletion(String id) {
    final index = _medications.indexWhere((m) => m.id == id);
    if (index != -1) {
      _medications[index].completedToday = !_medications[index].completedToday;
      notifyListeners();
    }
  }

  void addMedication(String name, String frequency, String timeOfDay) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _medications.add(Medication(
      id: id,
      name: name,
      frequency: frequency,
      timeOfDay: timeOfDay,
      completedToday: false,
    ));
    notifyListeners();
  }

  void logSymptoms(List<String> symptoms, String other) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _symptomsLogs.add(SymptomLog(
      id: id,
      date: DateTime.now(),
      symptoms: symptoms,
      otherSymptoms: other,
    ));
    notifyListeners();
  }

  void addTemperature(double value) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    String status = 'Normal';
    if (value >= 38.0) {
      status = 'Fiebre Alta';
    } else if (value >= 37.5) {
      status = 'Fiebrícula';
    } else if (value < 35.5) {
      status = 'Hipotermia';
    }
    _temperatures.add(TemperatureReading(
      id: id,
      dateTime: DateTime.now(),
      value: value,
      status: status,
    ));
    notifyListeners();
  }

  void logMood(String mood, String note) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _moodRecords.add(MoodRecord(
      id: id,
      dateTime: DateTime.now(),
      mood: mood,
      note: note,
    ));
    notifyListeners();
  }

  void addHemogram(double leucocitos, double neutrofilos, double hemoglobina, double plaquetas, [DateTime? customDate]) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _hemograms.add(HemogramRecord(
      id: id,
      date: customDate ?? DateTime.now(),
      leucocitos: leucocitos,
      neutrofilos: neutrofilos,
      hemoglobina: hemoglobina,
      plaquetas: plaquetas,
    ));
    // Sort hemograms by date to make sure the evolution chart renders in order
    _hemograms.sort((a, b) => a.date.compareTo(b.date));
    notifyListeners();
  }

  void addEvent(String title, String description, String category, DateTime date, String time) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _events.add(CalendarEvent(
      id: id,
      date: date,
      title: title,
      description: description,
      category: category,
      time: time,
    ));
    notifyListeners();
  }
}

// InheritedWidget to provide the state to widgets
class AppStateProvider extends InheritedWidget {
  final AppState state;

  const AppStateProvider({
    super.key,
    required this.state,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<AppStateProvider>();
    assert(provider != null, 'No AppStateProvider found in context');
    return provider!.state;
  }

  @override
  bool updateShouldNotify(AppStateProvider oldWidget) => state != oldWidget.state;
}
