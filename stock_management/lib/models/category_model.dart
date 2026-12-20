class CategoryModel {
  final int id;
  final String name;

  CategoryModel({required this.id, required this.name});

  // Convert JSON from Laravel API into CategoryModel
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
