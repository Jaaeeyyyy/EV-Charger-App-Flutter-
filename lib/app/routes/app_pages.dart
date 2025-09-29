import 'package:get/get.dart';
import '../bindings/auth_binding.dart';
import '../bindings/station_binding.dart';
import '../presentation/pages/splash_page.dart';
import '../presentation/pages/login_page.dart';
import '../presentation/pages/signup_page.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/station_detail_page.dart';
import 'app_routes.dart';

/// Defines all the GetX pages (routes) for the application.
class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => SignupPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: StationBinding(),
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => StationDetailPage(),
      binding: StationBinding(),
    ),
  ];
}