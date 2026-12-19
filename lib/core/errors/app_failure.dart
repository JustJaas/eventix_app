class AppFailure implements Exception {
  const AppFailure(this.message);

  final String message;

  static const String genericMessage =
      'Ocurrió un error inesperado. Inténtalo de nuevo.';

  static String messageOf(Object? error) {
    if (error is AppFailure) {
      return error.message;
    }
    return genericMessage;
  }

  @override
  String toString() => message;
}
