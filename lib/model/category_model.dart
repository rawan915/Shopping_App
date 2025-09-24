// model/category_model.dart
class CategoryModel {
  final String name;
  final String slug;

  CategoryModel({required this.name, required this.slug});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      name: json['name'] ?? json.toString(),
      slug: json['slug'] ?? json.toString().toLowerCase().replaceAll(' ', '-'),
    );
  }
}
