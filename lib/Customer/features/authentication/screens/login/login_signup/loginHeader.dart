// import 'package:ecommerce_fl/utils/constants/image_strings.dart';
// import 'package:ecommerce_fl/utils/constants/sizes.dart';
// import 'package:ecommerce_fl/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppBar(
          toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        ),
        // Image(
        //   height: 150,
        //   image:AssetImage(dark?RImages.darkAppLogo:RImages.lightAppLogo)
        // ),
        Center(
          child: Text(
            RTexts.loginTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      SizedBox(
          height: RSizes.sm,
        ),
        Center(
          child: Text(
            RTexts.loginSubTitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
