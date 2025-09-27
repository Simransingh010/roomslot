import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
import 'package:hill_quest/Customer/features/authentication/screens/verification/verification1.dart';
import 'package:hill_quest/Customer/features/authentication/screens/verification/verification2.dart';
import 'package:hill_quest/Customer/features/authentication/screens/verification/verification3.dart';
import 'package:hill_quest/Customer/features/authentication/screens/verification/widgets/verification_dot_navigation.dart';

class Verification extends StatelessWidget {
  const Verification({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerificationController());
    return Scaffold(
      body: Stack(
        children: [
          // HORIZONTAL SCROLLABLE PAGES
          Verification1(),
          // DOT NAVIGATION MOVED TO TOP RIGHT
          // Positioned(
          //   top: 40, // Adjust this value to position it vertically
          //   right: 20, // Adjust this value to position it horizontally
          //   child: VerificationDotNavigation(),
          // ), // Verification2(),
          // Verification3(),
        ],
      ),
    );
  }
}
