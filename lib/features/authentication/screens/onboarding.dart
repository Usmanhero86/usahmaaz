import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_dot_navigation.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_next_button.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_page.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_skip.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../controllers/onbording/controllers_onboarding.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: Stack(
        children: [
          // Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: UImages.onBoardingImage1,
                title: UText.onBoardingTitle1,
                subTitle: UText.onBoardingSubTitle1,
              ),

              OnBoardingPage(
                image: UImages.onBoardingImage2,
                title: UText.onBoardingTitle2,
                subTitle: UText.onBoardingSubTitle2,
              ),

              OnBoardingPage(
                image: UImages.onBoardingImage3,
                title: UText.onBoardingTitle3,
                subTitle: UText.onBoardingSubTitle3,
              ),
            ],
          ),

          //Skip Button
            OnBoardingSkip(),


          //Dot Navigation SmoothPageIndicator
          OnboardingDotNavigation(),

          // Circular Button
          OnBoardingNextButton()
        ],
      ),
    );
  }
}




