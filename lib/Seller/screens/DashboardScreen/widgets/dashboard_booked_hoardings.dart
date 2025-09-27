import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class BookedHoardingScreen extends StatelessWidget {
  const BookedHoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hoardings',
          style: TextStyle(fontSize: RSizes.lg),
        ),
      ),
      // body: HoardingList2(siteData: SiteData.siteData),
    );
  }
}
