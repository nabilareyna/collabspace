import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CLoginPage extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final showPassword = false.obs;
  final emailError = RxnString();
  final passwordError = RxnString();

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  Map<String, String?> validateForm() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    String? emailErr;
    String? passwordErr;

    if (email.isEmpty) {
      emailErr = "Email is required";
    } else if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      emailErr = "Invalid email format";
    }

    if (password.isEmpty) {
      passwordErr = "Password is required";
    } else if (password.length < 6) {
      passwordErr = "Password must be at least 6 characters";
    }

    emailError.value = emailErr;
    passwordError.value = passwordErr;

    return {'email': emailErr, 'password': passwordErr};
  }

  void handleLogin() {
    final errors = validateForm();
    if (errors['email'] == null && errors['password'] == null) {
      // Navigasi ke dashboard
      Get.offNamed('/dashboard');
    }
  }

  void goToRegister() {
    Get.toNamed('/register');
  }
}
