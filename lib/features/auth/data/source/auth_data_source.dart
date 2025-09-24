import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';

class AuthDataSource {
  final FirebaseAuth _auth;
  AuthDataSource(this._auth);

  Future<User?> register(String name, String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(name);
      await credential.user?.reload();
      return _auth.currentUser;
    } catch (e) {
      log("Register Error: $e");
      return null;
    }
  }

  Future<User?> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } catch (e) {
      log("Login Error: $e");
      return null;
    }
  }

  Future<void> logout() async => _auth.signOut();

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
