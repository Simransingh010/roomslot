import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class UserSocilLinks extends StatelessWidget {
  const UserSocilLinks({
    super.key,
    required this.title,
    required this.LeadingIcon,
  });
  final String title;
  final Widget LeadingIcon;
  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.075,
      width: MediaQuery.sizeOf(context).width * 0.436,
      padding: EdgeInsets.only(top: 3),
      child: Card(
        color: isDark ? Color.fromARGB(255, 37, 37, 37) : Colors.white, //
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        child: Align(
          alignment: Alignment.center,
          child: ListTile(
            title: Text(
              title,
              style: TextStyle(
                  color: theme.textTheme.bodyLarge?.color, fontSize: 13),
            ),
            leading: LeadingIcon,
          ),
        ),
      ),
    );
  }
}
