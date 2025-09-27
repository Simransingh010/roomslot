// import 'package:ecommerce_fl/utils/constants/colors.dart';
// import 'package:ecommerce_fl/utils/constants/image_strings.dart';
// import 'package:ecommerce_fl/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
              border: Border.all(color: RColors.grey),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {},
              icon: Image(
                width: RSizes.iconMd,
                height: RSizes.iconMd,
                image: AssetImage(RImages.google),
              )),
        ),
 SizedBox(
          width: RSizes.spaceBtwItems,
        ),
        Container(
          decoration: BoxDecoration(
              border: Border.all(color: RColors.grey),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {},
              icon: Image(
                width: RSizes.iconMd,
                height: RSizes.iconMd,
                image: AssetImage(RImages.facebook),
              )),
        ),
      ],
    );
  }
}
