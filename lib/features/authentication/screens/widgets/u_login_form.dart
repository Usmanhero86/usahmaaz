import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/validators/validator.dart';
import '../../../../providers/login_provider.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/popups/lottie_pre_loader.dart';
import '../../../../common/widget/loaders/loaders.dart';
import '../forgotpassword_configuration/forgot_password.dart';
import '../signup/signup.dart';

class ULoginForm extends StatelessWidget {
  const ULoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(
      builder: (context, provider, child) {
        return Form(
          key: provider.loginFormKey,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: USizes.spaceBtnSections),
            child: Column(
              children: [
                //Email
                TextFormField(
                  controller: provider.email,
                  decoration: InputDecoration(
                    prefix: Icon(Iconsax.direct_right),
                    labelText: UText.email,
                  ),
                  validator: (value) => UValidator.validateEmail(value),
                ),

                SizedBox(height: USizes.spaceBtnInputFields),

                TextFormField(
                  controller: provider.password,
                  obscureText: provider.hidePassword,
                  decoration: InputDecoration(
                    labelText: UText.password,
                    prefixIcon: Icon(Iconsax.password_check),
                    suffixIcon: IconButton(
                      onPressed: () {
                        context
                            .read<LoginProvider>()
                            .togglePasswordVisibility();
                      },
                      icon: Icon(
                        provider.hidePassword ? Iconsax.eye_slash : Iconsax.eye,
                      ),
                    ),
                  ),
                  validator: (value) => UValidator.validatePassword(value),
                ),

                SizedBox(height: USizes.spaceBtnInputFields / 2),

                //remember me and forget password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //remember me
                    Row(
                      children: [
                        Checkbox(
                          value: provider.rememberMe,
                          onChanged: (value) {
                            context.read<LoginProvider>().toggleRememberMe(
                              value ?? false,
                            );
                          },
                        ),
                        Text(UText.rememberMe),
                      ],
                    ),
                    //forget password
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ForgotPassword()),
                        );
                      },
                      child: Text(UText.forgotPassword),
                    ),
                  ],
                ),

                SizedBox(height: USizes.spaceBtnSections),

                //SIGN IN BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LottiePreLoader()),
                        );

                        final userData = await context
                            .read<LoginProvider>()
                            .emailAndPasswordSignIn();

                        if (!context.mounted) return;

                        Navigator.pop(context); // Close loader

                        if (userData != null) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => NavigationMenu()),
                            (_) => false,
                          );
                          Loaders.successSnackBar(
                            context,
                            title: "Success!",
                            message: "Welcome back!",
                          );
                        } else {
                          Loaders.errorSnackBar(
                            context,
                            title: "Login Failed",
                            message: "Invalid credentials",
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          Navigator.pop(context); // Close loader
                          Loaders.errorSnackBar(
                            context,
                            title: "Login Failed",
                            message: e.toString().replaceAll('Exception: ', ''),
                          );
                        }
                      }
                    },
                    child: Text(UText.signIn),
                  ),
                ),

                SizedBox(height: USizes.spaceBtnItems),

                //ACCOUNT BUTTON
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Signup()),
                      );
                    },
                    child: Text(UText.createAccount),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
