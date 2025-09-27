// import 'package:ecommerce_fl/common/styles/spacing_styles.dart';
// import 'package:ecommerce_fl/features/authentication/screens/login/login.dart';
// import 'package:ecommerce_fl/utils/constants/image_strings.dart';
// import 'package:ecommerce_fl/utils/constants/sizes.dart';
// import 'package:ecommerce_fl/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hill_quest/Customer/common/styles/spacing_styles.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: RSpacingStyle.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              //Image
              Image(
                image: AssetImage(RImages.staticSuccesIllustration),
              ),
               SizedBox(
                height: RSizes.spaceBtwSections,
              ),

              Text(
                RTexts.yourAccountCreatedTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),
              Text(
                RTexts.yourAccountCreatedSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),

              //BUTTONS
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(() => const LoginScreen()),
                  child: const Text("Continue"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
