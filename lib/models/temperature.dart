class TemperatureReading {
  final String id;
  final DateTime dateTime;
  final double value; // in Celsius, e.g., 36.7
  final String status; // 'Normal', 'Fiebre', etc.

  TemperatureReading({
    required this.id,
    required this.dateTime,
    required this.value,
    required this.status,
  });
}
