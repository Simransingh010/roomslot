// import 'package:ecommerce_fl/utils/theme/custom_themes/appbar_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/bottom_sheet_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/checkbox_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/chip_Theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/elevated_button_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/outlined_button_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/text_field_theme.dart';
// import 'package:ecommerce_fl/utils/theme/custom_themes/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/theme/custom_themes/appbar_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/chip_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/outlined_button_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/text_field_theme.dart';
import 'package:hill_quest/utils/theme/custom_themes/text_theme.dart';

class RAppTheme {
  RAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Lato',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    cardColor: Colors.white,
    textTheme: RTextTheme.lightTextTheme,
    elevatedButtonTheme: RElevatedButtonTheme.lightElevatedButtonTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    inputDecorationTheme: RTextFormFieldTheme.lightInputDecorationTheme,
    outlinedButtonTheme: ROutlineButtonTheme.lightOutlineButtonTheme,
    checkboxTheme: RCheckboxTheme.lightCheckBoxTheme,
    bottomSheetTheme: RBottonSheetTheme.lightBottomSheetTheme,
    chipTheme: RChipTheme.lightChipTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    cardColor: Colors.black,
    scaffoldBackgroundColor: Colors.black,
    textTheme: RTextTheme.darkTextTheme,
    elevatedButtonTheme: RElevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    inputDecorationTheme: RTextFormFieldTheme.darkInputDecorationTheme,
    outlinedButtonTheme: ROutlineButtonTheme.darkOutlineButtonTheme,
    checkboxTheme: RCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: RBottonSheetTheme.darkBottomSheetTheme,
    chipTheme: RChipTheme.darkChipTheme,
  );
}
