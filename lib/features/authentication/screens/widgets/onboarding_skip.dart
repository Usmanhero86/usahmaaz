import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../providers/onboarding_provider.dart';
import '../login/login_screen.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: UDeviceUtils.getAppBarHeight(),
      right: USizes.defaultSpace,
      child: TextButton(
        onPressed: () {
          context.read<OnBoardingProvider>().skipPage(() {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (_) => false,
            );
          });
        },
        child: const Text('Skip'),
      ),
    );
  }
}
