import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../screens/login/login_screen.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();

  // Variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;
  final int totalPages = 3;
  Timer? _autoScrollTimer;

  @override
  void onInit() {
    super.onInit();
    // Start auto-cycling when controller initializes
    startAutoCycle();
  }

  // Start automatic cycling through pages
  void startAutoCycle() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      nextPageAuto();
    });
  }

  // Auto-advance to next page (for automatic cycling)
  void nextPageAuto() {
    if (currentPageIndex.value < totalPages - 1) {
      // Go to next page
      currentPageIndex.value++;
      pageController.animateToPage(
        currentPageIndex.value,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      // If last page, go back to first page
      currentPageIndex.value = 0;
      pageController.animateToPage(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  // Manual next page (when user presses next button)
  void nextPage(){
    if(currentPageIndex.value == 2){
      // Stop auto-cycle and navigate to login
      stopAutoCycle();
      completeOnboarding();
      Get.offAll(() => const LoginScreen());
    } else {
      int page = currentPageIndex.value + 1;
      currentPageIndex.value = page;
      pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  // Manual skip (when user presses skip button)
  void skipPage(){
    // Stop auto-cycle and navigate to login
    stopAutoCycle();
    completeOnboarding();
    Get.offAll(() => const LoginScreen());
  }

  // Update current index when page scroll (manual swipe)
  void updatePageIndicator(int index) {
    currentPageIndex.value = index;
    // Reset timer when user manually interacts
    resetAutoCycle();
  }

  // Jump to the specific dot selected page
  void dotNavigationClick(int index){
    currentPageIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    // Reset timer when user manually interacts
    resetAutoCycle();
  }

  // Reset the auto-cycle timer
  void resetAutoCycle() {
    stopAutoCycle();
    startAutoCycle();
  }

  // Stop auto-cycling
  void stopAutoCycle() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  // Store onboarding completion status
  void completeOnboarding() {
    final storage = GetStorage();
    storage.write('isFirstTime', false);
  }

  @override
  void onClose() {
    stopAutoCycle();
    pageController.dispose();
    super.onClose();
  }
}