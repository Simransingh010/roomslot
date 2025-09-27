import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:iconsax/iconsax.dart';

class AddsiteNextButton extends StatefulWidget {
  final WidgetBuilder nextWidgetBuilder; // Define nextWidgetBuilder

  const AddsiteNextButton({
    super.key,
    required this.nextWidgetBuilder,
  });

  @override
  State<AddsiteNextButton> createState() => _AddsiteNextButtonState();
}

class _AddsiteNextButtonState extends State<AddsiteNextButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: CircleBorder(),
        backgroundColor: RColors.primary,
      ),
      onPressed: () {
        // Navigate to the second screen when the button is pressed
        Navigator.of(context).push(
          MaterialPageRoute(builder: widget.nextWidgetBuilder),
        );
      },
      child: const Icon(Iconsax.arrow_right_3),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/addListing.dart';
// import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddSalientFeatures/AddSalientFeatures.dart';
// import 'package:hill_quest/utils/constants/colors.dart';

// import 'package:iconsax/iconsax.dart';

// class AddsiteNextButton extends StatefulWidget {
//   const AddsiteNextButton({
//     super.key,
//     required this.nextWidgetBuilder,
//   });

//   @override
//   State<AddsiteNextButton> createState() => _AddsiteNextButtonState();
// }

// class _AddsiteNextButtonState extends State<AddsiteNextButton> {
// late Function(BuildContext) nextWidgetBuilder;
//   @override
//   Widget build(BuildContext context) {
//     // final dark=RHelperFunctions.isDarkMode(context);

//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//           shape: CircleBorder(), backgroundColor: RColors.primary),
//       onPressed: () {
//         // Navigate to the second screen when the button is pressed
//             Navigator.of(context).push(
//               MaterialPageRoute(builder: (context) => nextWidgetBuilder(context)),
//             );
//       },
//       child: const Icon(Iconsax.arrow_right_3),
//     );
//   }
// }
