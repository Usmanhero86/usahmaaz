import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../services/api_service.dart';
import '../services/logging_service.dart';
import '../features/authentication/personalisation/models/user/user_model.dart';

class LoginProvider extends ChangeNotifier {
  final ApiService _apiService;
  final localStorage = GetStorage();

  LoginProvider(this._apiService);

  final email = TextEditingController();
  final password = TextEditingController();
  bool _hidePassword = true;
  bool _rememberMe = false;
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  bool get hidePassword => _hidePassword;
  bool get rememberMe => _rememberMe;
  bool get isLoggedIn => localStorage.read('isLoggedIn') ?? false;

  void togglePasswordVisibility() {
    _hidePassword = !_hidePassword;
    notifyListeners();
  }

  void toggleRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  void init() {
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
  }

  Future<UserModel?> emailAndPasswordSignIn() async {
    try {
      LoggingService.info('🔄 Starting login process...');

      if (!loginFormKey.currentState!.validate()) {
        LoggingService.info('❌ Form validation failed');
        return null;
      }

      final UserModel? userData = await _apiService.login(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      if (userData != null) {
        await _saveUserDataToLocalStorage(userData);

        if (_rememberMe) {
          localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
          localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
        } else {
          localStorage.remove('REMEMBER_ME_EMAIL');
          localStorage.remove('REMEMBER_ME_PASSWORD');
        }

        return userData;
      }

      return null;
    } catch (e) {
      LoggingService.error('❌ Login error: $e');
      rethrow;
    }
  }

  Future<void> _saveUserDataToLocalStorage(UserModel user) async {
    try {
      await localStorage.write('user', user.toJson());
      await localStorage.write('isLoggedIn', true);
      await localStorage.write('userId', user.id);

      LoggingService.info(
        '✅ User logged in and complete data saved: ${user.email}',
      );
      LoggingService.info(
        '✅ User details - Name: ${user.fullName}, Phone: ${user.phoneNumber}',
      );
    } catch (e) {
      LoggingService.error('❌ Error saving user data: $e');
      throw Exception('Failed to save user data locally');
    }
  }

  UserModel? getStoredUser() {
    try {
      final userData = localStorage.read('user');
      if (userData != null) {
        return UserModel.fromJson(userData);
      }
      return null;
    } catch (e) {
      LoggingService.error('❌ Error reading stored user data: $e');
      return null;
    }
  }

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

  void logout() {
    localStorage.remove('user');
    localStorage.remove('isLoggedIn');
    localStorage.remove('userId');
    localStorage.remove('REMEMBER_ME_EMAIL');
    localStorage.remove('REMEMBER_ME_PASSWORD');

    LoggingService.info('✅ User logged out successfully');
    notifyListeners();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}
