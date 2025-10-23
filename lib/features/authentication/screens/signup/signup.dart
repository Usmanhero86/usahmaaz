import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/authentication/screens/signup/widget/signup_form.dart';
import '../../../../common/widget/login_signup/u_form_divider.dart';
import '../../../../common/widget/login_signup/u_social_button.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(USizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(UText.signupTitle, style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: USizes.spaceBtnItems),
            
            // Form
            USignupForm(),
            SizedBox(height: USizes.spaceBtnSections),

            // Divider
            UFormDivider(dividerText: UText.orSignUpWith.capitalize!),

            SizedBox(height: USizes.spaceBtnSections),

            // Social Buttons
            USocialButton()
            
          ],
        ),
        ),
      ),
    );
  }
}


