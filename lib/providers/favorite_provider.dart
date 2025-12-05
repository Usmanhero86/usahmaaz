import 'package:flutter/foundation.dart';
import '../features/shop/models/product_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<ProductModel> _favoriteProducts = [];

  List<ProductModel> get favoriteProducts =>
      List.unmodifiable(_favoriteProducts);

  bool isFavorite(String productId) {
    return _favoriteProducts.any((product) => product.id == productId);
  }

  void toggleFavorite(ProductModel product) {
    if (isFavorite(product.id)) {
      _favoriteProducts.removeWhere((p) => p.id == product.id);
    } else {
      _favoriteProducts.add(product);
    }
    notifyListeners();
  }

  void removeFavorite(String productId) {
    _favoriteProducts.removeWhere((product) => product.id == productId);
    notifyListeners();
  }

  void clearFavorites() {
    _favoriteProducts.clear();
    notifyListeners();
  }
}
