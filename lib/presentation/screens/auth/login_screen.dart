import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/helpers/auth_validators.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  String? _emailError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(
      () => ref.read(AuthNotifier.provider.notifier).clearMessages(),
    );
  }

  void _submit(String email, String password) {
    final String? emailError = AuthValidators.email(email);
    final String? passwordError = AuthValidators.password(password);
    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
    });
    if (emailError != null || passwordError != null) {
      return;
    }
    ref.read(AuthNotifier.provider.notifier).signIn(email, password);
  }

  @override
  Widget build(BuildContext context) {
    final AuthViewState auth = ref.watch(AuthNotifier.provider);
    return AppLoginPage(
      title: 'Bienvenido a Eventix',
      description: 'Inicia sesión para descubrir y reservar eventos.',
      appBarTitle: 'Eventix',
      submitLabel: 'Iniciar sesión',
      secondaryLabel: 'Crear cuenta',
      onSecondaryAction: () => context.go(AppRoutes.register),
      isLoading: auth.isLoading,
      errorMessage: auth.errorMessage,
      emailError: _emailError,
      passwordError: _passwordError,
      onSubmit: _submit,
    );
  }
}
