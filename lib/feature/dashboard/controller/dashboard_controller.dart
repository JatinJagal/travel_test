import 'package:get/get.dart';

class DashboardController extends GetxController {
  var selectedIndex = 0.obs;

  // Indices: 0: Home, 1: My Trips, 2: Add (Center), 3: Wishlist, 4: Account
  void updateIndex(int index) {
    selectedIndex.value = index;
  }
}
