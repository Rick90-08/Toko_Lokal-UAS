import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  // Variabel untuk menyimpan data user yang sedang login
  User? _user;
  User? get user => _user;

  AuthViewModel() {
    // Memantau perubahan status login (Apakah user masuk atau keluar)
    _auth.authStateChanges().listen((User? newUser) {
      _user = newUser;
      notifyListeners(); // Memberitahu UI untuk update
    });
  }

  // Fungsi Sign In (Login)
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // Jika sukses, kembalikan null (tidak ada error)
    } on FirebaseAuthException catch (e) {
      return e.message; // Jika gagal, kembalikan pesan error dari Firebase
    }
  }

  // Fungsi Sign Up (Daftar)
  Future<String?> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Fungsi Sign Out (Keluar)
  Future<void> signOut() async {
    await _auth.signOut();
  }
}