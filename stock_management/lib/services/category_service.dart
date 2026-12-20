import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:stock_management/models/category_model.dart';
import 'api_config.dart';

class CategoryService {
  // Get all categories as typed CategoryModel list
  static Future<List<CategoryModel>> getCategories() async {
    final response =
        await http.get(Uri.parse('${ApiConfig.baseUrl}/categories'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    }
    throw Exception('Failed to load categories');
  }

  // Create a new category
  static Future<void> createCategory(String name) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/categories'),
      headers: ApiConfig.headers,
      body: jsonEncode({'name': name}),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create category');
    }
  }

  // Update a category
  static Future<void> updateCategory(int id, String name) async {
    final response = await http.put(
        Uri.parse('${ApiConfig.baseUrl}/categories/$id'),
        headers: ApiConfig.headers,
        body: jsonEncode({'name': name}));
    if (response.statusCode != 200) {
      throw Exception('Failed to update category');
    }
  }

  // Delete a category
  static Future<void> deleteCategory(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/categories/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete category');
    }
  }
}
