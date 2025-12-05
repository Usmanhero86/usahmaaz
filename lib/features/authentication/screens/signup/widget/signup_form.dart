import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validator.dart';
import '../../../../../providers/signup_provider.dart';
import '../../widgets/u_terms_and_conditions.dart';

class USignupForm extends StatelessWidget {
  const USignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SignupProvider>(
      builder: (context, controller, child) {
        return Form(
          key: controller.signupFormKey,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.firstName,
                      expands: false,
                      decoration: InputDecoration(
                        labelText: UText.firstName,
                        prefixIcon: Icon(Iconsax.user),
                      ),
                      validator: (value) =>
                          UValidator.validateEmptyText('First Name', value),
                    ),
                  ),
                  SizedBox(width: USizes.spaceBtnInputFields),
                  Expanded(
                    child: TextFormField(
                      controller: controller.lastName,
                      expands: false,
                      decoration: InputDecoration(
                        labelText: UText.lastName,
                        prefixIcon: Icon(Iconsax.user),
                      ),
                      validator: (value) =>
                          UValidator.validateEmptyText('Last Name', value),
                    ),
                  ),
                ],
              ),
              SizedBox(height: USizes.spaceBtnInputFields),
              TextFormField(
                controller: controller.userName,
                decoration: InputDecoration(
                  labelText: 'Role',
                  prefixIcon: Icon(Iconsax.user),
                ),
                validator: (value) =>
                    UValidator.validateEmptyText('Username', value),
              ),
              SizedBox(height: USizes.spaceBtnInputFields),
              TextFormField(
                controller: controller.email,
                decoration: InputDecoration(
                  labelText: UText.email,
                  prefixIcon: Icon(Iconsax.direct),
                ),
                validator: (value) => UValidator.validateEmail(value),
              ),
              SizedBox(height: USizes.spaceBtnInputFields),
              TextFormField(
                controller: controller.phoneNumber,
                decoration: InputDecoration(
                  labelText: UText.phoneNo,
                  prefixIcon: Icon(Iconsax.call),
                ),
                validator: (value) => UValidator.validatePhoneNumber(value),
              ),
              SizedBox(height: USizes.spaceBtnInputFields),
              TextFormField(
                controller: controller.password,
                obscureText: controller.hidePassword,
                decoration: InputDecoration(
                  labelText: UText.password,
                  prefixIcon: const Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed: controller.togglePasswordVisibility,
                    icon: Icon(
                      controller.hidePassword ? Iconsax.eye_slash : Iconsax.eye,
                    ),
                  ),
                ),
                validator: (value) => UValidator.validatePassword(value),
              ),
              SizedBox(height: USizes.spaceBtnSections),
              //Terms and condition check box
              const UTermsAndConditions(),
              SizedBox(height: USizes.spaceBtnSections),
              // Sign up button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final user = await controller.signup();
                    if (user != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Account created successfully!'),
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text(UText.createAccount),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
