// widgets/category_card.dart
import 'package:flutter/material.dart';
import 'package:mini_ecommerce_app/model/category_model.dart';
import 'package:mini_ecommerce_app/screens/category_product_screen.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(Icons.category, color: Colors.blue),
        ),
        title: Text(
          category.name,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          maxLines: 2, // زيادة إلى سطرين
          overflow: TextOverflow.ellipsis, // إضافة النقاط ...
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CategoryProductsScreen(category: category),
            ),
          );
        },
      ),
    );
  }
}
