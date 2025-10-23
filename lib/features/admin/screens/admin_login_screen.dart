import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_auth_controller.dart';

class AdminLoginScreen extends StatelessWidget {
  AdminLoginScreen({super.key});
  final AdminAuthController authController = Get.put(AdminAuthController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 400),
          padding: EdgeInsets.all(24),
          child: Card(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.admin_panel_settings, size: 64, color: Colors.blue),
                  SizedBox(height: 16),
                  Text('Admin Login', style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 24),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 24),
                  Obx(() => authController.isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                    onPressed: () async {
                      final success = await authController.adminLogin(
                        emailController.text.trim(),
                        passwordController.text.trim(),
                      );
                      if (success) {
                        Get.offAllNamed('/admin-dashboard');
                      } else {
                        Get.snackbar('Error', 'Invalid credentials');
                      }
                    },
                    child: Text('Login as Admin'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                    ),
                  )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}