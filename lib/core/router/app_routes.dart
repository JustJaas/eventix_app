class AppRoutes {
  AppRoutes._();

  /// Inicio de sesión.
  static const String login = '/login';

  /// Registro.
  static const String register = '/register';

  /// Lista de eventos (pestaña 1).
  static const String events = '/events';

  /// Lista de reservas (pestaña 2).
  static const String reservations = '/reservations';

  /// Perfil (pestaña 3).
  static const String profile = '/profile';

  /// Ruta del detalle del evento [id].
  static String eventPath(String id) => '$events/$id';

  /// Ruta del detalle de la reserva [id].
  static String reservationPath(String id) => '$reservations/$id';
}
