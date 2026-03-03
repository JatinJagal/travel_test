import 'package:get/get.dart';
import 'package:travel_tek_task/feature/dashboard/binding/dashboard_binding.dart';
import 'package:travel_tek_task/feature/dashboard/view/dashboard_view.dart';
import 'package:travel_tek_task/feature/home/binding/home_binding.dart';
import 'package:travel_tek_task/feature/home/view/home_view.dart';
import 'package:travel_tek_task/feature/splash/binding/splash_binding.dart';
import 'package:travel_tek_task/feature/splash/view/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
