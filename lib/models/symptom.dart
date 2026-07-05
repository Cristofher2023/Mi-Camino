class SymptomLog {
  final String id;
  final DateTime date;
  final List<String> symptoms; // e.g., ['Náuseas', 'Cansancio']
  final String otherSymptoms;

  SymptomLog({
    required this.id,
    required this.date,
    required this.symptoms,
    this.otherSymptoms = '',
  });
}
