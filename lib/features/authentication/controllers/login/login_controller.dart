import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../navigation_menu.dart';
import '../../../../services/api_service.dart';
import '../../../../common/widget/loaders/loaders.dart';
import '../../../../utils/popups/lottie_pre_loader.dart';
import '../../personalisation/models/user/user_model.dart';
import '../../screens/login/login_screen.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  // Variables
  final email = TextEditingController();
  final password = TextEditingController();
  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final localStorage = GetStorage();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  // API Service
  final ApiService _apiService = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    // Load remembered credentials
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
  }

  Future<void> emailAndPasswordSignIn() async {
    try {
      // Start loading
      // UFullScreenLoader.openLoadingDialog('Logging you in...', 'assets/animations/loading.gif');
// For showing loading screen
      print('🔄 Starting login process...');
      if (!loginFormKey.currentState!.validate()) {
        print('❌ Form validation failed');
        return;
      }

      // Show loading screen ONCE
      print('📱 Showing LottiePreLoader...');
      Get.to(() => LottiePreLoader());

      // // Form validation
      // if (!loginFormKey.currentState!.validate()) {
      //   UFullScreenLoader.stopLoading();
      //   return;
      // }

      // API Call to login user
      final UserModel? userData = await _apiService.login(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      if (userData != null) {
        // ✅ ENHANCED: Save complete user data to local storage
        await _saveUserDataToLocalStorage(userData);

        // Save remember me data if selected
        if (rememberMe.value) {
          localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
          localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
        } else {
          // Clear remember me data if not selected
          localStorage.remove('REMEMBER_ME_EMAIL');
          localStorage.remove('REMEMBER_ME_PASSWORD');
        }

        // Remove loader
        // UFullScreenLoader.stopLoading();
        // Get.to(() => LottiePreLoader());
        //

        // Navigate to main app
        Get.offAll(() => NavigationMenu());
        // // Show success message
        Loaders.successSnackBar(title: "Success!", message: "Welcome back!");

      }else {
        // If login failed, go back to login screen
        print('❌ Login failed, userData is null');
        Get.back(); // Close the loading screen
        Loaders.errorSnackBar(title: "Login Failed", message: "Invalid credentials");
      }

    } catch (e) {
      // Remove loader
      // UFullScreenLoader.stopLoading();
      // Get.to(() => LottiePreLoader());
      // Close the loading screen and show error
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      // Show error message
      final errorMessage = e.toString().replaceAll('Exception: ', '');
      Loaders.errorSnackBar(title: "Login Failed", message: errorMessage);
    }
  }

  // ✅ ENHANCED: Save complete user data to local storage
  Future<void> _saveUserDataToLocalStorage(UserModel user) async {
    try {
      // Save the complete user object
      await localStorage.write('user', user.toJson());
      await localStorage.write('isLoggedIn', true);
      await localStorage.write('userId', user.id);

      print('✅ User logged in and complete data saved: ${user.email}');
      print('✅ User details - Name: ${user.fullName}, Phone: ${user.phoneNumber}');

    } catch (e) {
      print('❌ Error saving user data: $e');
      throw Exception('Failed to save user data locally');
    }
  }

  // Check if user is logged in
  bool get isLoggedIn => localStorage.read('isLoggedIn') ?? false;

  // Get stored user data
  UserModel? getStoredUser() {
    try {
      final userData = localStorage.read('user');
      if (userData != null) {
        return UserModel.fromJson(userData);
      }
      return null;
    } catch (e) {
      print('❌ Error reading stored user data: $e');
      return null;
    }
  }

  // Get user profile data for display
  Map<String, String> get userProfileData {
    final user = getStoredUser();
    if (user != null) {
      return {
        'id': user.id,
        'email': user.email,
        'firstName': user.firstName,
        'lastName': user.lastName,
        'fullName': user.fullName,
        'userName': user.userName,
        'phoneNumber': user.phoneNumber,
        'role': user.role,
        'createdAt': user.createdAt,
        'profilePicture': user.profilePicture,
      };
    }
    return {};
  }

  // Logout user
  void logout() {
    localStorage.remove('user');
    localStorage.remove('isLoggedIn');
    localStorage.remove('userId');

    // Clear remember me data
    localStorage.remove('REMEMBER_ME_EMAIL');
    localStorage.remove('REMEMBER_ME_PASSWORD');

    Get.offAll(() => const LoginScreen());
    print('✅ User logged out successfully');
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}