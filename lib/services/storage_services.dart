import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static final _secure = FlutterSecureStorage();

  // Shared Preferences (no sensible)
  static Future<void> saveUserData(
      {required String name, required String email}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('email', email);
  }

  static Future<Map<String, String?>> readUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('name'),
      'email': prefs.getString('email'),
    };
  }

  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('name');
    await prefs.remove('email');
  }

  // Secure Storage (sensible)
  static Future<void> saveToken(String token) async {
    await _secure.write(key: 'access_token', value: token);
  }

  static Future<String?> readToken() async {
    return await _secure.read(key: 'access_token');
  }

  static Future<void> deleteToken() async {
    await _secure.delete(key: 'access_token');
  }
}
