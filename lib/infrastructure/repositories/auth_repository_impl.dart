import 'package:eventix/domain/datasources/auth_datasource.dart';
import 'package:eventix/domain/entities/app_user.dart';
import 'package:eventix/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._datasource);

  final AuthDatasource _datasource;

  @override
  AppUser? get currentUser => _datasource.currentUser;

  @override
  Stream<AppUser?> get authChanges => _datasource.authChanges;

  @override
  Future<AppUser> signIn({required String email, required String password}) {
    return _datasource.signIn(email: email, password: password);
  }

  @override
  Future<AppUser?> signUp({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _datasource.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signOut() => _datasource.signOut();
}
