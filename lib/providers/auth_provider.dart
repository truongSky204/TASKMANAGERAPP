import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  bool loading = false;

  Future login(String email, String password) async {
    loading = true;
    notifyListeners();

    await _repo.login(email, password);

    loading = false;
    notifyListeners();
  }

  Future register(String email, String password) async {
    loading = true;
    notifyListeners();

    await _repo.register(email, password);

    loading = false;
    notifyListeners();
  }

  Future googleLogin() async {
    loading = true;
    notifyListeners();

    await _repo.googleLogin();

    loading = false;
    notifyListeners();
  }
}
