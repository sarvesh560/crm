import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/extensions.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Initialize screen util

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(24),
            ),
            child: Container(
              width: ScreenUtilHelper.width(320),
              padding: EdgeInsets.all(ScreenUtilHelper.width(28)),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(20)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.3),
                    blurRadius: ScreenUtilHelper.radius(18),
                    offset: Offset(0, ScreenUtilHelper.height(8)),
                  ),
                ],
              ),
              child: Obx(() => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "🎉 Welcome Back",
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(30),
                        fontWeight: FontWeight.bold,
                        foreground: Paint()
                          ..shader = const LinearGradient(
                            colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                          ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
                      ),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(30)),

                  Text(
                    "Username",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: ScreenUtilHelper.fontSize(15),
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(6)),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your username",
                      filled: true,
                      fillColor: Colors.purple[50],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(14)),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.person_outline, color: Colors.deepPurple),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: ScreenUtilHelper.width(16),
                        vertical: ScreenUtilHelper.height(14),
                      ),
                    ),
                  ),

                  SizedBox(height: ScreenUtilHelper.height(20)),
                  Text(
                    "Password",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: ScreenUtilHelper.fontSize(15),
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(6)),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                      filled: true,
                      fillColor: Colors.purple[50],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(14)),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.lock_outline, color: Colors.deepPurple),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: ScreenUtilHelper.width(16),
                        vertical: ScreenUtilHelper.height(14),
                      ),
                    ),
                  ),

                  SizedBox(height: ScreenUtilHelper.height(10)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // TODO: Forgot password action
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.fontSize(14),
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: ScreenUtilHelper.height(20)),
                  authController.isLoading.value
                      ? const Center(child: CircularProgressIndicator(color: Colors.deepPurple))
                      : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: ScreenUtilHelper.height(16),
                        ),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(14)),
                        ),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                      ),
                      onPressed: () {
                        authController.signIn(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                          ),
                          borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(14)),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                            vertical: ScreenUtilHelper.height(14),
                          ),
                          child: Text(
                            "SIGN IN",
                            style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(16),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )),
            ),
          ),
        ),
      ),
    );
  }
}
