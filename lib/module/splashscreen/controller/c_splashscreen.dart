import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CSplashscreen extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> bounceAnimation;

  @override
  void onInit() {
    super.onInit();

    // Setup animation
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    bounceAnimation = Tween<double>(begin: 0, end: -20).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    // Auto navigate after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed('/login'); // navigasi ke halaman login
    });
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}