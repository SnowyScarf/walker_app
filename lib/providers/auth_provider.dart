import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? _user;
  bool _loading = false;
  StreamSubscription<User?>? _authStateSubscription;

  AuthProvider() {
    // Listen to authentication state changes immediately
    _authStateSubscription =
        _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  // Getters
  User? get user => _user;
  bool get loading => _loading;

  // Handles the stream event from Firebase
  void _onAuthStateChanged(User? user) {
    _user = user;
    notifyListeners();
  }

  // Helper to manage loading state
  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> signInAnonymously() async {
    _setLoading(true);
    try {
      await _auth.signInAnonymously();
      print("✅ Anonymous sign-in success: ${_user?.uid}");
    } catch (e) {
      print("❌ Anonymous sign-in failed: $e");
    }
    _setLoading(false);
  }

  Future<void> signOut() async {
    _setLoading(true);
    await _auth.signOut();
    print("✅ Sign-out success");
    _setLoading(false);
  }

  // Clean up the stream listener when the provider is disposed
  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }
}