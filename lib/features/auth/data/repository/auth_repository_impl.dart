import 'package:clot/features/auth/data/source/auth_data_source.dart';
import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _authDataSource;
  AuthRepositoryImpl(this._authDataSource);

  @override
  Future<User?> register(String name, String email, String password) =>
      _authDataSource.register(name, email, password);

  @override
  Future<User?> login(String email, String password) =>
      _authDataSource.login(email, password);

  @override
  Future<User?> signInWithGoogle() =>
      _authDataSource.signInWithGoogle();

  @override
  Future<User?> signInWithFacebook() =>
      _authDataSource.signInWithFacebook();

  @override
  Future<void> logout() => _authDataSource.logout();

  @override
  Stream<User?> get authStateChanges => _authDataSource.authStateChanges;
}
