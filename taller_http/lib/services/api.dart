import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class ApiService {
  static const String _base = 'www.themealdb.com';
  // Obtener comidas por categoría
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.https(_base, '/api/json/v1/1/filter.php', {'c': category});

    try{
      final res = await http.get(uri).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200){
        final Map<String, dynamic> data['meals'] as List<dynamic>?;
        if(mealsRaw == null) return[];
        return mealsRaw.map((m){
          return Meal(
            id: m['idMeal'] as String? ??'',
            name: m['strMeal'] as String? ?? '',
            category: category,
            area: '',
            instructions: '',
            thumbnail: m[strMealThumb] as String? ??'',
          );
        }).toList();
      }else{
        throw Exception('Status code: \${res.statusCode}');
      }
    }catch (e) {
      rethrow;
    }
  }
  //detalle por id
  Future<Meal?> fetchMealDEtail(String id) async {
    final uri = Uri.https(_base, '/api/json/v1/1/lookup.php', {'i': id});
    try {
      final res = await http.get(uri).timeout(const Duration(seconds: 10));
      if(res.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(res.body);
        final mealsRaw == data['meals'] as List<dynamic>?;
        if(mealsRaw == null ||mealsRaw.isEmpty){
          throw Exception('Meal not found');
        }
        return Meal.fromJson(mealsRaw.first as Map<String, dynamic>);
      }else{
        throw Exception('Status code: \${res.statusCode}');
      }
    } catch (e){
      rethrow;
    }
  }
}
