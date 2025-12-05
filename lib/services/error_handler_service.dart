import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'api_service_improved.dart';
import 'logging_service.dart';

/// Centralized error handling service
class ErrorHandlerService {
  // Private constructor
  ErrorHandlerService._();

  /// Handle API errors and show appropriate messages
  static void handleError(dynamic error, {String? context}) {
    LoggingService.error('Error in ${context ?? "unknown context"}', error);

    String userMessage = _getUserFriendlyMessage(error);

    // Show error to user
    _showErrorSnackbar(userMessage);
  }

  /// Convert technical errors to user-friendly messages
  static String _getUserFriendlyMessage(dynamic error) {
    if (error is NetworkException) {
      return 'No internet connection. Please check your network and try again.';
    }

    if (error is TimeoutException) {
      return 'Request timed out. Please try again.';
    }

    if (error is UnauthorizedException) {
      return 'Your session has expired. Please login again.';
    }

    if (error is ApiException) {
      // Return the API error message if it's user-friendly
      if (error.message.isNotEmpty && !error.message.contains('Exception')) {
        return error.message;
      }

      // Otherwise provide generic message based on status code
      switch (error.statusCode) {
        case 400:
          return 'Invalid request. Please check your input.';
        case 403:
          return 'You don\'t have permission to perform this action.';
        case 404:
          return 'The requested resource was not found.';
        case 500:
          return 'Server error. Please try again later.';
        default:
          return 'Something went wrong. Please try again.';
      }
    }

    if (error is SocketException) {
      return 'Network error. Please check your connection.';
    }

    if (error is FormatException) {
      return 'Invalid data format received.';
    }

    // Generic error message
    return 'An unexpected error occurred. Please try again.';
  }

  /// Show error snackbar
  static void _showErrorSnackbar(String message) {
    if (Get.isSnackbarOpen) {
      Get.closeAllSnackbars();
    }

    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      icon: const Icon(Icons.error_outline, color: Colors.white),
      shouldIconPulse: true,
    );
  }

  /// Show success message
  static void showSuccess(String message) {
    if (Get.isSnackbarOpen) {
      Get.closeAllSnackbars();
    }

    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      icon: const Icon(Icons.check_circle_outline, color: Colors.white),
    );
  }

  /// Show info message
  static void showInfo(String message) {
    if (Get.isSnackbarOpen) {
      Get.closeAllSnackbars();
    }

    Get.snackbar(
      'Info',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      icon: const Icon(Icons.info_outline, color: Colors.white),
    );
  }

  /// Show warning message
  static void showWarning(String message) {
    if (Get.isSnackbarOpen) {
      Get.closeAllSnackbars();
    }

    Get.snackbar(
      'Warning',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      icon: const Icon(Icons.warning_amber_outlined, color: Colors.white),
    );
  }

  /// Show loading dialog
  static void showLoading({String message = 'Loading...'}) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(message),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  /// Hide loading dialog
  static void hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  /// Show confirmation dialog
  static Future<bool> showConfirmation({
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await Get.dialog<bool>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: Text(confirmText),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  /// Handle async operations with error handling
  static Future<T?> handleAsync<T>(
    Future<T> Function() operation, {
    String? context,
    String? successMessage,
    bool showLoading = false,
    String loadingMessage = 'Loading...',
  }) async {
    try {
      if (showLoading) {
        ErrorHandlerService.showLoading(message: loadingMessage);
      }

      final result = await operation();

      if (showLoading) {
        hideLoading();
      }

      if (successMessage != null) {
        showSuccess(successMessage);
      }

      return result;
    } catch (e) {
      if (showLoading) {
        hideLoading();
      }

      handleError(e, context: context);
      return null;
    }
  }
}
