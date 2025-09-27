import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class UserInfoTextField extends StatelessWidget {
  const UserInfoTextField(
      {Key? key,
      required this.controller,
      required this.trailingIcon,
      required this.leadingIcon,
      required this.labelTextName})
      : super(key: key);

  final TextEditingController controller;
  final IconData trailingIcon;
  final IconData leadingIcon;
  final String labelTextName;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final screenSize = MediaQuery.of(context).size;

    return Container(
      height: screenSize.height * 0.1, // 10% of screen height
      width: screenSize.width * 0.9, // 90% of screen width
      padding: EdgeInsets.symmetric(
        horizontal: screenSize.width * 0.04,
        vertical: screenSize.height * 0.01,
      ),
      margin: EdgeInsets.symmetric(
        horizontal: screenSize.width * 0.04,
        vertical: screenSize.height * 0.005,
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontSize: RSizes.md + 1,
          color: textColor,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: labelTextName,
          labelStyle: TextStyle(color: textColor),
          suffixIcon: Icon(trailingIcon, color: textColor),
          prefixIcon: Icon(leadingIcon, color: textColor),
          hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
        ),
      ),
    );
  }
}
