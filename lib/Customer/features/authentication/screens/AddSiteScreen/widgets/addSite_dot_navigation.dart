// import 'package:ecommerce_fl/features/authentication/controllers.onboarding/onboarding_controller.dart';
// import 'package:ecommerce_fl/utils/constants/colors.dart';
// import 'package:ecommerce_fl/utils/constants/sizes.dart';
// import 'package:ecommerce_fl/utils/device/device_utility.dart';
// import 'package:ecommerce_fl/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/device/device_utility.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class VerificationDotNavigation extends StatelessWidget {
  const VerificationDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = VerificationController.instance;
    final dark = RHelperFunctions.isDarkMode(context);

    return Positioned(
        bottom: RDeviceUtils.getBottomNavigationBarHeight() + 10,
        left: RSizes.defaultSpace,
        child: SmoothPageIndicator(
          controller: controller.pageController,
          count: 3,
          onDotClicked: controller.dotNavigationClick,
          effect: ExpandingDotsEffect(
              activeDotColor: dark ? RColors.light : RColors.primary,
              dotHeight: 6),
        ));
  }
}
