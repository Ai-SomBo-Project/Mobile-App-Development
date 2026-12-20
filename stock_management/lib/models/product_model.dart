import '../services/api_config.dart';
import 'category_model.dart';

class ProductModel {
  final int id;
  final int categoryId;
  final String name;
  final String? description;
  final double price;
  final int stock;
  final String? imageUrl;
  final CategoryModel? category;

  ProductModel(
      {required this.id,
      required this.categoryId,
      required this.name,
      this.description,
      required this.price,
      required this.stock,
      this.imageUrl,
      this.category});

  //Convert JSON from Laravel API into ProductModel
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final imageUrl = json['image_url'] as String?;
    return ProductModel(
        id: json['id'],
        categoryId: json['category_id'],
        name: json['name'],
        description: json['description'],
        price: double.parse(json['price'].toString()),
        stock: json['stock'],
        imageUrl:
            imageUrl != null && imageUrl.startsWith('/api/product-photos/')
                ? Uri.parse(ApiConfig.baseUrl).resolve(imageUrl).toString()
                : imageUrl,
        category: json['category'] != null
            ? CategoryModel.fromJson(json['category'])
            : null);
  }
}
