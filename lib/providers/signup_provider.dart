import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../services/api_service.dart';
import '../services/logging_service.dart';
import '../features/authentication/personalisation/models/user/user_model.dart';

class SignupProvider extends ChangeNotifier {
  final ApiService _apiService;
  final localStorage = GetStorage();

  SignupProvider(this._apiService);

  bool _hidePassword = true;
  bool _privacyPolicy = true;
  final email = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  bool get hidePassword => _hidePassword;
  bool get privacyPolicy => _privacyPolicy;
  bool get isLoggedIn => localStorage.read('isLoggedIn') ?? false;

  void togglePasswordVisibility() {
    _hidePassword = !_hidePassword;
    notifyListeners();
  }

  void togglePrivacyPolicy(bool value) {
    _privacyPolicy = value;
    notifyListeners();
  }

  Future<UserModel?> signup() async {
    try {
      if (!signupFormKey.currentState!.validate()) {
        return null;
      }

      if (!_privacyPolicy) {
        throw Exception(
          'You must accept the privacy policy to create an account',
        );
      }

      final String fullName =
          '${firstName.text.trim()} ${lastName.text.trim()}';

      final completeUserData = UserModel(
        id: '',
        userName: userName.text.trim().isNotEmpty
            ? userName.text.trim()
            : UserModel.generateUsername(fullName),
        email: email.text.trim(),
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
        role: userName.text.trim().isNotEmpty ? userName.text.trim() : 'user',
        createdAt: DateTime.now().toIso8601String(),
      );

      final userData = await _apiService.signupWithCompleteData(
        fullName: fullName,
        email: email.text.trim(),
        password: password.text.trim(),
        userName: userName.text.trim(),
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        role: userName.text.trim().isNotEmpty ? userName.text.trim() : 'user',
      );

      if (userData != null) {
        completeUserData.id = userData.id;
        await _saveUserDataToLocalStorage(completeUserData);
        return userData;
      }

      return null;
    } catch (e) {
      LoggingService.error('❌ Signup error: $e');
      rethrow;
    }
  }

  Future<void> _saveUserDataToLocalStorage(UserModel user) async {
    try {
      await localStorage.write('user', user.toJson());
      await localStorage.write('isLoggedIn', true);
      await localStorage.write('userId', user.id);

      LoggingService.info('✅ Complete user data saved to local storage:');
      LoggingService.info('   👤 Name: ${user.fullName}');
      LoggingService.info('   📧 Email: ${user.email}');
      LoggingService.info('   📱 Phone: ${user.phoneNumber}');
    } catch (e) {
      LoggingService.error('❌ Error saving user data to local storage: $e');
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

  String get userEmail {
    final user = getStoredUser();
    return user?.email ?? localStorage.read('userEmail') ?? '';
  }

  void clearForm() {
    firstName.clear();
    lastName.clear();
    userName.clear();
    email.clear();
    phoneNumber.clear();
    password.clear();
    _privacyPolicy = false;
    _hidePassword = true;
    notifyListeners();
  }

  void logout() {
    localStorage.remove('user');
    localStorage.remove('isLoggedIn');
    localStorage.remove('userId');
    clearForm();
    LoggingService.info('✅ User logged out and all data cleared');
    notifyListeners();
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    userName.dispose();
    email.dispose();
    phoneNumber.dispose();
    password.dispose();
    super.dispose();
  }
}
