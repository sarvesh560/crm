import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isLoggedIn = false.obs;

  final String _hardcodedEmail = 'admin@example.com';
  final String _hardcodedPassword = 'admin123';

  final List<String> allowedAdminEmails = [
    'admin@example.com',
    'admin@kitkat.com',
  ];

  Future<void> signIn(String email, String password) async {
    isLoading.value = true;

    const hardcodedEmail = 'admin@kitkat.com';
    const hardcodedPassword = 'kitkat123';

    await Future.delayed(Duration(milliseconds: 500));

    if (email.toLowerCase() == hardcodedEmail && password == hardcodedPassword) {
      Get.snackbar("Login Success", "Welcome Admin");
      Get.offAllNamed('/dashboard');
    } else {
      Get.snackbar("Login Failed", "Invalid credentials");
    }

    isLoading.value = false;
  }

  Future<void> logout() async {
    Get.offAllNamed('/login');
    Get.snackbar("Logged Out", "You have been logged out.");
  }
}
