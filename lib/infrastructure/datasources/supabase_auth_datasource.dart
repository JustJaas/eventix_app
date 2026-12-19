import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/infrastructure/errors/supabase_guard.dart';
import 'package:eventix/domain/entities/app_user.dart';
import 'package:eventix/domain/datasources/auth_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show AuthResponse, AuthState, SupabaseClient, User;

class SupabaseAuthDatasource implements AuthDatasource {
  SupabaseAuthDatasource(this._client);

  final SupabaseClient _client;

  @override
  AppUser? get currentUser => _toUser(_client.auth.currentUser);

  @override
  Stream<AppUser?> get authChanges {
    return _client.auth.onAuthStateChange.map(
      (AuthState data) => _toUser(data.session?.user),
    );
  }

  @override
  Future<AppUser> signIn({required String email, required String password}) {
    return SupabaseGuard.run<AppUser>(() async {
      final AuthResponse response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final AppUser? user = _toUser(response.user);
      if (user == null) {
        throw const AppFailure('No se pudo iniciar sesión.');
      }
      return user;
    });
  }

  @override
  Future<AppUser?> signUp({
    required String fullName,
    required String email,
    required String password,
  }) {
    return SupabaseGuard.run<AppUser?>(() async {
      final AuthResponse response = await _client.auth.signUp(
        email: email,
        password: password,
        data: <String, dynamic>{'full_name': fullName},
      );
      if (response.session == null) {
        return null;
      }
      return _toUser(response.user);
    });
  }

  @override
  Future<void> signOut() {
    return SupabaseGuard.run<void>(() => _client.auth.signOut());
  }

  static AppUser? _toUser(User? user) {
    if (user == null) {
      return null;
    }
    final Object? name = user.userMetadata?['full_name'];
    return AppUser(
      id: user.id,
      email: user.email ?? '',
      fullName: name is String ? name : '',
    );
  }
}
