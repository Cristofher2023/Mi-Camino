class CalendarEvent {
  final String id;
  final DateTime date;
  final String title;
  final String description;
  final String category; // 'Control médico', 'Exámenes', 'Otros'
  final String time;

  CalendarEvent({
    required this.id,
    required this.date,
    required this.title,
    required this.description,
    required this.category,
    required this.time,
  });
}
