import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../providers/app_state.dart';
import '../models/event.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _selectedDate;
  final int _currentMonth = 5; // Mayo
  final int _currentYear = 2024;
  final int _currentDay = 14; // Mayo 14, 2024 is the current day

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime(_currentYear, _currentMonth, _currentDay);
  }

  // Get color for a category
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Control médico':
        return AppTheme.primary;
      case 'Exámenes':
        return AppTheme.secondary;
      case 'Otros':
        return AppTheme.warning;
      default:
        return AppTheme.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, child) {
        // Find events on selected date
        final eventsForSelectedDate = appState.events.where((event) =>
            event.date.year == _selectedDate.year &&
            event.date.month == _selectedDate.month &&
            event.date.day == _selectedDate.day).toList();

        // Calendar Grid Calculations
        // May 1st, 2024 was a Wednesday (3rd day of the week, index 2 if Monday is 0)
        // Days of week: L (0), M (1), M (2), J (3), V (4), S (5), D (6)
        const int weekdayOffset = 2; // Wednesday
        const int totalDays = 31;
        const int totalSlots = weekdayOffset + totalDays;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Calendar Card Header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Month Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Mayo 2024',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline_rounded, color: AppTheme.primary, size: 28),
                            onPressed: () => _showAddEventDialog(context, appState),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Weekday Headers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          _WeekdayHeader(label: 'L'),
                          _WeekdayHeader(label: 'M'),
                          _WeekdayHeader(label: 'M'),
                          _WeekdayHeader(label: 'J'),
                          _WeekdayHeader(label: 'V'),
                          _WeekdayHeader(label: 'S'),
                          _WeekdayHeader(label: 'D'),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Days Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: totalSlots,
                        itemBuilder: (context, index) {
                          if (index < weekdayOffset) {
                            return const SizedBox(); // Empty padding slots
                          }

                          final int dayNum = index - weekdayOffset + 1;
                          final date = DateTime(_currentYear, _currentMonth, dayNum);
                          final isToday = dayNum == _currentDay;
                          final isSelected = dayNum == _selectedDate.day;

                          // Find events for this specific day
                          final dayEvents = appState.events.where((event) =>
                              event.date.year == _currentYear &&
                              event.date.month == _currentMonth &&
                              event.date.day == dayNum).toList();

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDate = date;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.primary
                                    : isToday
                                        ? AppTheme.primaryLight
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: isToday && !isSelected
                                    ? Border.all(color: AppTheme.primary, width: 1.5)
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    dayNum.toString(),
                                    style: TextStyle(
                                      fontWeight: isSelected || isToday
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: isSelected
                                          ? Colors.white
                                          : isToday
                                              ? AppTheme.primary
                                              : AppTheme.textPrimary,
                                      fontSize: 14,
                                    ),
                                  ),
                                  if (dayEvents.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: dayEvents.take(3).map((event) {
                                        return Container(
                                          width: 5,
                                          height: 5,
                                          margin: const EdgeInsets.symmetric(horizontal: 1),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.white
                                                : _getCategoryColor(event.category),
                                            shape: BoxShape.circle,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Legend
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _LegendItem(label: 'Control médico', color: AppTheme.primary),
                      _LegendItem(label: 'Exámenes', color: AppTheme.secondary),
                      _LegendItem(label: 'Otros', color: AppTheme.warning),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Event List Title
              Padding(
                padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
                child: Text(
                  'Eventos del ${_selectedDate.day} de mayo',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),

              // Day's Events List
              if (eventsForSelectedDate.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: const Center(
                    child: Text(
                      'No hay eventos programados para este día.',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: eventsForSelectedDate.length,
                  itemBuilder: (context, index) {
                    final CalendarEvent event = eventsForSelectedDate[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: _getCategoryColor(event.category).withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 4,
                          height: 36,
                          decoration: BoxDecoration(
                            color: _getCategoryColor(event.category),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        title: Text(
                          event.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        subtitle: Text(
                          event.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              event.time,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _getCategoryColor(event.category),
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              event.category,
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void _showAddEventDialog(BuildContext context, AppState appState) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final timeController = TextEditingController(text: "9:00 AM");
    String selectedCategory = 'Control médico';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Text('Agregar Evento', style: TextStyle(fontWeight: FontWeight.bold)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Título del evento',
                        hintText: 'Ej. Control de Laboratorio',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: descController,
                      decoration: const InputDecoration(
                        labelText: 'Descripción',
                        hintText: 'Ej. Ayuno de 8 horas',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: timeController,
                      decoration: const InputDecoration(
                        labelText: 'Hora',
                        hintText: 'Ej. 8:00 AM',
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Categoría',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedCategory,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Control médico', child: Text('Control médico')),
                        DropdownMenuItem(value: 'Exámenes', child: Text('Exámenes')),
                        DropdownMenuItem(value: 'Otros', child: Text('Otros')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            selectedCategory = val;
                          });
                        }
                      },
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
                    if (titleController.text.isNotEmpty) {
                      appState.addEvent(
                        titleController.text,
                        descController.text,
                        selectedCategory,
                        _selectedDate,
                        timeController.text,
                      );
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Evento agregado con éxito.'),
                          backgroundColor: AppTheme.success,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(80, 40),
                  ),
                  child: const Text('Agregar'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  final String label;

  const _WeekdayHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final Color color;

  const _LegendItem({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
