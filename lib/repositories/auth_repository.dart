import 'package:firebase_auth/firebase_auth.dart';

import 'package:soundapplication/services/firebase_service.dart';

class AuthRepository {
  final FirebaseService _service = FirebaseService();
  Future<UserCredential> register(String email, String password) async {
    return await _service.register(email, password);
  }

  Future<UserCredential> login(String email, String password) async {
    return await _service.login(email, password);
  }
  Future<void> forgotPassword(String email) async {
    return await _service.forgotPassword(email);
  }
   Future<void> logout() async {
    return await _service.logout();
  }

  User? getCurrentUser() {
    return _service.getCurrentUser();
  }

}
