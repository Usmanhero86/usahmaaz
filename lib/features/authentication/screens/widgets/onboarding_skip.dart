import 'package:flutter/material.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../controllers/onbording/controllers_onboarding.dart';


class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: UDeviceUtils.getAppBarHeight(),
      right: USizes.defaultSpace,
      child: TextButton(
        onPressed: ()=>OnBoardingController.instance.skipPage(), 
    child: Text('Skip')));
  }
}