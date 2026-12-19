import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/helpers/auth_validators.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(
      () => ref.read(AuthNotifier.provider.notifier).clearMessages(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String password = _passwordController.text;
    final String? nameError = AuthValidators.name(name);
    final String? emailError = AuthValidators.email(email);
    final String? passwordError = AuthValidators.newPassword(password);
    setState(() {
      _nameError = nameError;
      _emailError = emailError;
      _passwordError = passwordError;
    });
    if (nameError != null || emailError != null || passwordError != null) {
      return;
    }
    await ref
        .read(AuthNotifier.provider.notifier)
        .signUp(fullName: name, email: email, password: password);
  }

  Widget? _buildBanner(AuthViewState auth) {
    final String? error = auth.errorMessage;
    if (error != null) {
      return AppBanner(message: error, type: AppStatusType.error);
    }
    final String? info = auth.infoMessage;
    if (info != null) {
      return AppBanner(message: info, type: AppStatusType.success);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final AuthViewState auth = ref.watch(AuthNotifier.provider);
    return AppFormTemplate(
      appBarTitle: 'Eventix',
      title: 'Crea tu cuenta',
      description: 'Regístrate para reservar entradas y ver tus reservas.',
      banner: _buildBanner(auth),
      fields: <Widget>[
        AppTextField(
          controller: _nameController,
          label: 'Nombre completo',
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.next,
          errorText: _nameError,
          enabled: !auth.isLoading,
        ),
        AppTextField(
          controller: _emailController,
          label: 'Correo electrónico',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: _emailError,
          enabled: !auth.isLoading,
        ),
        AppTextField(
          controller: _passwordController,
          label: 'Contraseña',
          helperText: 'Mínimo ${AuthValidators.minPasswordLength} caracteres.',
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.done,
          errorText: _passwordError,
          enabled: !auth.isLoading,
          onSubmitted: (String _) => _submit(),
        ),
      ],
      primaryAction: AppButton(
        label: 'Crear cuenta',
        isExpanded: true,
        isLoading: auth.isLoading,
        onPressed: auth.isLoading ? null : _submit,
      ),
      secondaryAction: AppButton(
        label: 'Ya tengo cuenta',
        variant: AppButtonVariant.text,
        isExpanded: true,
        onPressed: () => context.go(AppRoutes.login),
      ),
    );
  }
}
