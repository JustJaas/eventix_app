import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppEnv {
  AppEnv._();

  /// URL del proyecto de Supabase
  static String get supabaseUrl => dotenv.maybeGet('SUPABASE_URL') ?? '';

  /// Clave pública (publishable) de Supabase.
  static String get supabaseAnonKey =>
      dotenv.maybeGet('SUPABASE_ANON_KEY') ?? '';

  /// Indica si el `.env` trae las dos claves.
  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
