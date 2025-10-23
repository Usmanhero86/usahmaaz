import 'package:get/get.dart';
import '../../shop/models/product_model.dart';

class AdminProductController extends GetxController {
  static AdminProductController get instance => Get.find();

  final RxList<ProductModel> _products = <ProductModel>[].obs;
  final RxBool _isLoading = false.obs;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 2));

      // Mock data for demonstration
      _products.assignAll([
        // Your product data here
      ]);

      _isLoading.value = false;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to fetch products: $e');
    }
  }

  Future<bool> addProduct(ProductModel product) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      _products.insert(0, product);
      _isLoading.value = false;

      Get.snackbar('Success', 'Product added successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to add product: $e');
      return false;
    }
  }

  Future<bool> updateProduct(String productId, ProductModel updatedProduct) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      final index = _products.indexWhere((p) => p.id == productId);
      if (index != -1) {
        _products[index] = updatedProduct;
      }

      _isLoading.value = false;
      Get.snackbar('Success', 'Product updated successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to update product: $e');
      return false;
    }
  }

  Future<bool> deleteProduct(String productId) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      _products.removeWhere((p) => p.id == productId);
      _isLoading.value = false;

      Get.snackbar('Success', 'Product deleted successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to delete product: $e');
      return false;
    }
  }

  Future<bool> deleteMultipleProducts(List<String> productIds) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      _products.removeWhere((p) => productIds.contains(p.id));
      _isLoading.value = false;

      Get.snackbar('Success', 'Products deleted successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to delete products: $e');
      return false;
    }
  }
}