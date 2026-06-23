/// Validadores reutilizables
class Validators {
  /// Valida email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'El correo es requerido';
    }
    
    const emailRegex =
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    
    if (!RegExp(emailRegex).hasMatch(value)) {
      return 'Correo no válido';
    }
    
    return null;
  }

  /// Valida contraseña
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }
    
    if (value.length < 8) {
      return 'Mínimo 8 caracteres';
    }
    
    if (value.length > 128) {
      return 'Máximo 128 caracteres';
    }
    
    // Verificar que tiene al menos un número y una mayúscula
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Debe contener al menos un número';
    }
    
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Debe contener al menos una mayúscula';
    }
    
    return null;
  }

  /// Valida que no esté vacío
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName es requerido';
    }
    return null;
  }

  /// Valida teléfono
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'El teléfono es requerido';
    }
    
    // Acepta formato: +34 666 123 456 o 666123456
    const phoneRegex = r'^(\+\d{1,3})?[\s.-]?\d{6,}$';
    
    if (!RegExp(phoneRegex).hasMatch(value.replaceAll(' ', ''))) {
      return 'Teléfono no válido';
    }
    
    return null;
  }

  /// Valida fecha de nacimiento (debe ser mayor de edad)
  static String? validateAge(DateTime? value, {int minAge = 18}) {
    if (value == null) {
      return 'La fecha de nacimiento es requerida';
    }
    
    final today = DateTime.now();
    final age = today.year - value.year;
    
    if (age < minAge) {
      return 'Debes tener al menos $minAge años';
    }
    
    return null;
  }
}
