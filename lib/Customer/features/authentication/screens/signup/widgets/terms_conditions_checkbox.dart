import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class TermsAndConditionCheckBox extends StatefulWidget {
  const TermsAndConditionCheckBox({
    super.key,
  });

  @override
  _TermsAndConditionCheckBoxState createState() =>
      _TermsAndConditionCheckBoxState();
}

class _TermsAndConditionCheckBoxState extends State<TermsAndConditionCheckBox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          width: 1,
          height: 24,
          child: Checkbox(
            value: isChecked,
            onChanged: (value) {
              setState(() {
                isChecked = value!;
              });
            },
          ),
        ),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "${RTexts.iAgreeTo} ",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: "${RTexts.privacyPolicy} ",
                style: Theme.of(context).textTheme.bodySmall!.apply(
                      color: dark ? RColors.white : RColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: dark ? RColors.white : RColors.primary,
                    ),
              ),
              TextSpan(
                text: " and ",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: "${RTexts.termsOfUse} ",
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                      color: dark ? RColors.white : RColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: dark ? RColors.white : RColors.primary,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
