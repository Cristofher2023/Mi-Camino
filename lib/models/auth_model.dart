/// Estado de autenticación
enum AuthState {
  unauthenticated,
  authenticated,
  loading,
  error,
}

/// Modelo de respuesta de autenticación
class AuthResponse {
  final AuthState state;
  final String? userId;
  final String? email;
  final String? errorMessage;

  AuthResponse({
    required this.state,
    this.userId,
    this.email,
    this.errorMessage,
  });

  factory AuthResponse.unauthenticated() => AuthResponse(
    state: AuthState.unauthenticated,
  );

  factory AuthResponse.authenticated({
    required String userId,
    required String email,
  }) =>
      AuthResponse(
        state: AuthState.authenticated,
        userId: userId,
        email: email,
      );

  factory AuthResponse.loading() => AuthResponse(
    state: AuthState.loading,
  );

  factory AuthResponse.error(String message) => AuthResponse(
    state: AuthState.error,
    errorMessage: message,
  );

  bool get isAuthenticated => state == AuthState.authenticated;
  bool get isLoading => state == AuthState.loading;
  bool get hasError => state == AuthState.error;
}
