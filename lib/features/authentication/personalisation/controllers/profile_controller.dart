import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../services/api_service.dart';
import '../models/user/user_model.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final ApiService _apiService = Get.find<ApiService>();
  final storage = GetStorage();

  // Reactive variables
  var user = UserModel.empty().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Load user data when controller initializes
    loadUserData();
  }

  // Load user data from local storage and API
  Future<void> loadUserData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Try to get user data from local storage first
      final storedUser = storage.read('user');
      if (storedUser != null) {
        user.value = UserModel.fromJson(storedUser);
        print('✅ Loaded user from local storage: ${user.value.email}');
      }

      // Then try to fetch fresh user data from API
      try {
        final profileData = await _apiService.getProfile();
        // Since getProfile returns ProfileModel, we need to convert it to UserModel
        // For now, we'll use the local data. You might need to adjust your ApiService
        print('✅ Profile data fetched from API');
      } catch (e) {
        print('⚠️ Could not fetch profile from API: $e');
        // It's okay if this fails, we'll use local data
      }

    } catch (e) {
      errorMessage.value = 'Failed to load user data: $e';
      print('❌ Error loading user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profilePicture,
  }) async {
    try {
      isLoading.value = true;

      final Map<String, dynamic> updateData = {};
      if (firstName != null) updateData['firstName'] = firstName;
      if (lastName != null) updateData['lastName'] = lastName;
      if (phoneNumber != null) updateData['phoneNumber'] = phoneNumber;
      if (profilePicture != null) updateData['profilePicture'] = profilePicture;

      // Update using ApiService
      final updatedProfile = await _apiService.updateProfile(updateData);

      // Update local user data
      final updatedUser = UserModel(
        id: user.value.id,
        userName: user.value.userName,
        email: user.value.email,
        firstName: firstName ?? user.value.firstName,
        lastName: lastName ?? user.value.lastName,
        phoneNumber: phoneNumber ?? user.value.phoneNumber,
        profilePicture: profilePicture ?? user.value.profilePicture,
        role: user.value.role,
        createdAt: user.value.createdAt,
      );

      user.value = updatedUser;

      // Update local storage
      storage.write('user', updatedUser.toJson());

      Get.snackbar('Success', 'Profile updated successfully');
      return true;
    } catch (e) {
      errorMessage.value = 'Failed to update profile: $e';
      Get.snackbar('Error', 'Failed to update profile: ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Change password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      final success = await _apiService.changePassword(currentPassword, newPassword);
      if (success) {
        Get.snackbar('Success', 'Password changed successfully');
      }
      return success;
    } catch (e) {
      errorMessage.value = 'Failed to change password: $e';
      Get.snackbar('Error', 'Failed to change password: ${e.toString()}');
      return false;
    }
  }

  // Delete account
  Future<bool> deleteAccount() async {
    try {
      final success = await _apiService.deleteAccount();
      if (success) {
        // Clear local storage
        await storage.erase();
        Get.offAllNamed('/login');
      }
      return success;
    } catch (e) {
      errorMessage.value = 'Failed to delete account: $e';
      Get.snackbar('Error', 'Failed to delete account: ${e.toString()}');
      return false;
    }
  }

  // Logout
  void logout() {
    storage.erase();
    storage.remove('user');
    storage.remove('isLoggedIn');
    storage.remove('userId');
    Get.offAllNamed('/login');
    Get.snackbar('Logged Out', 'You have been logged out successfully');
  }

  // Refresh user data
  Future<void> refreshUserData() async {
    await loadUserData();
  }

  // Check if user is logged in
  bool get isLoggedIn => user.value.id.isNotEmpty;

  // Get formatted user info
  String get formattedPhoneNumber => user.value.formattedPhoneNo;
  String get fullName => user.value.fullName;
}