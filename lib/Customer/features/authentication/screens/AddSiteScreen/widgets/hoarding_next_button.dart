import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/HoardingAddListing.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/addListing.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:iconsax/iconsax.dart';

class UploadHoardingNextButton extends StatelessWidget {
  final String itemId;
  final String itemType;

  const UploadHoardingNextButton({
    Key? key,
    required this.itemId,
    required this.itemType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(16),
          shape: CircleBorder(),
          backgroundColor: RColors.primary,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HoardingAddListing(
                itemId: int.parse(itemId),
                itemType: itemType,
              ),
            ),
          );
        },
        child: const Icon(Iconsax.arrow_right_3, size: 32),
      ),
    );
  }
}