import 'package:clot/features/auth/data/source/auth_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final AuthDataSource _authDataSource;
  AuthRepository(this._authDataSource);

  Future<User?> register(String name, String email, String password) =>
      _authDataSource.register(name, email, password);

  Future<User?> login(String email, String password) =>
      _authDataSource.login(email, password);

  Future<void> logout() => _authDataSource.logout();

  Stream<User?> get authStateChanges => _authDataSource.authStateChanges;
}
