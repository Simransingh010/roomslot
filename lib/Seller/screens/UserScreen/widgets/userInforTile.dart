import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class UserInfoTextField extends StatelessWidget {
  const UserInfoTextField(
      {Key? key,
      required this.controller,
      required this.trailingIcon,
      required this.leadingIcon,
      // required this.titleName,
      required this.labelTextName})
      : super(key: key);

  final TextEditingController controller;
  final IconData trailingIcon;
  final IconData leadingIcon;
  // final String titleName;
  final String labelTextName;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      width: 200,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 1),
      child: TextField(
        controller: controller,
        style: TextStyle(fontSize: RSizes.md + 1),
        decoration: InputDecoration(
          border: InputBorder.none,
          // hintText: titleName,
          labelText: labelTextName,
          suffixIcon: Icon(trailingIcon),
          prefixIcon: Icon(leadingIcon),
        ),
      ),
    );
  }
}
