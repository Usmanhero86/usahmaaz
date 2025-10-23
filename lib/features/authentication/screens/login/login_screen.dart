import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/styles/spacing_style.dart';
import '../../../../common/widget/login_signup/u_form_divider.dart';
import '../../../../common/widget/login_signup/u_social_button.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../widgets/u_login_form.dart';
import '../widgets/u_login_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: USpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              ULoginHeader(),

              //Form
              ULoginForm(),

              //DIVIDER
              UFormDivider( dividerText: UText.orSignInWith.capitalize!,),

              SizedBox(height: USizes.spaceBtnSections),

              //FOOTER
              USocialButton()
            ],
          ),
        ),
      ),
    );
  }
}

