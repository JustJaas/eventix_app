import 'package:eventix/domain/entities/app_user.dart';

class AuthViewState {
  const AuthViewState({
    this.user,
    this.isLoading = false,
    this.errorMessage,
    this.infoMessage,
  });

  final AppUser? user;

  final bool isLoading;

  final String? errorMessage;

  final String? infoMessage;

  bool get isAuthenticated => user != null;
}
