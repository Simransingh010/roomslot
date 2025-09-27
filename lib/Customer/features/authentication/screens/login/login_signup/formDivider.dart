// import 'package:ecommerce_fl/utils/constants/colors.dart';
// import 'package:ecommerce_fl/utils/constants/text_strings.dart';
// import 'package:ecommerce_fl/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class FormDivider extends StatelessWidget {
  const FormDivider({
    super.key,
    required this.dividerText,
  });
  final dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
            child: Divider(
          color: dark ? RColors.darkGrey : RColors.grey,
          thickness: 0.5,
          indent: 60,
          endIndent: 5,
        )),
        Text(
          dividerText,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Flexible(
            child: Divider(
          color: dark ? RColors.darkGrey : RColors.grey,
          thickness: 0.5,
          indent: 8,
          endIndent: 45,
        ))
      ],
    );
  }
}
