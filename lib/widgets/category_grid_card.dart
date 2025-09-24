// widgets/category_grid_card.dart
import 'package:flutter/material.dart';
import 'package:mini_ecommerce_app/model/category_model.dart';
import 'package:mini_ecommerce_app/screens/category_product_screen.dart';

class CategoryGridCard extends StatelessWidget {
  final CategoryModel category;

  const CategoryGridCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    _generateImagePath(category);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.all(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CategoryProductsScreen(category: category),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: _buildImageWidget(category),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.all(8),
                alignment: Alignment.center,
                child: Text(
                  category.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget(CategoryModel category) {
    final imagePath = _generateImagePath(category);

    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      width: double.infinity,
      errorBuilder: (context, error, stackTrace) => Container(
        color: Colors.grey[200],
        child: Icon(Icons.category, size: 40, color: Colors.grey),
      ),
    );
  }

  String _generateImagePath(CategoryModel category) {
    final imageName = category.name.toLowerCase().replaceAll(' ', '-');

    final extensionMap = {
      'beauty': 'jpeg',
      'fragrances': 'webp',
      'furniture': 'jpg',
      'groceries': 'jpg',
      'home-decoration': 'jpg',
      'kitchen-accessories': 'jpg',
      'laptops': 'jpeg',
      'mens-shirts': 'jpg',
      'mens-shoes': 'jpg',
      'mens-watches': 'webp',
      'mobile-accessories': 'webp',
      'motorcycle': 'jpg',
      'skin-care': 'jpg',
      'smartphones': 'jpeg',
      'sports-accessories': 'webp',
      'sunglasses': 'jpeg',
      'tablets': 'jpg',
      'tops': 'jpg',
      'vehicle': 'webp',
      'womens-bags': 'jpg',
      'womens-dresses': 'webp',
      'womens-jewellery': 'webp',
      'womens-shoes': 'jpg',
      'womens-watches': 'jpg',
    };

    final extension = extensionMap[imageName] ?? 'jpg';
    return 'assets/images/categories/$imageName.$extension';
  }
}
