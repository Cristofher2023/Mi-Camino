class MoodRecord {
  final String id;
  final DateTime dateTime;
  final String mood; // 'Muy Mal', 'Mal', 'Regular', 'Bien', 'Muy Bien'
  final String note;

  MoodRecord({
    required this.id,
    required this.dateTime,
    required this.mood,
    this.note = '',
  });
}
