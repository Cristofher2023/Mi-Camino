import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

/// Inicializador de Firebase
class FirebaseService {
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e) {
      throw Exception('Error al inicializar Firebase: $e');
    }
  }
}
