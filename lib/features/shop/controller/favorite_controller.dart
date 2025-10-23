import 'package:get/get.dart';
import '../models/product_model.dart';

class FavoriteController extends GetxController {
  // Store favorite products instead of just IDs
  final RxList<ProductModel> _favoriteProducts = <ProductModel>[].obs;

  // Getter for favorite products
  List<ProductModel> get favoriteProducts => _favoriteProducts;

  // Check if a product is favorite
  bool isFavorite(String productId) {
    return _favoriteProducts.any((product) => product.id == productId);
  }

  // Toggle favorite status
  void toggleFavorite(ProductModel product) {
    if (isFavorite(product.id)) {
      _favoriteProducts.removeWhere((p) => p.id == product.id);
    } else {
      _favoriteProducts.add(product);
    }
  }

  // Remove from favorites
  void removeFavorite(String productId) {
    _favoriteProducts.removeWhere((product) => product.id == productId);
  }

  // Clear all favorites
  void clearFavorites() {
    _favoriteProducts.clear();
  }
}