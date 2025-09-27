import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/common/styles/spacing_styles.dart';
import 'package:hill_quest/Customer/features/authentication/screens/forget_password/widgets/forget_password_header.dart';
import 'package:hill_quest/Customer/features/authentication/screens/forget_password/widgets/forget_password_form.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
        body: SingleChildScrollView(
      child: Padding(
          padding: RSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              ForgetPasswordHeader(dark: dark),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),

              //FORM
              const ForgetPasswordForm(),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),
            ],
          )),
    ));
  }
}
