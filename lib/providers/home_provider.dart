import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../features/shop/models/brand_model.dart';
import '../features/shop/models/product_model.dart';

class HomeProvider extends ChangeNotifier {
  final ApiService _apiService;

  HomeProvider(this._apiService);

  int _carouselCurrentIndex = 0;
  bool _isAutoScrolling = true;
  List<String> _promoBanners = [];
  bool _isLoading = false;
  String _errorMessage = '';
  List<BrandModel> _featuredBrands = [];
  List<ProductModel> _allProducts = [];

  int get carouselCurrentIndex => _carouselCurrentIndex;
  bool get isAutoScrolling => _isAutoScrolling;
  List<String> get promoBanners => List.unmodifiable(_promoBanners);
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<BrandModel> get featuredBrands => List.unmodifiable(_featuredBrands);
  List<ProductModel> get allProducts => List.unmodifiable(_allProducts);
  int get bannerCount => _promoBanners.length;
  bool get hasBanners => _promoBanners.isNotEmpty;
  String? get currentBanner {
    if (_promoBanners.isEmpty) return null;
    return _promoBanners[_carouselCurrentIndex];
  }

  Future<void> fetchPromoBannersFromBrands() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      debugPrint('🔄 Fetching promo banners from brands and products API...');

      final List<BrandModel> brands = await _apiService.getBrands();
      final List<ProductModel> products = await _apiService.getProducts();

      debugPrint('🎯 ALL BRANDS FROM API (${brands.length}):');
      for (final brand in brands) {
        debugPrint('   - Brand: "${brand.name}"');
      }

      debugPrint('🎯 ALL PRODUCTS FROM API (${products.length}):');
      for (final product in products.take(5)) {
        debugPrint('   - Product: "${product.productName}"');
      }

      final List<String> featuredImages = _extractMultipleProductImagesPerBrand(
        brands,
        products,
      );

      _promoBanners = featuredImages;
      _featuredBrands = brands;
      _allProducts = products;

      notifyListeners();

      if (_promoBanners.isNotEmpty) {
        startAutoScroll();
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setFallbackBanners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<String> _extractMultipleProductImagesPerBrand(
    List<BrandModel> brands,
    List<ProductModel> products,
  ) {
    if (brands.isEmpty || products.isEmpty) return [];

    final List<String> featuredImages = [];

    for (final brand in brands) {
      final brandProducts = products
          .where((product) => product.brand?.brandName == brand.name)
          .toList();

      if (brandProducts.isNotEmpty) {
        final validProducts = brandProducts
            .where(
              (product) =>
                  product.images.isNotEmpty && product.images.first.isNotEmpty,
            )
            .take(3)
            .toList();

        for (final product in validProducts) {
          if (product.images.isNotEmpty) {
            featuredImages.add(product.images.first);
          }
        }

        if (validProducts.length < 3) {
          final neededImages = 3 - validProducts.length;
          final additionalProducts = brandProducts
              .skip(validProducts.length)
              .take(neededImages)
              .where((product) => product.images.isNotEmpty)
              .toList();

          for (final product in additionalProducts) {
            featuredImages.add(product.images.first);
          }
        }
      } else {
        final anyProductsWithImages = products
            .where(
              (product) =>
                  product.images.isNotEmpty && product.images.first.isNotEmpty,
            )
            .take(3)
            .toList();

        for (final product in anyProductsWithImages) {
          featuredImages.add(product.images.first);
        }
      }
    }

    final totalExpectedImages = brands.length * 3;
    if (featuredImages.length < totalExpectedImages) {
      final neededImages = totalExpectedImages - featuredImages.length;
      final additionalProducts = products
          .where(
            (product) =>
                product.images.isNotEmpty &&
                product.images.first.isNotEmpty &&
                !featuredImages.contains(product.images.first),
          )
          .take(neededImages)
          .toList();

      for (final product in additionalProducts) {
        featuredImages.add(product.images.first);
      }
    }

    return featuredImages;
  }

  void _setFallbackBanners() {
    _promoBanners = [
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732850/19_bqlnpd.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732850/c20_pku6kw.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732851/c18_ishf3v.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729501/bed12_frmwkf.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729500/bed19_afybxs.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729500/bed15_zlpm2o.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324860/i7_onoxco.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324859/i3_joelve.jpg',
      'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324859/i4_c6j6yh.jpg',
    ];
    notifyListeners();
    startAutoScroll();
  }

  void updatePageIndicator(int index) {
    _carouselCurrentIndex = index;
    notifyListeners();
  }

  void startAutoScroll() {
    if (!_isAutoScrolling || _promoBanners.isEmpty) return;

    Future.delayed(const Duration(seconds: 3), () {
      if (_isAutoScrolling && _promoBanners.isNotEmpty) {
        final int nextIndex =
            (_carouselCurrentIndex + 1) % _promoBanners.length;
        updatePageIndicator(nextIndex);
        startAutoScroll();
      }
    });
  }

  void stopAutoScroll() {
    _isAutoScrolling = false;
    notifyListeners();
  }

  void resumeAutoScroll() {
    if (_promoBanners.isEmpty) return;
    _isAutoScrolling = true;
    notifyListeners();
    startAutoScroll();
  }

  Future<void> refreshBanners() async {
    await fetchPromoBannersFromBrands();
  }
}
