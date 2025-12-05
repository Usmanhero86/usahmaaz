import 'package:flutter/material.dart';
import '../features/shop/models/brand_model.dart';
import '../features/shop/models/product_model.dart';
import '../services/api_service.dart';
import '../services/logging_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService;

  ProductProvider(this._apiService);

  List<ProductModel> _products = [];
  List<BrandModel> _brands = [];
  bool _isLoading = false;
  String _errorMessage = '';
  ProductModel? _selectedProduct;

  final searchTextController = TextEditingController();
  List<ProductModel> _searchResults = [];
  bool _isSearching = false;
  bool _hasSearchResults = false;

  // Getters
  List<ProductModel> get products => List.unmodifiable(_products);
  List<BrandModel> get brands => List.unmodifiable(_brands);
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  ProductModel? get selectedProduct => _selectedProduct;
  List<ProductModel> get searchResults => List.unmodifiable(_searchResults);
  bool get isSearching => _isSearching;
  bool get hasSearchResults => _hasSearchResults;
  bool get isShowingSearchResults =>
      _hasSearchResults && searchTextController.text.isNotEmpty;

  List<ProductModel> get featuredProducts =>
      _products.where((product) => product.isInStock).toList();

  List<ProductModel> get newArrivals {
    final sorted = List<ProductModel>.from(_products);
    sorted.sort((a, b) => b.parsedCreatedAt.compareTo(a.parsedCreatedAt));
    return sorted;
  }

  List<BrandModel> get featuredBrands => _brands.take(4).toList();

  List<ProductModel> get homeScreenProducts {
    return _products.length > 4 ? _products.sublist(0, 4) : _products;
  }

  Map<String, int> get productsCountByCategory {
    final counts = <String, int>{};
    for (final product in _products) {
      if (product.productName.toLowerCase().contains('cap')) {
        counts['Caps'] = (counts['Caps'] ?? 0) + 1;
      } else if (product.productName.toLowerCase().contains('bedsheet')) {
        counts['BedSheets'] = (counts['BedSheets'] ?? 0) + 1;
      } else if (product.productName.toLowerCase().contains('incen')) {
        counts['Incense'] = (counts['Incense'] ?? 0) + 1;
      }
    }
    return counts;
  }

  List<String> get categories {
    final allCategories = <String>{};
    for (final product in _products) {
      final category = _extractCategoryFromProduct(product);
      if (category.isNotEmpty) {
        allCategories.add(category);
      }
    }
    return allCategories.toList();
  }

  // Fetch methods
  Future<void> fetchProducts() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      LoggingService.info('🔄 Starting product fetch from API...');
      final List<ProductModel> fetchedProducts = await _apiService
          .getProducts();

      LoggingService.info('✅ API returned ${fetchedProducts.length} products');

      if (fetchedProducts.isEmpty) {
        LoggingService.warning('⚠️ WARNING: API returned empty products list');
        _errorMessage = 'No products available';
      }

      _products = fetchedProducts;

      for (final product in fetchedProducts.take(5)) {
        LoggingService.info('   - ${product.productName}');
      }

      final categoryCounts = productsCountByCategory;
      LoggingService.info('📊 Category distribution: $categoryCounts');

      LoggingService.info(
        '🎉 Successfully loaded ${_products.length} products',
      );
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchBrands() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final List<BrandModel> fetchedBrands = await _apiService.getBrands();
      _brands = fetchedBrands;

      for (final brand in _brands) {
        LoggingService.info('🏷️ Brand: ${brand.name}, ID: ${brand.id}');
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setMockBrands();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductById(String productId) async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final ProductModel product = await _apiService.getProductById(productId);
      _selectedProduct = product;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _selectedProduct = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search methods
  void searchProducts(String query) {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    if (query.length < 4) return;

    _isSearching = true;
    _hasSearchResults = true;
    notifyListeners();

    final searchQuery = query.toLowerCase().trim();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (searchTextController.text.toLowerCase().trim() != searchQuery) {
        _isSearching = false;
        notifyListeners();
        return;
      }

      final results = _products.where((product) {
        final productNameMatch = product.productName.toLowerCase().contains(
          searchQuery,
        );
        final brandNameMatch =
            product.brand?.brandName.toLowerCase().contains(searchQuery) ??
            false;
        final descriptionMatch = product.description.toLowerCase().contains(
          searchQuery,
        );
        return productNameMatch || brandNameMatch || descriptionMatch;
      }).toList();

      _searchResults = results;
      _isSearching = false;
      notifyListeners();
    });
  }

  void performInstantSearch(String query) {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    _isSearching = true;
    _hasSearchResults = true;

    final searchQuery = query.toLowerCase().trim();

    final results = _products.where((product) {
      final productNameMatch = product.productName.toLowerCase().contains(
        searchQuery,
      );
      final brandNameMatch =
          product.brand?.brandName.toLowerCase().contains(searchQuery) ?? false;
      final descriptionMatch = product.description.toLowerCase().contains(
        searchQuery,
      );
      return productNameMatch || brandNameMatch || descriptionMatch;
    }).toList();

    _searchResults = results;
    _isSearching = false;
    notifyListeners();

    LoggingService.info(
      '🔍 Instant search for "$query": Found ${results.length} products',
    );
  }

  void clearSearch() {
    searchTextController.clear();
    _searchResults = [];
    _isSearching = false;
    _hasSearchResults = false;
    notifyListeners();
  }

  // Filter methods
  List<ProductModel> getProductsByCategory(String category) {
    return _products.where((product) {
      if (category == 'Caps') {
        return product.productName.toLowerCase().contains('cap');
      }
      if (category == 'BedSheets') {
        return product.productName.toLowerCase().contains('bedsheet');
      }
      if (category == 'Incense') {
        return product.productName.toLowerCase().contains('incen');
      }
      return false;
    }).toList();
  }

  List<ProductModel> getProductsByBrand(String brandName) {
    return _products
        .where(
          (product) =>
              product.brand?.brandName.toLowerCase() == brandName.toLowerCase(),
        )
        .toList();
  }

  List<ProductModel> getProductsByStockStatus(String status) =>
      _products.where((product) => product.stockStatus == status).toList();

  List<ProductModel> getProductsByPriceRange(double minPrice, double maxPrice) {
    return _products
        .where(
          (product) => product.cost >= minPrice && product.cost <= maxPrice,
        )
        .toList();
  }

  // Sort methods
  List<ProductModel> sortProducts(String sortBy) {
    switch (sortBy) {
      case 'Name':
        return _sortByName();
      case 'Higher Price':
        return _sortByPriceDescending();
      case 'Lower Price':
        return _sortByPriceAscending();
      case 'Newest':
        return _sortByNewest();
      default:
        return _products.toList();
    }
  }

  List<ProductModel> _sortByName() {
    final sorted = List<ProductModel>.from(_products);
    sorted.sort((a, b) => a.productName.compareTo(b.productName));
    return sorted;
  }

  List<ProductModel> _sortByPriceDescending() {
    final sorted = List<ProductModel>.from(_products);
    sorted.sort((a, b) => b.cost.compareTo(a.cost));
    return sorted;
  }

  List<ProductModel> _sortByPriceAscending() {
    final sorted = List<ProductModel>.from(_products);
    sorted.sort((a, b) => a.cost.compareTo(b.cost));
    return sorted;
  }

  List<ProductModel> _sortByNewest() {
    final sorted = List<ProductModel>.from(_products);
    sorted.sort((a, b) => b.parsedCreatedAt.compareTo(a.parsedCreatedAt));
    return sorted;
  }

  // Utility methods
  BrandModel? getBrandById(String brandId) {
    try {
      return _brands.firstWhere((brand) => brand.id == brandId);
    } catch (e) {
      return null;
    }
  }

  List<BrandModel> searchBrands(String query) {
    if (query.isEmpty) return _brands;
    return _brands
        .where(
          (brand) => brand.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  Future<void> refreshProducts() async => await fetchProducts();
  Future<void> refreshBrands() async => await fetchBrands();

  Future<void> refreshAllData() async {
    await Future.wait([fetchProducts(), fetchBrands()]);
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }

  void _setMockBrands() {
    final mockBrands = [
      BrandModel(
        id: '1',
        name: 'Caps',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
      BrandModel(
        id: '2',
        name: 'BedSheets',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
      BrandModel(
        id: '3',
        name: 'Incense',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        version: 0,
      ),
    ];
    _brands = mockBrands;
  }

  String _extractCategoryFromProduct(ProductModel product) {
    final name = product.productName.toLowerCase();
    if (name.contains('cap')) return 'Caps';
    if (name.contains('bedsheet')) return 'BedSheets';
    if (name.contains('incen')) return 'Incense';
    if (name.contains('shirt') || name.contains('sports')) return 'Sports';
    if (name.contains('electronic') || name.contains('phone'))
      return 'Electronics';
    if (name.contains('fashion') || name.contains('cloth')) return 'Fashion';
    if (name.contains('home') || name.contains('decor')) return 'Home';
    return product.brand?.brandName ?? 'General';
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }
}
