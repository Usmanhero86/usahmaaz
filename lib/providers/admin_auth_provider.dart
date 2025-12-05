import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../features/admin/models/admin_user_model.dart';
import '../features/admin/models/admin_login_response.dart';
import '../services/logging_service.dart';

class AdminAuthProvider extends ChangeNotifier {
  AdminUser _adminUser = AdminUser.empty();
  String _token = '';
  bool _isLoading = false;

  AdminUser get adminUser => _adminUser;
  String get token => _token;
  bool get isLoading => _isLoading;
  bool get isAdminLoggedIn => _token.isNotEmpty;

  Future<void> checkAdminAuth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedToken = prefs.getString('admin_token');
      final userData = prefs.getString('admin_user');

      if (storedToken != null && userData != null) {
        _token = storedToken;
        notifyListeners();
      }
    } catch (e) {
      LoggingService.error('Error checking admin auth: $e');
    }
  }

  Future<bool> adminLogin(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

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

        _token = mockResponse.token;
        _adminUser = mockResponse.user;

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('admin_token', mockResponse.token);

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> adminLogout() async {
    _token = '';
    _adminUser = AdminUser.empty();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('admin_token');
    await prefs.remove('admin_user');

    notifyListeners();
  }

  Future<void> updateAdminProfile(AdminUser updatedUser) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      _adminUser = updatedUser;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }
}
