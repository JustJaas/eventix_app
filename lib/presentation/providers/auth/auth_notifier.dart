import 'dart:async';

import 'package:eventix/core/errors/app_failure.dart';
import 'package:eventix/presentation/providers/app_providers.dart';
import 'package:eventix/domain/entities/app_user.dart';
import 'package:eventix/domain/repositories/auth_repository.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthNotifier extends Notifier<AuthViewState> {
  static final NotifierProvider<AuthNotifier, AuthViewState> provider =
      NotifierProvider<AuthNotifier, AuthViewState>(AuthNotifier.new);

  AuthRepository get _repository => ref.read(AppProviders.authRepository);

  @override
  AuthViewState build() {
    final AuthRepository repository = ref.watch(AppProviders.authRepository);
    final StreamSubscription<AppUser?> subscription = repository.authChanges
        .listen((AppUser? user) {
          state = AuthViewState(user: user);
        });
    ref.onDispose(subscription.cancel);
    return AuthViewState(user: repository.currentUser);
  }

  Future<void> signIn(String email, String password) async {
    state = AuthViewState(user: state.user, isLoading: true);
    try {
      await _repository.signIn(email: email, password: password);
      state = AuthViewState(user: _repository.currentUser);
    } on AppFailure catch (error) {
      state = AuthViewState(user: state.user, errorMessage: error.message);
    }
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = AuthViewState(user: state.user, isLoading: true);
    try {
      final AppUser? user = await _repository.signUp(
        fullName: fullName,
        email: email,
        password: password,
      );
      state = user == null
          ? const AuthViewState(
              infoMessage:
                  'Cuenta creada. Revisa tu correo para confirmarla e inicia sesión.',
            )
          : AuthViewState(user: user);
    } on AppFailure catch (error) {
      state = AuthViewState(user: state.user, errorMessage: error.message);
    }
  }

  Future<void> signOut() async {
    try {
      await _repository.signOut();
      state = const AuthViewState();
    } on AppFailure catch (error) {
      state = AuthViewState(user: state.user, errorMessage: error.message);
    }
  }

  void clearMessages() {
    if (state.errorMessage != null || state.infoMessage != null) {
      state = AuthViewState(user: state.user);
    }
  }
}
