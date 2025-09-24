// model/product_model.dart
class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final String image;
  final double rating;
  final String category;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.image,
    required this.rating,
    required this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'] is int ? json['price'].toDouble() : json['price'],
      thumbnail: json['thumbnail'],
      image: json['images'] != null && json['images'].isNotEmpty
          ? json['images'][0]
          : json['thumbnail'],
      rating: json['rating'] is int
          ? json['rating'].toDouble()
          : json['rating'],
      category: json['category'] ?? 'Uncategorized',
    );
  }
}
