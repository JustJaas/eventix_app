import 'package:eventix/domain/entities/app_user.dart';

abstract class AuthDatasource {
  AppUser? get currentUser;

  Stream<AppUser?> get authChanges;

  Future<AppUser> signIn({required String email, required String password});

  Future<AppUser?> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> signOut();
}
