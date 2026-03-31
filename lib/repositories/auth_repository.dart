import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _service = AuthService();

  register(String email, String password) {
    return _service.register(email, password);
  }

  login(String email, String password) {
    return _service.login(email, password);
  }

  googleLogin() {
    return _service.signInWithGoogle();
  }

  logout() {
    return _service.logout();
  }
}
