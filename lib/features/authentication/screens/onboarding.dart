import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_dot_navigation.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_next_button.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_page.dart';
import 'package:usahmaaz/features/authentication/screens/widgets/onboarding_skip.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../providers/onboarding_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OnBoardingProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnBoardingProvider>();

    return Scaffold(
      body: Stack(
        children: [
          // Horizontal Scrollable Pages
          PageView(
            controller: provider.pageController,
            onPageChanged: provider.updatePageIndicator,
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
          const OnBoardingSkip(),

          //Dot Navigation SmoothPageIndicator
          const OnboardingDotNavigation(),

          // Circular Button
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
