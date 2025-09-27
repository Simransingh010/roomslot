import 'package:flutter/material.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class UserListTile extends StatelessWidget {
  const UserListTile({
    super.key,
    required this.titleName,
    required this.iconName,
  });

  final String titleName;
  final IconData iconName;

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return ListTile(
      leading: Icon(
        iconName,
        color: dark ? Colors.white70 : Colors.black54,
      ),
      title: Text(
        titleName,
        style: TextStyle(
          color: dark ? Colors.white70 : Colors.black54,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
