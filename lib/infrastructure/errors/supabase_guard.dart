import 'package:eventix/core/errors/app_failure.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show AuthException, PostgrestException;
import 'dart:developer' as developer;

class SupabaseGuard {
  SupabaseGuard._();

  static const Map<String, String> _databaseMessages = <String, String>{
    'not_enough_seats': 'No hay suficientes cupos disponibles.',
    'already_reserved': 'Ya tienes una reserva activa para este evento.',
    'event_started': 'Este evento ya comenzó.',
    'invalid_quantity': 'La cantidad de entradas no es válida (de 1 a 6).',
    'invalid_status': 'La reserva ya no admite esta acción.',
    'reservation_not_found': 'No se encontró la reserva.',
    'event_not_found': 'No se encontró el evento.',
    'not_authenticated': 'Inicia sesión para continuar.',
  };

  static Future<T> run<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AppFailure {
      rethrow;
    } on AuthException catch (error) {
      developer.log('$error', name: 'SupabaseGuard');
      throw AppFailure(_authMessage(error.message));
    } on PostgrestException catch (error) {
      developer.log('$error', name: 'SupabaseGuard');
      throw AppFailure(_databaseMessage(error.message));
    } on Exception catch (error) {
      developer.log('$error', name: 'SupabaseGuard');
      throw const AppFailure(
        'No se pudo conectar. Revisa tu conexión e inténtalo de nuevo.',
      );
    }
  }

  static String _authMessage(String raw) {
    final String text = raw.toLowerCase();
    if (text.contains('invalid login credentials')) {
      return 'Correo o contraseña incorrectos.';
    }
    if (text.contains('already registered')) {
      return 'Ese correo ya está registrado.';
    }
    if (text.contains('email not confirmed')) {
      return 'Confirma tu correo antes de iniciar sesión.';
    }
    if (text.contains('password')) {
      return 'La contraseña no cumple los requisitos (mínimo 6 caracteres).';
    }
    if (text.contains('rate limit')) {
      return 'Demasiados intentos. Espera un momento e inténtalo de nuevo.';
    }
    return 'No se pudo completar la autenticación.';
  }

  static String _databaseMessage(String raw) {
    for (final MapEntry<String, String> entry in _databaseMessages.entries) {
      if (raw.contains(entry.key)) {
        return entry.value;
      }
    }
    return 'No se pudieron procesar los datos. Inténtalo de nuevo.';
  }
}
