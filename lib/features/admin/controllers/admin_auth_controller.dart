import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/admin_user_model.dart';
import '../models/admin_login_response.dart';

class AdminAuthController extends GetxController {
  static AdminAuthController get instance => Get.find();

  final Rx<AdminUser> _adminUser = AdminUser.empty().obs;
  final RxString _token = ''.obs;
  final RxBool _isLoading = false.obs;

  AdminUser get adminUser => _adminUser.value;
  String get token => _token.value;
  bool get isLoading => _isLoading.value;
  bool get isAdminLoggedIn => _token.value.isNotEmpty;

  @override
  void onInit() {
    checkAdminAuth();
    super.onInit();
  }

  Future<void> checkAdminAuth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedToken = prefs.getString('admin_token');
      final userData = prefs.getString('admin_user');

      if (storedToken != null && userData != null) {
        _token.value = storedToken;
        // Parse user data from JSON
        // _adminUser.value = AdminUser.fromJson(json.decode(userData));
      }
    } catch (e) {
      print('Error checking admin auth: $e');
    }
  }

  Future<bool> adminLogin(String email, String password) async {
    try {
      _isLoading.value = true;

      // Replace with your actual admin login API
      // final response = await AdminApiService.login(email, password);

      // For demo purposes - simulate API call
      await Future.delayed(Duration(seconds: 2));

      if (email == 'admin@example.com' && password == 'admin123') {
        final mockResponse = AdminLoginResponse(
          token: 'mock_admin_token_123',
          user: AdminUser(
            id: '1',
            name: 'Admin User',
            email: email,
            role: 'admin',
            createdAt: DateTime.now().toIso8601String(),
            updatedAt: DateTime.now().toIso8601String(),
          ),
        );

        _token.value = mockResponse.token;
        _adminUser.value = mockResponse.user;

        // Store in shared preferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('admin_token', mockResponse.token);
        // await prefs.setString('admin_user', json.encode(mockResponse.user.toJson()));

        _isLoading.value = false;
        return true;
      } else {
        _isLoading.value = false;
        return false;
      }
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Login failed: $e');
      return false;
    }
  }

  Future<void> adminLogout() async {
    _token.value = '';
    _adminUser.value = AdminUser.empty();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('admin_token');
    await prefs.remove('admin_user');

    Get.offAllNamed('/admin-login');
  }

  Future<void> updateAdminProfile(AdminUser updatedUser) async {
    try {
      _isLoading.value = true;

      // Replace with your actual update profile API
      await Future.delayed(Duration(seconds: 1));

      _adminUser.value = updatedUser;

      // Update in shared preferences
      final prefs = await SharedPreferences.getInstance();
      // await prefs.setString('admin_user', json.encode(updatedUser.toJson()));

      _isLoading.value = false;
      Get.snackbar('Success', 'Profile updated successfully');
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to update profile: $e');
    }
  }
}