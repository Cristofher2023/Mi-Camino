import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/app_state.dart';
import '../models/medication.dart';
import '../models/temperature.dart';
import '../models/hemogram.dart';
import '../widgets/custom_chart.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  int? _activeSubScreenIndex;

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, child) {
        if (_activeSubScreenIndex == null) {
          return _buildGridMenu(appState);
        } else {
          return _buildSubScreen(appState, _activeSubScreenIndex!);
        }
      },
    );
  }

  // --- 1. MAIN GRID MENU ---
  Widget _buildGridMenu(AppState appState) {
    // Dynamically retrieve status metrics to show on grid cards
    final String tempStatus = appState.temperatures.isNotEmpty 
        ? "${appState.temperatures.last.value}°C - ${appState.temperatures.last.status}" 
        : "Sin registros";

    final String lastHemogramDate = appState.hemograms.isNotEmpty
        ? "${appState.hemograms.last.date.day}/${appState.hemograms.last.date.month}"
        : "Sin registros";

    final int activeMedCount = appState.medications.length;

    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Medicamentos',
        'icon': Icons.medication_rounded,
        'color': AppTheme.primary,
        'status': '$activeMedCount activos',
        'index': 0,
      },
      {
        'title': 'Síntomas',
        'icon': Icons.sick_rounded,
        'color': Colors.orange.shade600,
        'status': 'Registrar hoy',
        'index': 1,
      },
      {
        'title': 'Temperatura',
        'icon': Icons.thermostat_rounded,
        'color': Colors.red.shade600,
        'status': tempStatus,
        'index': 2,
      },
      {
        'title': 'Estado de Ánimo',
        'icon': Icons.mood_rounded,
        'color': Colors.purple.shade600,
        'status': 'Racha: ${appState.moodStreakCount} días',
        'index': 3,
      },
      {
        'title': 'Hemogramas',
        'icon': Icons.bloodtype_rounded,
        'color': AppTheme.accent,
        'status': 'Último: $lastHemogramDate',
        'index': 4,
      },
      {
        'title': 'Evolución',
        'icon': Icons.trending_up_rounded,
        'color': AppTheme.secondary,
        'status': 'Ver gráficos',
        'index': 5,
      },
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.0,
      ),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];
        final Color itemColor = item['color'] as Color;
        return GestureDetector(
          onTap: () {
            setState(() {
              _activeSubScreenIndex = item['index'];
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: AppTheme.cardShadow,
              border: Border.all(
                color: AppTheme.border.withValues(alpha: 0.6),
              ),
            ),
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        itemColor,
                        itemColor.withValues(alpha: 0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: itemColor.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const Spacer(),
                Text(
                  item['title'] as String,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item['status'] as String,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: itemColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- 2. SUB-PAGES ROUTER ---
  Widget _buildSubScreen(AppState appState, int index) {
    final List<String> titles = [
      'Medicamentos',
      'Síntomas',
      'Temperatura',
      'Estado de Ánimo',
      'Hemogramas',
      'Evolución de Resultados',
    ];

    Widget body;
    switch (index) {
      case 0:
        body = _buildMedicinesView(appState);
        break;
      case 1:
        body = _buildSymptomsView(appState);
        break;
      case 2:
        body = _buildTemperatureView(appState);
        break;
      case 3:
        body = _buildMoodView(appState);
        break;
      case 4:
        body = _buildHemogramsView(appState);
        break;
      case 5:
        body = _buildEvolutionView(appState);
        break;
      default:
        body = const Center(child: Text('Módulo no encontrado'));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sub-page header
        Container(
          padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            border: Border(bottom: BorderSide(color: AppTheme.border.withValues(alpha: 0.6))),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _activeSubScreenIndex = null;
                  });
                },
                child: Container(
                  width: 38,
                  height: 38,
                  margin: const EdgeInsets.only(left: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.arrow_back_rounded,
                      color: AppTheme.primary, size: 20),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                titles[index],
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: body,
          ),
        ),
      ],
    );
  }

  // --- 4.1 MEDICAMENTOS VIEW ---
  Widget _buildMedicinesView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Warning reminder banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade200),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, color: Colors.amber.shade700, size: 22),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'No olvides tomar tus medicamentos según las indicaciones de tu médico.',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // List Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Medicamentos de hoy',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              '${appState.medications.where((m) => m.completedToday).length}/${appState.medications.length} completados',
              style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Medications list
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: appState.medications.length,
          itemBuilder: (context, index) {
            final Medication med = appState.medications[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: CheckboxListTile(
                value: med.completedToday,
                onChanged: (val) {
                  appState.toggleMedicationCompletion(med.id);
                },
                title: Text(
                  med.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    decoration: med.completedToday ? TextDecoration.lineThrough : null,
                    color: med.completedToday ? AppTheme.textSecondary : AppTheme.textPrimary,
                  ),
                ),
                subtitle: Text('${med.frequency} • Próxima: ${med.timeOfDay}'),
                activeColor: AppTheme.primary,
                secondary: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: med.completedToday ? AppTheme.border : AppTheme.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.medication_rounded,
                    color: med.completedToday ? AppTheme.textSecondary : AppTheme.primary,
                    size: 22,
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),

        // Add Medicine button
        ElevatedButton.icon(
          onPressed: () => _showAddMedicineDialog(context, appState),
          icon: const Icon(Icons.add_rounded, size: 20),
          label: const Text('Agregar medicamento'),
        ),
      ],
    );
  }

  void _showAddMedicineDialog(BuildContext context, AppState appState) {
    final nameController = TextEditingController();
    final freqController = TextEditingController();
    final timeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Agregar Medicamento', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del medicamento',
                  hintText: 'Ej. Ondansetrón 8 mg',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: freqController,
                decoration: const InputDecoration(
                  labelText: 'Frecuencia',
                  hintText: 'Ej. Cada 8 horas',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Hora de toma',
                  hintText: 'Ej. 8:00 AM',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar', style: TextStyle(color: AppTheme.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && freqController.text.isNotEmpty && timeController.text.isNotEmpty) {
                  appState.addMedication(nameController.text, freqController.text, timeController.text);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Medicamento agregado con éxito.'),
                      backgroundColor: AppTheme.success,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(minimumSize: const Size(80, 40)),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // --- 4.2 SÍNTOMAS VIEW ---
  final List<String> _symptomList = ['Náuseas', 'Cansancio', 'Dolor', 'Fiebre', 'Escalofríos', 'Falta de aire'];
  final List<String> _selectedSymptoms = [];
  final TextEditingController _otherSymptomsController = TextEditingController();

  Widget _buildSymptomsView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Date indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Fecha: Hoy, 14 de mayo',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppTheme.primary),
            ),
            Icon(Icons.calendar_month_outlined, color: AppTheme.primary),
          ],
        ),
        const SizedBox(height: 20),

        // Question
        const Text(
          '¿Cómo te sientes hoy?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Selecciona los síntomas que hayas presentado en las últimas 24 horas.',
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 20),

        // Multiple choice grid
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _symptomList.map((symptom) {
            final isSelected = _selectedSymptoms.contains(symptom);
            return FilterChip(
              label: Text(symptom),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedSymptoms.add(symptom);
                  } else {
                    _selectedSymptoms.remove(symptom);
                  }
                });
              },
              selectedColor: AppTheme.primaryLight,
              checkmarkColor: AppTheme.primary,
              backgroundColor: Colors.white,
              side: BorderSide(
                color: isSelected ? AppTheme.primary : AppTheme.border,
                width: isSelected ? 1.5 : 1,
              ),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),

        // Text field for other symptoms
        const Text(
          'Otros síntomas',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _otherSymptomsController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Describe cualquier otro malestar o detalle sobre tus síntomas...',
          ),
        ),
        const SizedBox(height: 32),

        // Submit button
        ElevatedButton(
          onPressed: () {
            appState.logSymptoms(_selectedSymptoms, _otherSymptomsController.text);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Síntomas registrados con éxito.'),
                backgroundColor: AppTheme.success,
              ),
            );
            // Reset fields
            setState(() {
              _selectedSymptoms.clear();
              _otherSymptomsController.clear();
              _activeSubScreenIndex = null; // Go back to grid
            });
          },
          child: const Text('Guardar registro'),
        ),
      ],
    );
  }

  // --- 4.3 TEMPERATURA VIEW ---
  Widget _buildTemperatureView(AppState appState) {
    final latestReading = appState.temperatures.isNotEmpty 
        ? appState.temperatures.last 
        : TemperatureReading(id: '0', dateTime: DateTime.now(), value: 36.7, status: 'Normal');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Thermometer Widget display
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                // Visual Indicator
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (latestReading.value >= 37.5) 
                        ? Colors.red.shade50 
                        : AppTheme.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.thermostat_rounded,
                    color: (latestReading.value >= 37.5) 
                        ? Colors.red.shade700 
                        : AppTheme.primary,
                    size: 40,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Temperatura Actual',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${latestReading.value}°C',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: (latestReading.value >= 37.5) ? Colors.red : Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            latestReading.status,
                            style: TextStyle(
                              color: (latestReading.value >= 37.5) ? Colors.red.shade700 : Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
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
        ),
        const SizedBox(height: 24),

        // Action button to Register Temperature
        ElevatedButton(
          onPressed: () => _showAddTemperatureDialog(context, appState),
          child: const Text('Registrar temperatura'),
        ),
        const SizedBox(height: 28),

        // History list title
        const Text(
          'Historial reciente',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),

        // History items
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: appState.temperatures.length,
          itemBuilder: (context, index) {
            // Reverse list to show newest first
            final reading = appState.temperatures[appState.temperatures.length - 1 - index];
            final String dateStr = "${reading.dateTime.day}/${reading.dateTime.month} - ${reading.dateTime.hour}:${reading.dateTime.minute.toString().padLeft(2, '0')}";
            final isFever = reading.value >= 37.5;

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppTheme.border),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.thermostat_outlined,
                  color: isFever ? Colors.red.shade600 : AppTheme.primary,
                ),
                title: Text(
                  '${reading.value}°C',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                subtitle: Text(dateStr),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isFever ? Colors.red.shade50 : Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    reading.status,
                    style: TextStyle(
                      color: isFever ? Colors.red.shade700 : Colors.green.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  void _showAddTemperatureDialog(BuildContext context, AppState appState) {
    final tempController = TextEditingController(text: "36.7");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Registrar Temperatura', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Ingresa tu temperatura corporal actual.',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: tempController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.primary),
                decoration: const InputDecoration(
                  suffixText: '°C',
                  suffixStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar', style: TextStyle(color: AppTheme.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () {
                final double? val = double.tryParse(tempController.text);
                if (val != null && val > 30 && val < 45) {
                  appState.addTemperature(val);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Temperatura registrada.'),
                      backgroundColor: AppTheme.success,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Ingresa un valor de temperatura válido.'),
                      backgroundColor: AppTheme.danger,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(minimumSize: const Size(80, 40)),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // --- 4.4 ESTADO DE ÁNIMO VIEW ---
  String _selectedMood = 'Bien';
  final TextEditingController _moodNoteController = TextEditingController();

  Widget _buildMoodView(AppState appState) {
    final Map<String, String> moodEmojis = {
      'Muy Mal': '😢',
      'Mal': '😔',
      'Regular': '😐',
      'Bien': '🙂',
      'Muy Bien': '😄',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Streak counter banner
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple.shade500, Colors.indigo.shade500],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppTheme.softShadow,
          ),
          child: Row(
            children: [
              const Icon(Icons.bolt_rounded, color: Colors.yellow, size: 28),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Racha de Registro',
                    style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${appState.moodStreakCount} días registrando',
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Question
        const Text(
          '¿Cómo te sientes hoy?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),

        // Emojis selector row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: moodEmojis.entries.map((entry) {
            final isSelected = _selectedMood == entry.key;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedMood = entry.key;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.purple.shade50 : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? Colors.purple.shade400 : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      entry.value,
                      style: TextStyle(
                        fontSize: isSelected ? 38 : 30,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      entry.key,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.purple.shade700 : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 28),

        // Optional diary text field
        const Text(
          'Escribe algo sobre tu día (opcional)',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _moodNoteController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: '¿Hay algo en particular que influyó en tu ánimo hoy? ¿Algún logro o pensamiento?',
          ),
        ),
        const SizedBox(height: 32),

        // Save button
        ElevatedButton(
          onPressed: () {
            appState.logMood(_selectedMood, _moodNoteController.text);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Registro de ánimo guardado.'),
                backgroundColor: AppTheme.success,
              ),
            );
            setState(() {
              _moodNoteController.clear();
              _activeSubScreenIndex = null; // Go back to grid
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple.shade600,
          ),
          child: const Text('Guardar'),
        ),
      ],
    );
  }

  // --- 4.5 HEMOGRAMAS VIEW ---
  Widget _buildHemogramsView(AppState appState) {
    final HemogramRecord? latestRecord = appState.hemograms.isNotEmpty
        ? appState.hemograms.last
        : null;

    final String lastDateStr = latestRecord != null
        ? "${latestRecord.date.day} de mayo, 2024"
        : "Sin registros";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Last Hemogram Date
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Último Hemograma',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              lastDateStr,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // 4 Value Cards Grid
        if (latestRecord != null)
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
            ),
            children: [
              _buildValueCard(
                'Leucocitos',
                '${latestRecord.leucocitos.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                '/µL',
                Colors.teal.shade700,
                Colors.teal.shade50,
              ),
              _buildValueCard(
                'Neutrófilos',
                latestRecord.neutrofilos.toStringAsFixed(1),
                'x10³ /µL',
                Colors.red.shade700,
                Colors.red.shade50,
              ),
              _buildValueCard(
                'Hemoglobina',
                latestRecord.hemoglobina.toStringAsFixed(1),
                'g/dL',
                Colors.blue.shade700,
                Colors.blue.shade50,
              ),
              _buildValueCard(
                'Plaquetas',
                '${latestRecord.plaquetas.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                '/µL',
                Colors.purple.shade700,
                Colors.purple.shade50,
              ),
            ],
          ),
        const SizedBox(height: 24),

        // Add Hemogram button
        ElevatedButton(
          onPressed: () => _showAddHemogramDialog(context, appState),
          child: const Text('Agregar hemograma'),
        ),
        const SizedBox(height: 28),

        // List of previous hemograms
        const Text(
          'Historial de exámenes',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: appState.hemograms.length,
          itemBuilder: (context, index) {
            // Reverse list order
            final record = appState.hemograms[appState.hemograms.length - 1 - index];
            final String dateStr = "${record.date.day} de mayo, 2024";

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateStr,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildMiniMetric('WBC', '${(record.leucocitos/1000).toStringAsFixed(1)}k'),
                        _buildMiniMetric('NEU', '${record.neutrofilos}k'),
                        _buildMiniMetric('HB', '${record.hemoglobina}'),
                        _buildMiniMetric('PLT', '${(record.plaquetas/1000).toInt()}k'),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildValueCard(String name, String value, String unit, Color textColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: textColor.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(color: textColor.withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.bold),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(color: textColor, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                unit,
                style: TextStyle(color: textColor.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniMetric(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 10, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  void _showAddHemogramDialog(BuildContext context, AppState appState) {
    final leucController = TextEditingController(text: "2150");
    final neutController = TextEditingController(text: "0.8");
    final hemoController = TextEditingController(text: "9.4");
    final plaqController = TextEditingController(text: "58000");
    final dayController = TextEditingController(text: "14"); // default day is 14

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Agregar Hemograma', style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: leucController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Leucocitos (/µL)',
                    hintText: 'Ej. 2150',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: neutController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Neutrófilos (x10³ /µL)',
                    hintText: 'Ej. 0.8',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hemoController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Hemoglobina (g/dL)',
                    hintText: 'Ej. 9.4',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: plaqController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Plaquetas (/µL)',
                    hintText: 'Ej. 58000',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: dayController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Día del mes (Mayo 2024)',
                    hintText: 'Ej. 14',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar', style: TextStyle(color: AppTheme.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () {
                final double? wbc = double.tryParse(leucController.text);
                final double? neu = double.tryParse(neutController.text);
                final double? hb = double.tryParse(hemoController.text);
                final double? plt = double.tryParse(plaqController.text);
                final int? day = int.tryParse(dayController.text);

                if (wbc != null && neu != null && hb != null && plt != null && day != null && day > 0 && day <= 31) {
                  appState.addHemogram(wbc, neu, hb, plt, DateTime(2024, 5, day));
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Hemograma agregado con éxito.'),
                      backgroundColor: AppTheme.success,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Por favor, ingresa valores válidos.'),
                      backgroundColor: AppTheme.danger,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(minimumSize: const Size(80, 40)),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // --- 4.6 EVOLUCIÓN VIEW ---
  Widget _buildEvolutionView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Custom canvas line chart
        EvolutionChart(records: appState.hemograms),
        const SizedBox(height: 24),

        // Context / Informational Banner
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppTheme.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.info_outline_rounded, color: AppTheme.secondary),
                    SizedBox(width: 8),
                    Text(
                      'Información Clínica',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Este gráfico muestra la evolución de tus componentes sanguíneos clave durante el tratamiento. Si observas que tus Neutrófilos caen por debajo del nivel de advertencia (1.5 x10³/µL), o si presentas fiebre alta de manera concurrente, comunícate inmediatamente con tu centro de salud.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
