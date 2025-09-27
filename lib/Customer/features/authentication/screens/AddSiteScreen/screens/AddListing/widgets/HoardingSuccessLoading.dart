import 'package:flutter/material.dart';
import 'package:hill_quest/Seller/screens/Sites/SitesScreen.dart';
import 'package:lottie/lottie.dart';

class HoardingSuccessLoading extends StatefulWidget {
  const HoardingSuccessLoading({super.key});

  @override
  State<HoardingSuccessLoading> createState() => _HoardingSuccessLoadingState();
}

class _HoardingSuccessLoadingState extends State<HoardingSuccessLoading> {
  @override
  void initState() {
    super.initState();
    // Call your navigation function here
    navigateToNextScreen();
  }

  void navigateToNextScreen() {
    // Use Navigator to push the next screen onto the navigation stack
    Future.delayed(Duration(seconds: 2), () {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => SiteScreen(
                  initialScreenType: 'Hoarding',
                )), // Replace NextScreen() with the widget for your next screen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/gif/success.json', // Replace with your Lottie animation file
            // width: 200,
            // height: 200,
            fit: BoxFit.cover,
          ),
          // SizedBox(height: 20),
          // Text(
          //   'Payment Successful!',
          //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          // ),
        ],
      ),
    );
  }
}
