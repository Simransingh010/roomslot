import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/verify_email.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPasswordForm extends StatelessWidget {
  const ForgetPasswordForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Form(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: RTexts.email,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: RSizes.spaceBtwInputFields,
          ),
          // TextFormField(
          //   expands: false,
          //   decoration: const InputDecoration(
          //     labelText: RTexts.username,
          //     prefixIcon: Icon(Iconsax.user_edit),
          //   ),
          // ),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.to(() => const VerifyEmailScreen()),
              child: Text(RTexts.resetPass),
            ),
          )
        ],
      ),
    );
  }
}
