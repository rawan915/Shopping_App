// providers/cart_provider.dart
import 'package:flutter/foundation.dart';
import 'package:mini_ecommerce_app/model/cart_item_model.dart';
import 'package:mini_ecommerce_app/model/product_model.dart';

class CartProvider with ChangeNotifier {
  List<CartModel> _cartItems = [];

  List<CartModel> get cartItems => _cartItems;

  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addToCart(ProductModel product) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex].incrementQuantity();
    } else {
      _cartItems.add(CartModel(product: product));
    }

    notifyListeners();
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int newQuantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);

    if (index >= 0) {
      if (newQuantity > 0) {
        _cartItems[index].quantity = newQuantity;
      } else {
        _cartItems.removeAt(index);
      }

      notifyListeners();
    }
  }

  // void incrementQuantity(int productId) {
  //   final index = _cartItems.indexWhere((item) => item.product.id == productId);

  //   if (index >= 0) {
  //     _cartItems[index].incrementQuantity();
  //     notifyListeners();
  //   }
  // }

  // void decrementQuantity(int productId) {
  //   final index = _cartItems.indexWhere((item) => item.product.id == productId);

  //   if (index >= 0) {
  //     _cartItems[index].decrementQuantity();
  //     notifyListeners();
  //   }
  // }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  bool isProductInCart(int productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }
}
