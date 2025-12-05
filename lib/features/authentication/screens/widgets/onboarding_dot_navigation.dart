import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../providers/onboarding_provider.dart';

class OnboardingDotNavigation extends StatelessWidget {
  const OnboardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnBoardingProvider>();
    final dark = UHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: UDeviceUtils.getBottomNavigationBarHeight() + 25,
      left: USizes.defaultSpace,
      child: SmoothPageIndicator(
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? UColors.light : UColors.dark,
          dotHeight: 6,
        ),
        count: 3,
        controller: provider.pageController,
        onDotClicked: provider.dotNavigationClick,
      ),
    );
  }
}
