import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:stock_management/models/product_model.dart';
import 'api_config.dart';

class ProductService {
  // Get all products as typed ProductModel list
  static Future<List<ProductModel>> getProduct() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/products'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => ProductModel.fromJson(json)).toList();
    }
    throw Exception('Fail to load products');
  }

  //Create a new product
  static Future<void> createProduct({
    required int categoryId,
    required String name,
    String? description,
    required double price,
    required int stock,
    String? imageUrl,
    XFile? photo,
  }) async {
    if (photo != null) {
      await _saveWithPhoto(
        photo: photo,
        categoryId: categoryId,
        name: name,
        description: description,
        price: price,
        stock: stock,
      );
      return;
    }
    final response = await http.post(Uri.parse('${ApiConfig.baseUrl}/products'),
        headers: ApiConfig.headers,
        body: jsonEncode({
          'category_id': categoryId,
          'name': name,
          'description': description,
          'price': price,
          'stock': stock,
          'image_url': imageUrl,
        }));
    if (response.statusCode != 201) {
      throw Exception('Failed to create product');
    }
  }

  // Update an existing product
  static Future<void> updateProduct({
    required int id,
    required int categoryId,
    required String name,
    String? description,
    required double price,
    int? stock,
    String? imageUrl,
    XFile? photo,
  }) async {
    if (photo != null) {
      await _saveWithPhoto(
        id: id,
        photo: photo,
        categoryId: categoryId,
        name: name,
        description: description,
        price: price,
        stock: stock,
      );
      return;
    }
    final response = await http.put(
      Uri.parse('${ApiConfig.baseUrl}/products/$id'),
      headers: ApiConfig.headers,
      body: jsonEncode({
        'category_id': categoryId,
        'name': name,
        'description': description,
        'price': price,
        'stock': stock,
        'image_url': imageUrl,
      }),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }

  static Future<void> _saveWithPhoto({
    int? id,
    required XFile photo,
    required int categoryId,
    required String name,
    required String? description,
    required double price,
    required int? stock,
  }) async {
    final path = id == null ? 'products' : 'products/$id';
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('${ApiConfig.baseUrl}/$path'),
    );
    request.headers['Accept'] = 'application/json';
    request.fields.addAll({
      // PHP parses the multipart POST and Laravel routes it as a PUT.
      if (id != null) '_method': 'PUT',
      'category_id': '$categoryId',
      'name': name,
      'description': description ?? '',
      'price': '$price',
      if (stock != null) 'stock': '$stock',
    });
    request.files.add(http.MultipartFile.fromBytes(
      'image',
      await photo.readAsBytes(),
      filename: photo.name,
    ));
    final response = await http.Response.fromStream(await request.send());
    if (response.statusCode == 422) {
      final errors = jsonDecode(response.body)['errors'];
      if (errors is Map && errors.containsKey('image')) {
        throw const FormatException(
            'Choose a JPG, PNG, or WebP photo up to 2 MB');
      }
    }
    if (response.statusCode != (id == null ? 201 : 200)) {
      throw Exception('Could not save product photo (${response.statusCode})');
    }
  }

  //Delete a product
  static Future<void> deleteProduct(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/products/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }
}
