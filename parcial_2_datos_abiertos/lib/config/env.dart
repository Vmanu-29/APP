import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get baseURL =>
      dotenv.env['API_BASE_URL'] ?? 'https://api-colombia.com/api/v1';
}
