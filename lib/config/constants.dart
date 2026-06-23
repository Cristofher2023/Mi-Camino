/// Constantes globales de la aplicación
class AppConstants {
  // API
  static const String firebaseProjectId = 'mi-camino-prod';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String medicationsCollection = 'medications';
  static const String symptomsCollection = 'symptoms';
  static const String temperaturesCollection = 'temperatures';
  static const String examsCollection = 'exams';
  static const String diaryCollection = 'diaryEntries';
  static const String calendarCollection = 'calendarEvents';
  static const String hospitalizationsCollection = 'hospitalizations';
  
  // Storage paths
  static const String profilePhotosPath = 'users/{userId}/profile';
  static const String examPhotosPath = 'users/{userId}/exams';
  static const String symptomPhotosPath = 'users/{userId}/symptoms';
  
  // Validación
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  
  // Tiempos
  static const Duration sessionTimeout = Duration(hours: 24);
  static const Duration cacheExpiration = Duration(hours: 1);
  
  // Temperaturas (en Celsius)
  static const double normalTempMin = 36.0;
  static const double normalTempMax = 37.5;
  static const double feverThreshold = 38.5;
  static const double criticalTemp = 39.5;
  
  // Hemoglobina
  static const double normalHemoglobinMin = 13.5;
  static const double normalHemoglobinMax = 17.5;
  static const double lowHemoglobin = 10.0;
  static const double criticalHemoglobin = 7.0;
}
