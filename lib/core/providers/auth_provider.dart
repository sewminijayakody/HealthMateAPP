// lib/core/providers/auth_provider.dart
import 'package:flutter/material.dart';

class User {
  final String name;
  final String email;
  final String phone;

  User({required this.name, required this.email, required this.phone});
}

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool get isLoggedIn => _user != null;
  User? get user => _user;

  void login(String email, String name) {
    _user = User(name: name, email: email, phone: '');
    notifyListeners();
  }

  void signup(String email, String name, String phone) {
    _user = User(name: name, email: email, phone: phone);
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}