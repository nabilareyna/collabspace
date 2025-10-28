import 'package:collab_space/module/splashscreen/controller/c_splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class Splashscreen extends GetView<CSplashscreen> {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF000000),Color(0xFF4A50D9), Color(0xFF5b63f5), Color(0xFF7b89ff), Color(0xFFC4B5FD), Color(0xFFFFFFFF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: controller.bounceAnimation,
                builder: (context, child) {
                  return Transform.translate(offset: Offset(0, controller.bounceAnimation.value), child: child);
                },
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 16, offset: Offset(0, 6))],
                  ),
                  child: SvgPicture.asset(
                    'assets/logo_white.svg',
                    width: 48,
                    height: 48,
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text("CollabSpace", style: GoogleFonts.poppins(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text("Collaborate, Manage, Succeed", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}
