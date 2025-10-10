import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env.dart';

class ApiService {
  final String baseUrl = Env.baseURL;
  final http.Client cliente;
  ApiService({http.Client? cliente}) : cliente = cliente ?? http.Client();

  Future<List<dynamic>> _getList(String path) async {
    final uri = Uri.parse('$baseUrl/$path');
    try {
      final res = await cliente.get(
        uri,
        headers: {'Accept': 'application/json'},
      );
      if (res.statusCode == 200) {
        final decoded = json.decode(res.body);
        // manejo flexible: si viene lista directa o está dentro de 'data' o 'items'
        if (decoded is List) return decoded;
        if (decoded is Map && decoded['data'] is List) return decoded['data'];
        if (decoded is Map && decoded['items'] is List) return decoded['items'];
        // si lo anterior no aplica, intentar convertir map.values a lista
        return [decoded];
      } else {
        throw Exception('Status code: ${res.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<dynamic>> getDepartments() => _getList('Departamento');
  Future<List<dynamic>> getRegions() => _getList('Region');
  Future<List<dynamic>> getAirports() => _getList('Ciudad');
  Future<List<dynamic>> getHolidaysByYear(int year) =>
      _getList('Holiday/year/$year');

  // detalle por id (cuando exista)
  Future<Map<String, dynamic>> getDetail(String path, String id) async {
    final uri = Uri.parse('$baseUrl/$path/$id');
    final res = await cliente.get(uri, headers: {'Accept': 'application/json'});
    if (res.statusCode == 200) {
      final decoded = json.decode(res.body);
      if (decoded is Map && decoded['data'] is Map)
        return Map<String, dynamic>.from(decoded['data']);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      throw Exception('Unexpected detail format');
    } else {
      throw Exception('Status code: ${res.statusCode}');
    }
  }
}
