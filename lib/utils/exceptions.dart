/// Excepciones personalizadas
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

/// Error de autenticación
class AuthException extends AppException {
  const AuthException(String message) : super(message);
}

/// Error de red
class NetworkException extends AppException {
  const NetworkException(String message) : super(message);
}

/// Error de servidor
class ServerException extends AppException {
  const ServerException(String message) : super(message);
}

/// Error genérico
class AppError extends AppException {
  const AppError(String message) : super(message);
}
