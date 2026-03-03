import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedCategory = 0.obs;

  final destinationController = TextEditingController(
    text: "Dubai, United Arab Emirates",
  );
  final dateController = TextEditingController(text: "1 July - 3 July");
  final travelersController = TextEditingController(
    text: "2 Travelers - 1 room",
  );

  void updateCategory(int index) {
    selectedCategory.value = index;
  }

  @override
  void onClose() {
    destinationController.dispose();
    dateController.dispose();
    travelersController.dispose();
    super.onClose();
  }
}
