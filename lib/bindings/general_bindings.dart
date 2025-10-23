import 'package:get/get.dart';
import '../features/authentication/controllers/login/login_controller.dart';
import '../features/authentication/controllers/onbording/controllers_onboarding.dart';
import '../features/authentication/controllers/signup/signup_controller.dart';
import '../features/authentication/personalisation/controllers/profile_controller.dart';
import '../features/shop/controller/cart_controller.dart';
import '../features/shop/controller/favorite_controller.dart';
import '../features/shop/controller/home_controller.dart';
import '../features/shop/controller/order_controller.dart';
import '../features/shop/controller/product_attribute_controller.dart';
import '../features/shop/controller/product_controller.dart';
import '../features/shop/controller/product_image_controller.dart';
import '../services/api_service.dart';

// Import admin controllers
import '../features/admin/controllers/admin_auth_controller.dart';
import '../features/admin/controllers/admin_product_controller.dart';
import '../features/admin/controllers/admin_brand_controller.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // Core services
    Get.lazyPut(() => ApiService(), fenix: true);

    // Authentication controllers
    Get.put(OnBoardingController());
    Get.put(SignupController());
    Get.put(LoginController());
    Get.put(ProfileController());

    // Shop controllers
    Get.put(ProductController());
    Get.put(ProductAttributeController());
    Get.put(ProductImageController());
    Get.put(OrderController());
    Get.put(FavoriteController());
    Get.put(HomeController());
    Get.put(CartController());

    // Admin controllers
    Get.put(AdminAuthController());
    Get.put(AdminProductController());
    Get.put(AdminBrandController());
  }
}