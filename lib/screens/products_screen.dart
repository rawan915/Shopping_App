import 'package:flutter/material.dart';
import 'package:mini_ecommerce_app/api_helper.dart';
import 'package:mini_ecommerce_app/model/product_model.dart';
import 'package:mini_ecommerce_app/widgets/product_widget.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [Icon(Icons.shopping_cart), Text('Products')]),
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: ApiHelper.fetchAllProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Icon(Icons.error, size: 100));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Text('No Data Available!!!!');
          } else {
            final products = snapshot.data;
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: products?.length ?? 0,
              itemBuilder: (context, index) {
                return ProductWidget(product: products![index]);
              },
            );
          }
        },
      ),
    );
  }
}
