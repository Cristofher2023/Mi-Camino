/// Métodos auxiliares para formatear datos
class Formatters {
  /// Formatea temperatura (2 decimales)
  static String formatTemperature(double temp) {
    return '${temp.toStringAsFixed(1)}°C';
  }

  /// Formatea hemoglobina
  static String formatHemoglobin(double hb) {
    return '${hb.toStringAsFixed(1)} g/dL';
  }

  /// Formatea porcentaje
  static String formatPercentage(double value) {
    return '${(value * 100).toStringAsFixed(1)}%';
  }

  /// Formatea moneda
  static String formatCurrency(double value, {String symbol = '€'}) {
    return '$symbol${value.toStringAsFixed(2)}';
  }

  /// Formatea hora de 24h a 12h
  static String format12HourTime(String time24h) {
    // Esperado: "14:30"
    final parts = time24h.split(':');
    int hour = int.parse(parts[0]);
    final minute = parts[1];

    final period = hour >= 12 ? 'PM' : 'AM';
    if (hour > 12) hour -= 12;
    if (hour == 0) hour = 12;

    return '$hour:$minute $period';
  }

  /// Formatea tamaño de archivo
  static String formatFileSize(int bytes) {
    const suffixes = ['B', 'KB', 'MB', 'GB'];
    double size = bytes.toDouble();

    int suffixIndex = 0;
    while (size > 1024 && suffixIndex < suffixes.length - 1) {
      size /= 1024;
      suffixIndex++;
    }

    return '${size.toStringAsFixed(2)} ${suffixes[suffixIndex]}';
  }
}
