import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class ApiService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Ambil daftar resep berdasarkan kategori.
  static Future<List<Meal>> getMealsByCategory(String category) async {
    final uri = Uri.parse('$_baseUrl/filter.php?c=$category');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final meals = data['meals'] as List?;
      if (meals == null) return [];
      return meals.map((m) => Meal.fromJson(m as Map<String, dynamic>)).toList();
    }
    throw Exception('Gagal memuat resep: ${response.statusCode}');
  }

  /// Ambil detail resep berdasarkan ID.
  static Future<MealDetail?> getMealDetail(String id) async {
    final uri = Uri.parse('$_baseUrl/lookup.php?i=$id');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final meals = data['meals'] as List?;
      if (meals == null || meals.isEmpty) return null;
      return MealDetail.fromJson(meals[0] as Map<String, dynamic>);
    }
    throw Exception('Gagal memuat detail resep: ${response.statusCode}');
  }
}
