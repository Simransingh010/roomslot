import 'package:flutter/material.dart';
import 'package:hill_quest/Seller/screens/Sites/SitesScreen.dart';
import 'package:lottie/lottie.dart';

class LedSuccessLoading extends StatefulWidget {
  const LedSuccessLoading({super.key});

  @override
  State<LedSuccessLoading> createState() => _LedSuccessLoadingState();
}

class _LedSuccessLoadingState extends State<LedSuccessLoading> {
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
                // initialTabIndex: 1,

                ),
            settings: RouteSettings(
                arguments:
                    1)), // Replace NextScreen() with the widget for your next screen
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
