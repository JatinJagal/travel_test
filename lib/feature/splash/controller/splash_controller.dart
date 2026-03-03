import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_tek_task/core/routes/app_page.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeInOutCirc,
      ), //easeInOutExpo
    );

    // Start animation after a short delay
    Future.delayed(const Duration(seconds: 1), () {
      animationController.forward();
    });
    _navigateToNext();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }

  Future<void> _navigateToNext() async {
    // print("This is token${AppSession.getAccessToken()}");
    await Future.delayed(const Duration(seconds: 3));
    // if (AppSession.getAccessToken().isNotEmpty) {
    Get.offAllNamed(Routes.DASHBOARD);
    // } else {
    //   Get.offAllNamed(Routes.LOGIN);
    // }
  }
}
