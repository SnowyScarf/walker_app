import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Minimal in-memory user model to avoid firebase dependency.
class SimpleUser {
  final String uid;
  SimpleUser(this.uid);
}

class AuthProvider extends ChangeNotifier {
  SimpleUser? _user;
  bool _loading = false;
  String? _displayName;

  AuthProvider({bool autoListen = true}) {
    // autoListen parameter kept for compatibility with existing tests;
    // nothing to do for in-memory implementation.
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = prefs.getString('uid');
    final name = prefs.getString('displayName');
    if (uid != null) {
      _user = SimpleUser(uid);
      _displayName = name;
      notifyListeners();
    }
  }

  // Getters
  SimpleUser? get user => _user;
  bool get loading => _loading;
  String? get displayName => _displayName;

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> signInAnonymously() async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 200));
    _user = SimpleUser(DateTime.now().millisecondsSinceEpoch.toString());
    // persist
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('uid', _user!.uid);
    if (_displayName != null) {
      await prefs.setString('displayName', _displayName!);
    }
    _setLoading(false);
    notifyListeners();
  }

  /// Sign in using a local display name (no backend). Generates a uid and
  /// persists both uid and display name.
  Future<void> signInWithDisplayName(String name) async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 150));
    _user = SimpleUser(DateTime.now().millisecondsSinceEpoch.toString());
    _displayName = name;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('uid', _user!.uid);
    await prefs.setString('displayName', name);
    _setLoading(false);
    notifyListeners();
  }

  Future<void> signOut() async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 100));
    _user = null;
    // clear persisted uid
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('uid');
    // keep displayName persisted
    _setLoading(false);
    notifyListeners();
  }

  Future<void> setDisplayName(String name) async {
    _displayName = name;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('displayName', name);
    notifyListeners();
  }
}