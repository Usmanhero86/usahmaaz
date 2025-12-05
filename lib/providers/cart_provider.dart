import 'package:flutter/foundation.dart';
import '../features/shop/models/product_model.dart';
import '../services/logging_service.dart';

class CartItem {
  final ProductModel product;
  final String selectedColor;
  final String selectedSize;
  int quantity;
  final double unitPrice;

  CartItem({
    required this.product,
    required this.selectedColor,
    required this.selectedSize,
    required this.quantity,
    required this.unitPrice,
  });

  double get totalPrice => unitPrice * quantity;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalCartValue =>
      _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double get totalPrice => totalCartValue;

  double get subtotal => totalCartValue;

  double get taxFee => subtotal * 0.01;

  double get shippingFee => subtotal * 0.02;

  double get orderTotal => subtotal + shippingFee + taxFee;

  void addToCart({
    required ProductModel product,
    required String selectedColor,
    required String selectedSize,
    required int quantity,
    required double unitPrice,
  }) {
    final existingItemIndex = _cartItems.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedColor == selectedColor &&
          item.selectedSize == selectedSize,
    );

    if (existingItemIndex != -1) {
      _cartItems[existingItemIndex].quantity += quantity;
      LoggingService.info('🛒 Updated quantity for ${product.productName}');
    } else {
      final newItem = CartItem(
        product: product,
        selectedColor: selectedColor,
        selectedSize: selectedSize,
        quantity: quantity,
        unitPrice: unitPrice,
      );
      _cartItems.add(newItem);
      LoggingService.info('🛒 Added ${product.productName} to cart');
    }

    notifyListeners();
    LoggingService.info('🛒 Cart updated. Total items: $totalItems');
  }

  void removeFromCart(int index) {
    if (index >= 0 && index < _cartItems.length) {
      final removedItem = _cartItems[index];
      _cartItems.removeAt(index);
      notifyListeners();
      LoggingService.info(
        '🛒 Removed ${removedItem.product.productName} from cart',
      );
      LoggingService.info('🛒 Total items: $totalItems');
    }
  }

  void updateQuantity(int index, int newQuantity) {
    if (index >= 0 && index < _cartItems.length && newQuantity > 0) {
      _cartItems[index].quantity = newQuantity;
      notifyListeners();
      LoggingService.info('🛒 Updated quantity. Total items: $totalItems');
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
    LoggingService.info('🛒 Cart cleared');
  }

  int getProductCount(String productId) {
    return _cartItems
        .where((item) => item.product.id == productId)
        .fold(0, (sum, item) => sum + item.quantity);
  }

  bool isProductInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  double getItemTotal(String productId) {
    return _cartItems
        .where((item) => item.product.id == productId)
        .fold(0.0, (sum, item) => sum + item.totalPrice);
  }
}
