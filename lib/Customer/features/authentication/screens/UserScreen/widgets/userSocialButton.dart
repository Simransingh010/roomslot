import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/widgets/userSocilLinks.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';

class UserSocialLinksButton extends StatelessWidget {
  const UserSocialLinksButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return Container(
      // margin: EdgeInsets.only(
      //   left: 5,
      // ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UserSocilLinks(
              title: "Link",
              LeadingIcon: Image(image: AssetImage(RImages.google))),
          UserSocilLinks(
              title: "Unlink",
              LeadingIcon: Image(image: AssetImage(RImages.facebook))),
        ],
      ),
    );
  }
}
