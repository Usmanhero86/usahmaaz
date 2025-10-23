import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/validators/validator.dart';
import '../../controllers/login/login_controller.dart';
import '../forgotpassword_configuration/forgot_password.dart';
import '../signup/signup.dart';

class ULoginForm extends StatelessWidget {
  const ULoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: USizes.spaceBtnSections),
        child: Column(
          children: [
            //Email
            TextFormField(
              controller: controller.email,
              decoration: InputDecoration(
                prefix: Icon(Iconsax.direct_right),
                labelText: UText.email,
              ),
              validator: (value) => UValidator.validateEmail(value),
            ),

            SizedBox(height: USizes.spaceBtnInputFields),

            Obx(
              () => TextFormField(
                controller: controller.password,
                obscureText: controller.hidePassword.value,
                decoration: InputDecoration(
                  labelText: UText.password,
                  prefixIcon: Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed:
                        () =>
                            controller.hidePassword.value =
                                !controller.hidePassword.value,
                    icon: Icon(
                      controller.hidePassword.value
                          ? Iconsax.eye_slash
                          : Iconsax.eye,
                    ),
                  ),
                ),
                validator: (value) => UValidator.validatePassword(value),
              ),
            ),

            SizedBox(height: USizes.spaceBtnInputFields / 2),

            //remember me and forget password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //remember me
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: (value)=>controller.rememberMe.value =!controller.rememberMe.value,
                      ),
                    ),
                    Text(UText.rememberMe),
                  ],
                ),
                //forget password
                TextButton(
                  onPressed: () => Get.to(() => ForgotPassword()),
                  child: Text(UText.forgotPassword),
                ),
              ],
            ),

            SizedBox(height: USizes.spaceBtnSections),

            //SIGN IN BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.emailAndPasswordSignIn,
                child: Text(UText.signIn),
              ),
            ),

            SizedBox(height: USizes.spaceBtnItems),

            //ACCOUNT BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.to(() => Signup()),
                child: Text(UText.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
