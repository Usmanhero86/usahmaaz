import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../common/widget/success_screen/success_screen.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../login/login_screen.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.email});
  final String? email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            ),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(USizes.defaultSpace),
          child: Column(
            children: [
              // Image
              Image(
                image: AssetImage(UImages.deliveredEmailIllustration),
                width: UHelperFunctions.screenWidth(context) * 0.6,
              ),
              SizedBox(height: USizes.spaceBtnSections),

              // Title and Subtitle
              Text(
                UText.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: USizes.spaceBtnItems),
              Text(
                'support@mataafasaha.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: USizes.spaceBtnItems),
              Text(
                UText.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: USizes.spaceBtnItems),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SuccessScreen(
                        image: UImages.staticSuccessIllustration,
                        title: UText.yourAccountCreatedTitle,
                        subtitle: UText.yourAccountCreatedSubTitle,
                        onPressed: () => Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                          (route) => false,
                        ),
                      ),
                    ),
                  ),
                  child: Text(UText.uContinue),
                ),
              ),
              SizedBox(height: USizes.spaceBtnItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: Text(UText.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
