/// Extensiones útiles para Dart
extension StringExtension on String {
  /// Capitaliza la primera letra
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Elimina espacios en blanco
  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }

  /// Verifica si es un email válido
  bool isValidEmail() {
    const emailRegex =
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    return RegExp(emailRegex).hasMatch(this);
  }
}

extension DateTimeExtension on DateTime {
  /// Formatea la fecha como "25 de Junio de 2024"
  String toFormattedString() {
    final meses = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre'
    ];
    return '$day de ${meses[month - 1]} de $year';
  }

  /// Formatea la hora como "14:30"
  String toFormattedTime() {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  /// Retorna si fue hoy
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Retorna si fue ayer
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Retorna diferencia en días
  int daysSince() {
    final now = DateTime.now();
    return now.difference(this).inDays;
  }
}

extension ListExtension<T> on List<T> {
  /// Retorna el primer elemento o null
  T? get firstOrNull {
    return isEmpty ? null : first;
  }

  /// Retorna el último elemento o null
  T? get lastOrNull {
    return isEmpty ? null : last;
  }
}
