import 'package:collab_space/module/dashboard/controller/c_dashboard_page.dart';
import 'package:collab_space/module/dashboard/ui/dashboard_page.dart';
import 'package:collab_space/module/login/ui/login_page.dart';
import 'package:collab_space/module/login/controller/c_login_page.dart';
import 'package:collab_space/module/splashscreen/controller/c_splashscreen.dart';
import 'package:collab_space/module/splashscreen/ui/splashscreen.dart';
import 'package:collab_space/routes/app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const Splashscreen(),
      binding: BindingsBuilder(() {
        Get.put(CSplashscreen());
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: BindingsBuilder(() {
        Get.put(CLoginPage());
      }),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardPage(),
      binding: BindingsBuilder(() {
        Get.put(CDashboardPage());
      }),
    ),
  ];
}
