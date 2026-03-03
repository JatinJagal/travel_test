import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_tek_task/core/utils/common_widgets/custom_textfield.dart';
import 'package:travel_tek_task/feature/home/controller/home_controller.dart';

class HomeSearchForm extends GetView<HomeController> {
  const HomeSearchForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          CustomTextfield(
            controller: controller.destinationController,
            // labelText: "Destination",
            hintText: "Enter destination",
            prefixIcon: Icon(
              Icons.location_on_outlined,
              color: Colors.grey.shade600,
              size: 28,
            ),
            // border: InputBorder.none,
            // enabledBorder: InputBorder.none,
            // focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
          SizedBox(height: 8),
          CustomTextfield(
            controller: controller.dateController,
            // labelText: "Date",
            hintText: "Select date",
            prefixIcon: Icon(
              Icons.calendar_month_outlined,
              color: Colors.grey.shade600,
              size: 28,
            ),
            // border: InputBorder.none,
            // enabledBorder: InputBorder.none,
            // focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
          SizedBox(height: 8),
          CustomTextfield(
            controller: controller.travelersController,
            // labelText: "Travelers",
            hintText: "Select travelers",
            prefixIcon: Icon(
              Icons.person_outline,
              color: Colors.grey.shade600,
              size: 28,
            ),

            // border: InputBorder.none,
            // enabledBorder: InputBorder.none,
            // focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Color(0xFF22D3EE), Color(0xFF8B5CF6)],
              ),
            ),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Search",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
