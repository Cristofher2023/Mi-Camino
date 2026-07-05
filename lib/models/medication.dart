class Medication {
  final String id;
  final String name;
  final String frequency;
  final String timeOfDay;
  bool completedToday;

  Medication({
    required this.id,
    required this.name,
    required this.frequency,
    required this.timeOfDay,
    this.completedToday = false,
  });

  Medication copyWith({
    String? id,
    String? name,
    String? frequency,
    String? timeOfDay,
    bool? completedToday,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      frequency: frequency ?? this.frequency,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      completedToday: completedToday ?? this.completedToday,
    );
  }
}
