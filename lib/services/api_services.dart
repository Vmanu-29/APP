import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  ApiService({required this.baseUrl});

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('\$baseUrl/login');
    final res =
        await http.post(url, body: {'email': email, 'password': password});
    if (res.statusCode == 200) {
      return json.decode(res.body) as Map<String, dynamic>;
    } else {
      throw Exception('Login failed: \${res.statusCode} - \${res.body}');
    }
  }
}
