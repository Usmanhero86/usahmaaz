import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/onbording/controllers_onboarding.dart';

class OnboardingDotNavigation extends StatelessWidget {
 const  OnboardingDotNavigation({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
      final controller = OnBoardingController.instance;
      final dark = UHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: UDeviceUtils.getBottomNavigationBarHeight()+25,
      left: USizes.defaultSpace,
      child: SmoothPageIndicator(
        effect: ExpandingDotsEffect(
          activeDotColor: dark? UColors.light : UColors.dark,
        dotHeight: 6
        ),
         count: 3,
         controller: controller.pageController,
         onDotClicked: controller.dotNavigationClick,
         ),
    );
  }
}