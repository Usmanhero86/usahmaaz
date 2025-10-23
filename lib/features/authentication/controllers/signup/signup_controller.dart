import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../services/api_service.dart';
import '../../../../common/widget/loaders/loaders.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../personalisation/models/user/user_model.dart';
import '../../screens/signup/verify_email_screen.dart';

class SignupController extends GetxController{
  static SignupController get instance => Get.find();

  // -- Variables
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  final email = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  // Add API Service
  final ApiService _apiService = Get.find<ApiService>();
  final localStorage = GetStorage();

// -- SIGN UP
  void signup() async {
    try{
      // Start loading
      UFullScreenLoader.openLoadingDialog('We are processing your information....', UImages.shirt1);

      // Form validation
      if(!signupFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Privacy policy check
      if(!privacyPolicy.value){
        UFullScreenLoader.stopLoading();
        Loaders.warningSnackBar(
            title: "Accept privacy policy",
            message: 'In order to create account, you must have to read the privacy policy & terms of use'
        );
        return;
      }

      // Get the full name from form fields
      final String fullName = '${firstName.text.trim()} ${lastName.text.trim()}';

      // API Call to register user
      final userData = await _apiService.signup(
        fullName: fullName,
        email: email.text.trim(),
        password: password.text.trim(),
      );

      if (userData != null) {
        // ✅ ENHANCED: Create complete user model with all form data
        final completeUserData = UserModel(
          id: userData.id,
          userName: userName.text.trim().isNotEmpty ? userName.text.trim() : UserModel.generateUsername(fullName),
          email: userData.email,
          firstName: firstName.text.trim(),
          lastName: lastName.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          profilePicture: '', // Empty initially
          role: userData.role,
          createdAt: userData.createdAt,
        );

        // Save complete user data to storage
        await _saveUserDataToLocalStorage(completeUserData);

        // Remove loader
        UFullScreenLoader.stopLoading();

        // Show Success Message
        Loaders.successSnackBar(
            title: 'Congratulations',
            message: "Your account has been created! Verify email to continue"
        );

        // Move to Verify Email Screen
        Get.to(() => VerifyEmailScreen(email: userData.email));
      }

    } catch(e) {
      // Remove loader
      UFullScreenLoader.stopLoading();

      // Show error message
      Loaders.errorSnackBar(title: "Error!", message: e.toString().replaceAll('Exception: ', ''));
    }
  }

  // ✅ ENHANCED: Save complete user data to local storage
  Future<void> _saveUserDataToLocalStorage(UserModel user) async {
    try {
      // Save complete user object
      await localStorage.write('user', user.toJson());
      await localStorage.write('isLoggedIn', true);
      await localStorage.write('userId', user.id);

      print('✅ Complete user data saved to local storage: ${user.email}');
      print('✅ User details - Name: ${user.fullName}, Phone: ${user.phoneNumber}');

    } catch (e) {
      print('❌ Error saving user data to local storage: $e');
      throw Exception('Failed to save user data locally');
    }
  }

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

  // Get user's full name from storage
  String get userFullName {
    try {
      final user = getStoredUser();
      if (user != null && user.fullName.isNotEmpty) {
        return user.fullName;
      }
      return 'Guest';
    } catch (e) {
      return 'User';
    }
  }

  // Check if user is logged in
  bool get isLoggedIn => localStorage.read('isLoggedIn') ?? false;

  // Get user email
  String get userEmail {
    final user = getStoredUser();
    return user?.email ?? localStorage.read('userEmail') ?? '';
  }

  // Clear form fields
  void clearForm() {
    firstName.clear();
    lastName.clear();
    userName.clear();
    email.clear();
    phoneNumber.clear();
    password.clear();
    privacyPolicy.value = false;
    hidePassword.value = true;
  }

  // Logout user
  void logout() {
    localStorage.remove('user');
    localStorage.remove('isLoggedIn');
    localStorage.remove('userId');

    clearForm();
    print('✅ User logged out and all data cleared');
  }

  @override
  void onClose() {
    firstName.dispose();
    lastName.dispose();
    userName.dispose();
    email.dispose();
    phoneNumber.dispose();
    password.dispose();
    super.onClose();
  }
}