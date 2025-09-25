import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<User?> register(String name, String email, String password);
  Future<User?> login(String email, String password);
  Future<void> logout();
  Stream<User?> get authStateChanges;
}
