import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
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

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(name);
        await user.reload();

        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'id': user.uid,
          'name': name,
          'email': email,
          'photoUrl': '',
        });
      }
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
    } on FirebaseAuthException catch (e) {
      log("Login Error: ${e.message}");
      rethrow; 
    }
  }

  Future<void> logout() async => _auth.signOut();

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
