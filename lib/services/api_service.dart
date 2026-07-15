import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  // We're using the free public test endpoint from TheMealDB
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Function to search recipes by keyword
  Future<List<Recipe>> searchRecipes(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/search.php?s=$query'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // If the API found matches, map them to our Recipe model list
      if (data['meals'] != null) {
        List<dynamic> meals = data['meals'];
        return meals.map((json) => Recipe.fromJson(json)).toList();
      }
      return []; // Return empty list if no recipes found
    } else {
      throw Exception('Failed to load recipes');
    }
  }
}
