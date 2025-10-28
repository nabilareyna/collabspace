import 'package:collab_space/module/login/controller/c_login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends GetView<CLoginPage> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(12)),
                  child: SvgPicture.asset("assets/logo_black.svg", fit: BoxFit.scaleDown),
                ),
                const SizedBox(width: 12),
                Text("CollabSpace", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF111827))),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 8),
                  Text("Sign in to manage your projects and collaborate with your team", style: GoogleFonts.poppins(fontSize: 15, color: Color(0xFF6B7280))),
                  const SizedBox(height: 32),

                  // Email field
                  Text("Email Address", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
                  const SizedBox(height: 8),
                  Obx(
                    () => TextField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "you@example.com",
                        errorText: controller.emailError.value,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: controller.emailError.value != null ? Colors.red : const Color(0xFF4F46E5)),
                        ),
                      ),
                      onChanged: (_) => controller.emailError.value = null,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Password field
                  Text("Password", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
                  const SizedBox(height: 8),
                  Obx(
                    () => TextField(
                      controller: controller.passwordController,
                      obscureText: !controller.showPassword.value,
                      decoration: InputDecoration(
                        hintText: "••••••••",
                        errorText: controller.passwordError.value,
                        suffixIcon: IconButton(
                          icon: Icon(controller.showPassword.value ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF6B7280), size: 20),
                          onPressed: controller.togglePasswordVisibility,
                        ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: controller.passwordError.value != null ? Colors.red : const Color(0xFF4F46E5)),
                        ),
                      ),
                      onChanged: (_) => controller.passwordError.value = null,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Sign In button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: controller.handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text("Sign In", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Register link
                  Center(
                    child: TextButton(
                      onPressed: controller.goToRegister,
                      child: Text.rich(
                        TextSpan(
                          text: "Don't have an account? ",
                          style: GoogleFonts.poppins(color: Color(0xFF6B7280)),
                          children: [TextSpan(text: "Create one", style: GoogleFonts.poppins(color: Color(0xFF4F46E5), fontWeight: FontWeight.w600))],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
