import 'package:collab_space/data/models/project.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CDashboardPage extends GetxController {
  // reactive list of projects
  final projects = <Project>[].obs;

  // UI state
  final searchQuery = ''.obs;
  RxInt pageIndex = 0.obs;
  void changePage(int i) async {
    switch (i) {
      case 1:
        Get.offNamed('/task');
        break;
      case 2:
        Get.offNamed('/profile');
        break;
      default:
        pageIndex.value = i;
        Get.offNamed('/dashboard');
    }
  }

  // filtered view computed
  RxList<Project> get filteredProjects => (projects.where((p) => p.name.toLowerCase().contains(searchQuery.value.toLowerCase()))).toList().obs;

  @override
  void onInit() {
    super.onInit();
    // initialize mock data
    projects.assignAll([
      Project(
        id: 1,
        name: 'Website Redesign',
        description: 'Modernize company website',
        progress: 65,
        members: 4,
        gradientColors: [Color(0xFF5B63F5), Color(0xFF7B89FF), Color(0xFFA78BFA)],
        icon: '🎨',
        tasks: 12,
      ),
      Project(
        id: 2,
        name: 'Mobile App',
        description: 'Build iOS & Android app',
        progress: 40,
        members: 5,
        gradientColors: [Color(0xFF06B6D4), Color(0xFF22D3EE), Color(0xFF5B63F5)],
        icon: '📱',
        tasks: 18,
      ),
      Project(
        id: 3,
        name: 'API Integration',
        description: 'Connect third-party APIs',
        progress: 85,
        members: 3,
        gradientColors: [Color(0xFF10B981), Color(0xFF34D399), Color(0xFF6EE7B7)],
        icon: '⚙️',
        tasks: 8,
      ),
    ]);
  }
}
