// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';
//
//
// class AuthController extends GetxController {
//   var isLoggedIn = false.obs;
//   var isLoading = false.obs;
//   var user = User().obs;
//
//   Future<void> login(String email, String password) async {
//     isLoading(true);
//     await Future.delayed(Duration(seconds: 2)); // Simulate API call
//
//     // Replace with actual authentication logic
//
//     if (email.isNotEmpty && password.isNotEmpty) {
//       isLoggedIn(true);
//       user.value = User(email: email);
//       Get.offNamed('/home');
//     } else {
//       Get.snackbar('Error', 'Invalid credentials');
//     }
//     isLoading(false);
//   }
//
//   Future<void> register(String email, String password, String name) async {
//     isLoading(true);
//     await Future.delayed(Duration(seconds: 2)); // Simulate API call
//
//     // Replace with actual registration logic
//     if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty) {
//       isLoggedIn(true);
//       user.value = User(email: email, name: name);
//       Get.offNamed('/home');
//     } else {
//       Get.snackbar('Error', 'Please fill all fields');
//     }
//     isLoading(false);
//   }
//
//   void logout() {
//     isLoggedIn(false);
//     user.value = User();
//     Get.offNamed('/login');
//   }
// }
