import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/authentication/screens/forgotpassword_configuration/reset_password.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(USizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headings
            Text(
              UText.forgotPasswordTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: USizes.spaceBtnItems),
            Text(
              UText.forgotPasswordSubTitle,
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: USizes.spaceBtnItems * 2),

            // Text Fields
            TextField(
              decoration: InputDecoration(
                labelText: UText.email,
                prefixIcon: Icon(Iconsax.direct_right),
              ),
            ),

            const SizedBox(height: USizes.spaceBtnSections),

            // Submit Buttons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ResetPassword()),
                ),
                child: Text(UText.submit),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
