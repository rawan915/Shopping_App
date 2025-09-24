import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mini_ecommerce_app/model/category_model.dart';
import 'package:mini_ecommerce_app/model/product_model.dart';

class ApiHelper {
  static Future<List<CategoryModel>> fetchAllCategories() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products/categories'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) {
          if (item is String) {
            return CategoryModel.fromJson({"name": item, "slug": item});
          } else if (item is Map<String, dynamic>) {
            return CategoryModel.fromJson(item);
          } else {
            return CategoryModel.fromJson({
              "name": item.toString(),
              "slug": item.toString().toLowerCase(),
            });
          }
        }).toList();
      } else {
        throw Exception(
          'Failed to get categories! Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      return [
        CategoryModel.fromJson({"name": "Beauty", "slug": "beauty"}),
        CategoryModel.fromJson({"name": "Fragrances", "slug": "fragrances"}),
        CategoryModel.fromJson({"name": "Furniture", "slug": "furniture"}),
        CategoryModel.fromJson({"name": "Groceries", "slug": "groceries"}),
        CategoryModel.fromJson({
          "name": "Home Decoration",
          "slug": "home-decoration",
        }),
        CategoryModel.fromJson({
          "name": "Kitchen Accessories",
          "slug": "kitchen-accessories",
        }),
        CategoryModel.fromJson({"name": "Laptops", "slug": "laptops"}),
        CategoryModel.fromJson({"name": "Mens Shirts", "slug": "mens-shirts"}),
        CategoryModel.fromJson({"name": "Mens Shoes", "slug": "mens-shoes"}),
        CategoryModel.fromJson({
          "name": "Mens Watches",
          "slug": "mens-watches",
        }),
        CategoryModel.fromJson({
          "name": "Mobile Accessories",
          "slug": "mobile-accessories",
        }),
        CategoryModel.fromJson({"name": "Motorcycle", "slug": "motorcycle"}),
        CategoryModel.fromJson({"name": "Skin Care", "slug": "skin-care"}),
        CategoryModel.fromJson({"name": "Smartphones", "slug": "smartphones"}),
        CategoryModel.fromJson({
          "name": "Sports Accessories",
          "slug": "sports-accessories",
        }),
        CategoryModel.fromJson({"name": "Sunglasses", "slug": "sunglasses"}),
        CategoryModel.fromJson({"name": "Tablets", "slug": "tablets"}),
        CategoryModel.fromJson({"name": "Tops", "slug": "tops"}),
        CategoryModel.fromJson({"name": "Vehicle", "slug": "vehicle"}),
        CategoryModel.fromJson({"name": "Womens Bags", "slug": "womens-bags"}),
        CategoryModel.fromJson({
          "name": "Womens Dresses",
          "slug": "womens-dresses",
        }),
        CategoryModel.fromJson({
          "name": "Womens Jewellery",
          "slug": "womens-jewellery",
        }),
        CategoryModel.fromJson({
          "name": "Womens Shoes",
          "slug": "womens-shoes",
        }),
        CategoryModel.fromJson({
          "name": "Womens Watches",
          "slug": "womens-watches",
        }),
      ];
    }
  }

  static Future<List<ProductModel>> fetchProductsByCategory(
    String category,
  ) async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products/category/$category'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List productJson = data['products'];
      return productJson.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to get products for category: $category');
    }
  }

  static Future<List<ProductModel>> fetchAllProducts() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List productJson = data['products'];
      return productJson.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to get products!');
    }
  }
}
