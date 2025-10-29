import 'package:flutter/material.dart';
import 'package:taller_jwt/services/api_services.dart';
import 'package:taller_jwt/services/storage_services.dart';

enum AuthStatus { idle, loading, success, error }

class AuthProvider with ChangeNotifier {
  final ApiService api =
      ApiService(baseUrl: 'https://parking.visiontic.com.co/api');
  AuthStatus status = AuthStatus.idle;
  String? errorMessage;
  bool get isAuthenticated => _token != null;
  String? _token;

  String? get token => _token;

  Future<void> tryAutoLogin() async {
    status = AuthStatus.loading;
    notifyListeners();
    _token = await StorageService.readToken();
    status = AuthStatus.idle;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    status = AuthStatus.loading;
    errorMessage = null;
    notifyListeners();
    try {
      final res = await api.login(email, password);
      // Adjust depending on API response structure
      final token =
          res['access_token'] ?? res['token'] ?? res['data']?['access_token'];
      final name = res['name'] ?? res['user']?['name'] ?? res['data']?['name'];
      final emailResp = res['email'] ?? res['user']?['email'] ?? email;
      if (token == null) {
        throw Exception('Token no encontrado en la respuesta');
      }
      _token = token.toString();
      await StorageService.saveToken(_token!);
      await StorageService.saveUserData(
          name: name?.toString() ?? '', email: emailResp?.toString() ?? email);
      status = AuthStatus.success;
    } catch (e) {
      status = AuthStatus.error;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    await StorageService.deleteToken();
    await StorageService.clearUserData();
    status = AuthStatus.idle;
    notifyListeners();
  }
}
