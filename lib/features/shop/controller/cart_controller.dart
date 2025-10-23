import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  // RxList to store cart items
  final RxList<CartItem> _cartItems = <CartItem>[].obs;

  // Get cart items
  List<CartItem> get cartItems => _cartItems;

  // Get total number of items in cart
  int get totalItems {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  // Get total cart value
  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + (item.product.cost * item.quantity));
  }

  // Add product to cart
  void addToCart(ProductModel product, {int quantity = 1}) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex != -1) {
      // Update quantity if product already exists
      _cartItems[existingItemIndex] = CartItem(
        product: product,
        quantity: _cartItems[existingItemIndex].quantity + quantity,
      );
    } else {
      // Add new item to cart
      _cartItems.add(CartItem(
        product: product,
        quantity: quantity,
      ));
    }
    update();
  }

  // Remove product from cart
  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    update();
  }

  // Update product quantity
  void updateQuantity(String productId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    if (existingItemIndex != -1) {
      _cartItems[existingItemIndex] = CartItem(
        product: _cartItems[existingItemIndex].product,
        quantity: newQuantity,
      );
      update();
    }
  }

  // Increase quantity by 1
  void increaseQuantity(String productId) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    if (existingItemIndex != -1) {
      _cartItems[existingItemIndex] = CartItem(
        product: _cartItems[existingItemIndex].product,
        quantity: _cartItems[existingItemIndex].quantity + 1,
      );
      update();
    }
  }

  // Decrease quantity by 1
  void decreaseQuantity(String productId) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    if (existingItemIndex != -1) {
      final currentQuantity = _cartItems[existingItemIndex].quantity;
      if (currentQuantity > 1) {
        _cartItems[existingItemIndex] = CartItem(
          product: _cartItems[existingItemIndex].product,
          quantity: currentQuantity - 1,
        );
      } else {
        removeFromCart(productId);
      }
      update();
    }
  }

  // Get quantity for a specific product
  int getQuantity(String productId) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    return existingItemIndex != -1 ? _cartItems[existingItemIndex].quantity : 0;
  }

  // Check if product is in cart
  bool isInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  // Clear cart
  void clearCart() {
    _cartItems.clear();
    update();
  }

  // Get item total price
  double getItemTotal(String productId) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    if (existingItemIndex != -1) {
      return _cartItems[existingItemIndex].product.cost * _cartItems[existingItemIndex].quantity;
    }
    return 0.0;
  }
}

class CartItem {
  final ProductModel product;
  final int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });
}