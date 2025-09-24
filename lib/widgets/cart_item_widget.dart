// widgets/cart_item_widget.dart
import 'package:flutter/material.dart';
import 'package:mini_ecommerce_app/model/cart_item_model.dart';
import 'package:mini_ecommerce_app/widgets/cart_provider.dart';
import 'package:provider/provider.dart';

class CartItemWidget extends StatelessWidget {
  final CartModel cartItem;

  const CartItemWidget({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                cartItem.product.thumbnail,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.product.title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    '\$${cartItem.product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    cartProvider.removeFromCart(cartItem.product.id);
                  },
                ),
                Row(
                  children: [
                    // IconButton(
                    //   icon: Icon(Icons.remove, size: 18),
                    //   onPressed: () {},
                    // ),
                    // Text(
                    //   cartItem.quantity.toString(),
                    //   style: TextStyle(fontWeight: FontWeight.bold),
                    // ),
                    // IconButton(
                    //   icon: Icon(Icons.add, size: 18),
                    //   onPressed: () {},
                    // ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
