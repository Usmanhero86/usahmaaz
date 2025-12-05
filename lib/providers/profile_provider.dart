import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import '../services/api_service.dart';
import '../services/logging_service.dart';
import '../features/authentication/personalisation/models/user/user_model.dart';

class ProfileProvider extends ChangeNotifier {
  final ApiService _apiService;
  final storage = GetStorage();

  ProfileProvider(this._apiService);

  UserModel _user = UserModel.empty();
  bool _isLoading = false;
  String _errorMessage = '';

  UserModel get user => _user;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  bool get isLoggedIn => _user.id.isNotEmpty;
  String get formattedPhoneNumber => _user.formattedPhoneNo;
  String get fullName => _user.fullName;

  Future<void> loadUserData() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final storedUser = storage.read('user');
      if (storedUser != null) {
        _user = UserModel.fromJson(storedUser);
        LoggingService.info('✅ Loaded user from local storage: ${_user.email}');
      }

      try {
        await _apiService.getProfile();
        LoggingService.info('✅ Profile data fetched from API');
      } catch (e) {
        LoggingService.warning('⚠️ Could not fetch profile from API: $e');
      }
    } catch (e) {
      _errorMessage = 'Failed to load user data: $e';
      LoggingService.error('❌ Error loading user data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profilePicture,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final Map<String, dynamic> updateData = {};
      if (firstName != null) updateData['firstName'] = firstName;
      if (lastName != null) updateData['lastName'] = lastName;
      if (phoneNumber != null) updateData['phoneNumber'] = phoneNumber;
      if (profilePicture != null) updateData['profilePicture'] = profilePicture;

      await _apiService.updateProfile(updateData);

      final updatedUser = UserModel(
        id: _user.id,
        userName: _user.userName,
        email: _user.email,
        firstName: firstName ?? _user.firstName,
        lastName: lastName ?? _user.lastName,
        phoneNumber: phoneNumber ?? _user.phoneNumber,
        profilePicture: profilePicture ?? _user.profilePicture,
        role: _user.role,
        createdAt: _user.createdAt,
      );

      _user = updatedUser;
      storage.write('user', updatedUser.toJson());

      return true;
    } catch (e) {
      _errorMessage = 'Failed to update profile: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      final success = await _apiService.changePassword(
        currentPassword,
        newPassword,
      );
      return success;
    } catch (e) {
      _errorMessage = 'Failed to change password: $e';
      return false;
    }
  }

  Future<bool> deleteAccount() async {
    try {
      final success = await _apiService.deleteAccount();
      if (success) {
        await storage.erase();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Failed to delete account: $e';
      return false;
    }
  }

  void logout() {
    storage.erase();
    storage.remove('user');
    storage.remove('isLoggedIn');
    storage.remove('userId');
    _user = UserModel.empty();
    notifyListeners();
  }

  Future<void> refreshUserData() async {
    await loadUserData();
  }
}
