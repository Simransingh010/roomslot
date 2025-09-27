import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/device/device_utility.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class VerificationNextButton extends StatelessWidget {
  const VerificationNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Positioned(
        right: RSizes.defaultSpace,
        bottom: RDeviceUtils.getBottomNavigationBarHeight(),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              backgroundColor: dark ? RColors.primary : RColors.primary),
          onPressed: () => VerificationController.instance.nextPage(),
          child: Icon(Iconsax.arrow_right_3),
        ));
  }
}
