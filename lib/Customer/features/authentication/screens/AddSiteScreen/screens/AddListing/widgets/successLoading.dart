import 'package:flutter/material.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/Seller/screens/Sites/SitesScreen.dart';
import 'package:lottie/lottie.dart';

class SuccessLoading extends StatefulWidget {
  final String screenType; // Add this parameter

  const SuccessLoading({super.key, required this.screenType});

  @override
  State<SuccessLoading> createState() => _SuccessLoadingState();
}

class _SuccessLoadingState extends State<SuccessLoading> {
  @override
  void initState() {
    super.initState();
    navigateToNextScreen();
  }

  void navigateToNextScreen() {
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => SellerBottomNavigationBar(
            selectedIndex: 1,
            initialScreenType: widget.screenType, // Pass the screen type
          ),
        ),
        (Route<dynamic> route) => false,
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