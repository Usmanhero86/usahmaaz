import 'package:flutter/material.dart';

/// Navigation service to provide context-free navigation
/// This helps transition from GetX navigation to standard Flutter navigation
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  BuildContext? get context => navigatorKey.currentContext;

  /// Navigate to a new screen
  Future<T?>? navigateTo<T>(Widget screen) {
    return navigatorKey.currentState?.push<T>(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  /// Navigate and remove all previous routes
  Future<T?>? navigateAndRemoveUntil<T>(Widget screen) {
    return navigatorKey.currentState?.pushAndRemoveUntil<T>(
      MaterialPageRoute(builder: (_) => screen),
      (route) => false,
    );
  }

  /// Navigate and replace current route
  Future<T?>? navigateAndReplace<T>(Widget screen) {
    return navigatorKey.currentState?.pushReplacement<T, void>(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  /// Go back
  void goBack<T>([T? result]) {
    if (navigatorKey.currentState?.canPop() ?? false) {
      navigatorKey.currentState?.pop<T>(result);
    }
  }

  /// Show snackbar
  void showSnackBar(String message, {String? title, bool isError = false}) {
    final context = navigatorKey.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null)
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              if (title != null) const SizedBox(height: 4),
              Text(message),
            ],
          ),
          backgroundColor: isError ? Colors.red : Colors.green,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// Show error snackbar
  void showError(String message, {String? title}) {
    showSnackBar(message, title: title ?? 'Error', isError: true);
  }

  /// Show success snackbar
  void showSuccess(String message, {String? title}) {
    showSnackBar(message, title: title ?? 'Success', isError: false);
  }
}
