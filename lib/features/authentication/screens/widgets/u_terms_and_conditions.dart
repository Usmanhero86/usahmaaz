import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../providers/signup_provider.dart';

class UTermsAndConditions extends StatelessWidget {
  const UTermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final bool dark = UHelperFunctions.isDarkMode(context);
    return Consumer<SignupProvider>(
      builder: (context, controller, child) {
        return Row(
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: Checkbox(
                value: controller.privacyPolicy,
                onChanged: (value) =>
                    controller.togglePrivacyPolicy(value ?? false),
              ),
            ),
            SizedBox(width: USizes.spaceBtnInputFields),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: UText.iAgreeIt,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: UText.privacyPolicy,
                      style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: dark ? UColors.white : UColors.primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: dark
                            ? UColors.white
                            : UColors.primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: UText.and,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: UText.termOfUse,
                      style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: dark ? UColors.white : UColors.primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: dark
                            ? UColors.white
                            : UColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
