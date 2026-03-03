import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_tek_task/core/global/constants/assets.dart';
import 'package:travel_tek_task/feature/splash/controller/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Text (revealed as the image moves up)
          Center(
            child: Text(
              "Travel Tek",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          // Sliding Splash Image with Bottom Curve
          AnimatedBuilder(
            animation: controller.animation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  0,
                  -MediaQuery.of(context).size.height *
                      controller.animation.value,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  // clipper: BottomCurveClipper(),
                  child: Image.asset(
                    AppAssets.splashBg,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height);

    // Add a curve at the bottom
    var firstControlPoint = Offset(size.width / 2, size.height + 60);
    var firstEndPoint = Offset(size.width, size.height);

    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
