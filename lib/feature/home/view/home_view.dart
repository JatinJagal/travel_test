import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:travel_tek_task/core/global/constants/assets.dart';
import 'package:travel_tek_task/feature/home/controller/home_controller.dart';
import 'package:travel_tek_task/feature/home/widgets/category_item.dart';
import 'package:travel_tek_task/feature/home/widgets/flash_deal_card.dart';
import 'package:travel_tek_task/feature/home/widgets/home_search_form.dart';
import 'package:travel_tek_task/feature/home/widgets/horizontal_travel_card.dart';
import 'package:travel_tek_task/feature/home/widgets/section_header.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buidlHeaderBg(),
            // Header with BG and Categories
            _buildHeader(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            "The Club select",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                          Divider(
                            thickness: 1.0,
                            height: 1.0,
                            color: Colors.purpleAccent,
                          ),
                        ],
                      ),
                      SizedBox(width: 10),
                      Text("The Club hotel"),
                    ],
                  ),
                  SizedBox(height: 16),

                  // Recent Search Section
                  const SectionHeader(title: "Recent Search"),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildRecentSearchItem(
                        "HOTELS",
                        "Dubai",
                        "12 Aug - 23 Aug",
                        "1 Room - 2 travellers",
                      ),
                      const SizedBox(width: 16),
                      _buildRecentSearchItem(
                        "FLIGHTS",
                        "Dubai.. to Delhi (DEL)",
                        "12 Aug - 23 Aug",
                        "2 travellers",
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Hot & Trending Section
                  const SectionHeader(
                    title: "Hot & Trending",
                    subtitle:
                        "We bring exclusive offers for The Club members, daily.",
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        HorizontalTravelCard(
                          image: AppAssets.hotTrand,
                          title: "Bali Seascape Beach Club-Rental",
                          location: "Candidasa, Indonesia",
                          rating: 4.5,
                          date: "Starts 2nd Nov 2025",
                        ),
                        HorizontalTravelCard(
                          image: AppAssets.hotTrand,
                          title: "Bali Seascape Beach Club-Rental",
                          location: "Candidasa, Indonesia",
                          rating: 4.5,
                          date: "Starts 2nd Nov 2025",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Life Experience Section
                  const SectionHeader(
                    title: "Life Experience®",
                    subtitle: "Discover the magic of a Life Experience.",
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        HorizontalTravelCard(
                          image: AppAssets.yartImage,
                          title: "Mediterranean Cruise Experience",
                          location: "6 Days 7 Nights",
                          price: "\$699",
                          rating: 4.8,
                          date: "Starts 2nd Nov 2025",
                        ),
                        HorizontalTravelCard(
                          image: AppAssets.yartImage,
                          title: "Mediterranean Cruise Experience",
                          location: "6 Days 7 Nights",
                          price: "\$699",
                          rating: 4.8,
                          date: "Starts 2nd Nov 2025",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  Center(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4F46E5),
                        side: BorderSide(color: Colors.grey.shade200),
                        minimumSize: const Size(double.infinity, 45),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Explore more"),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),

            // Flash Deals Section (Full Width Dark Background)
            _buildFlashDealsSection(),

            // Padding(
            //   padding: const EdgeInsets.all(16),
            //   child: Column(
            //     children: [
            //       const SizedBox(height: 16),
            //       Image.asset(
            //         AppAssets.visaAd,
            //         width: double.infinity,
            //         fit: BoxFit.contain,
            //       ),
            //       const SizedBox(height: 16),
            //       const SizedBox(height: 100), // Bottom padding for navigation
            //     ],
            //   ),
            // ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(left: 16, right: 16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(75, 99, 123, 126),
                borderRadius: BorderRadius.circular(12),
              ),
              height: 80,
              padding: EdgeInsets.all(10),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/icons/holidayic.png"),
                  Text(
                    "Apply for your \nTravel Visa today",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    height: 40,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),

                      color: Colors.deepPurple,
                    ),
                    child: Center(
                      child: Text(
                        "Get Started",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            _buildESimBanner(),

            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buidlHeaderBg() {
    return SizedBox(
      width: double.infinity,

      child: SvgPicture.asset(
        fit: BoxFit.fitWidth,
        width: double.infinity,
        height: 100,
        'assets/icons/header.svg',
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        // Background Image with Gradient Mask or similar
        Container(
          height: 250,
          width: double.infinity,
          decoration: const BoxDecoration(
            // image: DecorationImage(
            //   image: AssetImage(AppAssets.headerBg),
            //   fit: BoxFit.cover,
            // ),
          ),
          child: Container(decoration: BoxDecoration()),
        ),

        Column(
          children: [
            const SizedBox(height: 20),
            // Category Selection
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(
                  () => Row(
                    children: [
                      CategoryItem(
                        // icon: AppAssets.hotelIcon,
                        icon: 'assets/icons/hotels.svg',
                        label: "Hotels",
                        isSelected: controller.selectedCategory.value == 0,
                        onTap: () => controller.updateCategory(0),
                      ),
                      CategoryItem(
                        icon: AppAssets.flightIcon,
                        label: "Flights",
                        isSelected: controller.selectedCategory.value == 1,
                        onTap: () => controller.updateCategory(1),
                      ),
                      CategoryItem(
                        icon: AppAssets.mapIcon,
                        label: "Life \n Experience",
                        isSelected: controller.selectedCategory.value == 2,
                        onTap: () => controller.updateCategory(2),
                      ),
                      CategoryItem(
                        icon: AppAssets.taxiIcon,
                        label: "Cars",
                        isSelected: controller.selectedCategory.value == 3,
                        onTap: () => controller.updateCategory(3),
                      ),
                      CategoryItem(
                        icon: AppAssets.cruiseImage,
                        label: "Cruises",
                        isSelected: controller.selectedCategory.value == 4,
                        onTap: () => controller.updateCategory(4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Search Form
            HomeSearchForm(),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentSearchItem(
    String tag,
    String title,
    String date,
    String details,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tag,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              date,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
            Text(
              details,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlashDealsSection() {
    return Container(
      margin: EdgeInsets.only(left: 14, right: 14),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A),
        borderRadius: BorderRadius.all(Radius.circular(12)),
        image: DecorationImage(
          image: AssetImage(AppAssets.flashDealsBg),
          fit: BoxFit.cover,
          opacity: 0.1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Flash Deals",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Every day, we bring you 3 world-class unbeatable hotel offers!",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            child: Row(
              children: [
                FlashDealCard(
                  image: AppAssets.hotelBg,
                  title: "Millennium Plaza Downtown Hotel, Dubai",
                  location: "Dubai, United Arab Emirates",
                  dateRange: "01/09/2025 to 01/10/2025",
                  rating: 4.5,
                ),
                FlashDealCard(
                  image: AppAssets.hotelBg,
                  title: "Millennium Plaza Downtown Hotel, Dubai",
                  location: "Dubai, United Arab Emirates",
                  dateRange: "01/09/2025 to 01/10/2025",
                  rating: 4.5,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildESimBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: EdgeInsets.only(left: 16, right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE2F0D9).withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "GET YOUR",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "eSIM",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.sim_card_outlined, size: 80, color: Colors.green),
        ],
      ),
    );
  }
}
