import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItemModel> _cartItems = [];

  List<CartItemModel> get cartItems => _cartItems;

  int get itemCount => _cartItems.length;

  int get totalQuantity =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double get shipping => subtotal > 50 ? 0 : 5.99;

  double get tax => subtotal * 0.08;

  double get total => subtotal + shipping + tax;

  bool get isEmpty => _cartItems.isEmpty;

  void addToCart(ProductModel product, int quantity) {
    final existingIndex =
        _cartItems.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      final newQuantity = _cartItems[existingIndex].quantity + quantity;
      if (newQuantity <= product.stock) {
        _cartItems[existingIndex].quantity = newQuantity;
      }
    } else {
      if (quantity <= product.stock) {
        _cartItems.add(CartItemModel(product: product, quantity: quantity));
      }
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    final index =
        _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity > 0 && quantity <= _cartItems[index].product.stock) {
        _cartItems[index].quantity = quantity;
        notifyListeners();
      } else if (quantity <= 0) {
        removeFromCart(productId);
      }
    }
  }

  void incrementQuantity(String productId) {
    final index =
        _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      final item = _cartItems[index];
      if (item.quantity < item.product.stock) {
        item.quantity++;
        notifyListeners();
      }
    }
  }

  void decrementQuantity(String productId) {
    final index =
        _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
        notifyListeners();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  bool isInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  int getCartQuantity(String productId) {
    final item = _cartItems.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItemModel(
        product: ProductModel(
          id: '',
          name: '',
          description: '',
          price: 0,
          originalPrice: 0,
          images: [],
          category: '',
          rating: 0,
          reviewCount: 0,
          stock: 0,
        ),
      ),
    );
    return item.product.id.isEmpty ? 0 : item.quantity;
  }
}