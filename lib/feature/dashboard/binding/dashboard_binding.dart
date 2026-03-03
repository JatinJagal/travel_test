import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:travel_tek_task/feature/dashboard/controller/dashboard_controller.dart';
import 'package:travel_tek_task/feature/home/controller/home_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DashboardController());
    Get.put(HomeController());
    // Get.put(CartController());
    // Get.put(ProfileController());
    // Get.put(ProfileController());
  }
}
