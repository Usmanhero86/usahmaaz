import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get_storage/get_storage.dart';

class OnBoardingProvider extends ChangeNotifier {
  final pageController = PageController();
  int _currentPageIndex = 0;
  final int totalPages = 3;
  Timer? _autoScrollTimer;

  int get currentPageIndex => _currentPageIndex;

  void init() {
    startAutoCycle();
  }

  void startAutoCycle() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      nextPageAuto();
    });
  }

  void nextPageAuto() {
    if (_currentPageIndex < totalPages - 1) {
      _currentPageIndex++;
      pageController.animateToPage(
        _currentPageIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _currentPageIndex = 0;
      pageController.animateToPage(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
    notifyListeners();
  }

  void nextPage(Function() onComplete) {
    if (_currentPageIndex == 2) {
      stopAutoCycle();
      completeOnboarding();
      onComplete();
    } else {
      int page = _currentPageIndex + 1;
      _currentPageIndex = page;
      pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }

  void skipPage(Function() onComplete) {
    stopAutoCycle();
    completeOnboarding();
    onComplete();
  }

  void updatePageIndicator(int index) {
    _currentPageIndex = index;
    resetAutoCycle();
    notifyListeners();
  }

  void dotNavigationClick(int index) {
    _currentPageIndex = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    resetAutoCycle();
    notifyListeners();
  }

  void resetAutoCycle() {
    stopAutoCycle();
    startAutoCycle();
  }

  void stopAutoCycle() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  void completeOnboarding() {
    final storage = GetStorage();
    storage.write('isFirstTime', false);
  }

  @override
  void dispose() {
    stopAutoCycle();
    pageController.dispose();
    super.dispose();
  }
}
