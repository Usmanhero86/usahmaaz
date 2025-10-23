import 'package:get/get.dart';
import '../../../../services/api_service.dart';
import '../../../../features/shop/models/product_model.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  // Carousel variables
  final carouselCurrentIndex = 0.obs;
  final isAutoScrolling = true.obs;

  // Promo banners from API
  final promoBanners = <String>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final ApiService _apiService = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    // Fetch promo banners and start auto-scroll
    fetchPromoBanners();
  }

  // Fetch promo banners from API
  Future<void> fetchPromoBanners() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Fetching promo banners from API...');

      // Get products from API
      final List<ProductModel> products = await _apiService.getProducts();

      // Extract images from featured products for promo banners
      final List<String> featuredImages = _extractFeaturedImages(products);

      // Assign promo banners
      promoBanners.assignAll(featuredImages);

      print('✅ Successfully loaded ${promoBanners.length} promo banners');

      // Start auto-scroll after banners are loaded
      if (promoBanners.isNotEmpty) {
        startAutoScroll();
      }

    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching promo banners: $e');

      // Use fallback placeholder images
      _setFallbackBanners();
    } finally {
      isLoading.value = false;
    }
  }

  // Extract featured images from products
  List<String> _extractFeaturedImages(List<ProductModel> products) {
    // Strategy 1: Use in-stock products with images
    List<ProductModel> eligibleProducts = products
        .where((product) =>
    product.isInStock &&
        product.images.isNotEmpty &&
        product.firstImage.startsWith('http')) // Ensure valid network image
        .toList();

    // Strategy 2: If not enough products, use any products with images
    if (eligibleProducts.length < 3) {
      eligibleProducts = products
          .where((product) =>
      product.images.isNotEmpty &&
          product.firstImage.startsWith('http'))
          .toList();
    }

    // Get images from eligible products
    final List<String> images = eligibleProducts
        .take(5) // Get up to 5 products
        .map((product) => product.firstImage)
        .toList();

    // If we don't have enough images, add placeholders
    if (images.length < 3) {
      final List<String> placeholders = [
        'https://via.placeholder.com/600x300/007BFF/FFFFFF?text=Featured+Product',
        'https://via.placeholder.com/600x300/28A745/FFFFFF?text=Special+Offer',
        'https://via.placeholder.com/600x300/DC3545/FFFFFF?text=New+Arrival',
        'https://via.placeholder.com/600x300/FFC107/000000?text=Hot+Deals',
        'https://via.placeholder.com/600x300/6F42C1/FFFFFF?text=Limited+Time',
      ];

      // Add placeholders to reach minimum of 3 banners
      images.addAll(placeholders.take(3 - images.length));
    }

    return images.take(5).toList(); // Return max 5 banners
  }

  // Set fallback banners when API fails
  void _setFallbackBanners() {
    promoBanners.assignAll([
      'https://via.placeholder.com/600x300/007BFF/FFFFFF?text=Special+Offers',
      'https://via.placeholder.com/600x300/28A745/FFFFFF?text=New+Arrivals',
      'https://via.placeholder.com/600x300/DC3545/FFFFFF?text=Hot+Deals',
      'https://via.placeholder.com/600x300/FFC107/000000?text=Limited+Time',
      'https://via.placeholder.com/600x300/6F42C1/FFFFFF?text=Shop+Now',
    ]);

    print('🔄 Using fallback promo banners');
    startAutoScroll();
  }

  // Update page indicator
  void updatePageIndicator(int index) {
    carouselCurrentIndex.value = index;
  }

  // Start automatic scrolling
  void startAutoScroll() {
    if (!isAutoScrolling.value || promoBanners.isEmpty) return;

    Future.delayed(const Duration(seconds: 3), () {
      if (isAutoScrolling.value && promoBanners.isNotEmpty) {
        final int nextIndex = (carouselCurrentIndex.value + 1) % promoBanners.length;
        updatePageIndicator(nextIndex);
        startAutoScroll(); // Continue the loop
      }
    });
  }

  // Stop auto-scroll
  void stopAutoScroll() {
    isAutoScrolling.value = false;
  }

  // Resume auto-scroll
  void resumeAutoScroll() {
    if (promoBanners.isEmpty) return;

    isAutoScrolling.value = true;
    startAutoScroll();
  }

  // Refresh promo banners
  Future<void> refreshBanners() async {
    await fetchPromoBanners();
  }

  // Get banner count for indicators
  int get bannerCount => promoBanners.length;

  // Check if banners are available
  bool get hasBanners => promoBanners.isNotEmpty;

  // Get current banner URL
  String? get currentBanner {
    if (promoBanners.isEmpty) return null;
    return promoBanners[carouselCurrentIndex.value];
  }

  @override
  void onClose() {
    stopAutoScroll();
    super.onClose();
  }
}