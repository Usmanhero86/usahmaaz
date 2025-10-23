import 'package:get/get.dart';
import '../models/brand_model.dart';
import '../models/product_model.dart';
import '../../../../services/api_service.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  final ApiService _apiService = Get.find<ApiService>();

  // Reactive variables
  var products = <ProductModel>[].obs;
  var brands = <BrandModel>[].obs; // Add brands list
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedProduct = Rxn<ProductModel>();

  // Featured products (in-stock products)
  List<ProductModel> get featuredProducts =>
      products.where((product) => product.isInStock).toList();

  // New arrivals (sorted by creation date)
  List<ProductModel> get newArrivals =>
      products..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  // Featured brands (top 4 brands)
  List<BrandModel> get featuredBrands => brands.take(4).toList();

  // Get products by stock status
  List<ProductModel> getProductsByStockStatus(String status) =>
      products.where((product) => product.stockStatus == status).toList();

  // Fetch all products
  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Starting product fetch...');
      final List<ProductModel> fetchedProducts = await _apiService.getProducts();

      print('✅ Raw API response received: ${fetchedProducts.length} products');

      // Debug each product's images
      for (final product in fetchedProducts) {
        print('📦 Product: ${product.productName}');
        print('   - Images count: ${product.images.length}');
        print('   - First image raw: ${product.images.isNotEmpty ? product.images.first : "No images"}');
        print('   - First image URL: ${product.firstImage}');
        print('   - In stock: ${product.isInStock}');
      }

      products.assignAll(fetchedProducts);
      print('🎉 Successfully loaded ${products.length} products');

    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching products: $e');
      products.clear();
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch all brands from API
  Future<void> fetchBrands() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Fetching brands from API...');
      final List<BrandModel> fetchedBrands = await _apiService.getBrands();
      brands.assignAll(fetchedBrands);

      print('✅ Successfully loaded ${brands.length} brands from API');

    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching brands from API: $e');

      // Fallback to mock data if API fails
      _setMockBrands();
    } finally {
      isLoading.value = false;
    }
  }

  // Fallback mock brands (use only if API fails)
  void _setMockBrands() {
    final mockBrands = [
      BrandModel(
        id: '1',
        name: 'Nike',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
      BrandModel(
        id: '2',
        name: 'Adidas',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
      BrandModel(
        id: '3',
        name: 'Apple',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
    ];
    brands.assignAll(mockBrands);
    print('🔄 Using mock brands data');
  }

  // Fetch single product by ID
  Future<void> fetchProductById(String productId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final ProductModel product = await _apiService.getProductById(productId);
      selectedProduct.value = product;

      print('✅ Loaded product: ${product.productName}');
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching product: $e');
      selectedProduct.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  // Search products by name
  List<ProductModel> searchProducts(String query) {
    if (query.isEmpty) return products;

    return products.where((product) =>
    product.productName.toLowerCase().contains(query.toLowerCase()) ||
        product.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  // Get products by price range
  List<ProductModel> getProductsByPriceRange(double minPrice, double maxPrice) {
    return products.where((product) =>
    product.cost >= minPrice && product.cost <= maxPrice
    ).toList();
  }

  // Get brands by name search
  List<BrandModel> searchBrands(String query) {
    if (query.isEmpty) return brands;

    return brands.where((brand) =>
        brand.name.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  // Get brand by ID
  BrandModel? getBrandById(String brandId) {
    try {
      return brands.firstWhere((brand) => brand.id == brandId);
    } catch (e) {
      return null;
    }
  }

  // Get products by brand
  List<ProductModel> getProductsByBrand(String brandName) {
    return products.where((product) =>
    product.productName.toLowerCase().contains(brandName.toLowerCase()) ||
        product.description.toLowerCase().contains(brandName.toLowerCase())
    ).toList();
  }

  // Refresh products
  Future<void> refreshProducts() async {
    await fetchProducts();
  }

  // Refresh brands
  Future<void> refreshBrands() async {
    await fetchBrands();
  }

  // Refresh all data
  Future<void> refreshAllData() async {
    await Future.wait([
      fetchProducts(),
      fetchBrands(),
    ]);
  }

  // Clear error
  void clearError() {
    errorMessage.value = '';
  }

  @override
  void onInit() {
    super.onInit();
    // Fetch both products and brands when controller initializes
    fetchProducts();
    fetchBrands();
  }
}