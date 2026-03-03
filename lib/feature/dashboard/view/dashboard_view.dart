import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:travel_tek_task/core/global/constants/app_colors.dart';
import 'package:travel_tek_task/core/global/constants/assets.dart';
import 'package:travel_tek_task/core/utils/common_widgets/common_dialogbox.dart';
import 'package:travel_tek_task/feature/dashboard/controller/dashboard_controller.dart';
import 'package:travel_tek_task/feature/home/view/home_view.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        CommonDialogbox.show(
          context: context,
          title: 'Exit',
          message: 'Are you sure you want to Exit?',
          positiveText: 'Exit',
          negativeText: 'Cancel',
          onNegative: () {
            // Close the dialog
            Navigator.of(context).pop();
          },
          icon: Icons.exit_to_app_rounded,
          iconColor: AppColors.primary,
          onPositive: () {
            SystemNavigator.pop();
          },
        );
      },
      child: Scaffold(
        body: Obx(
          () => IndexedStack(
            index: controller.selectedIndex.value,
            children: [
              HomeView(),
              Container(
                color: Colors.white,
                child: const Center(child: Text("My Trips")),
              ),
              Container(
                color: Colors.white,
                child: const Center(child: Text("Add")),
              ),
              Container(
                color: Colors.white,
                child: const Center(child: Text("Wishlist")),
              ),
              Container(
                color: Colors.white,
                child: const Center(child: Text("Account")),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            // White background container for the bar
            Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(0, AppAssets.home, "Home"),
                    _buildNavItem(1, AppAssets.myTrips, "My Trips"),
                    const SizedBox(width: 60), // Space for the center button
                    _buildNavItem(3, AppAssets.wishlist, "Wishlist"),
                    _buildNavItem(4, AppAssets.account, "Account"),
                  ],
                ),
              ),
            ),

            // Floating Center Button
            Positioned(
              top: -30,
              child: GestureDetector(
                onTap: () => controller.updateIndex(2),
                child: Container(
                  width: 65,
                  height: 65,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8B5CF6).withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 2,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF22D3EE), Color(0xFF8B5CF6)],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    bool isSelected = controller.selectedIndex.value == index;
    Color color = isSelected
        ? const Color(0xFF4F46E5)
        : const Color(0xFF64748B);

    return InkWell(
      onTap: () => controller.updateIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
