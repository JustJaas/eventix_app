class AuthValidators {
  AuthValidators._();

  static const int minPasswordLength = 6;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? email(String value) {
    final String text = value.trim();
    if (text.isEmpty) {
      return 'Ingresa tu correo.';
    }
    if (!_emailPattern.hasMatch(text)) {
      return 'Ingresa un correo válido.';
    }
    return null;
  }

  static String? password(String value) {
    return value.isEmpty ? 'Ingresa tu contraseña.' : null;
  }

  static String? newPassword(String value) {
    if (value.isEmpty) {
      return 'Crea una contraseña.';
    }
    if (value.length < minPasswordLength) {
      return 'Usa al menos $minPasswordLength caracteres.';
    }
    return null;
  }

  static String? name(String value) {
    return value.trim().length < 2 ? 'Ingresa tu nombre.' : null;
  }
}
