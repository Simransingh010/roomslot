import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/user_profile_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/widgets/userListTile.dart';

class userSection extends StatelessWidget {
  const userSection({
    super.key,
    required this.secName,
    required this.titleName,
    required this.titleName1,
    required this.iconName,
    required this.iconName1,
    this.iconName2,
    this.iconName3,
    this.titleName2,
    this.titleName3,
  });
  final String secName;
  final String titleName;
  final IconData iconName;
  final IconData iconName1;
  final IconData? iconName2;
  final IconData? iconName3;

  final String titleName1;
  final String? titleName2;
  final String? titleName3;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      width: MediaQuery.sizeOf(context).width * 0.8,
      child: Column(
        children: [
          Align(alignment: Alignment.topLeft, child: Text(secName)),
          Divider(
            indent: 0,
            endIndent: 0,
          ),
          UserListTile(
            titleName: titleName,
            iconName: iconName,
          ),
          SizedBox(
            height: 0,
          ),
          UserListTile(
            titleName: titleName1,
            iconName: iconName1,
          ),
          SizedBox(
            height: 0,
          ),
          if (titleName2 != null && iconName2 != null) ...[
            UserListTile(titleName: titleName2!, iconName: iconName2!),
            SizedBox(height: 0),
          ],
          if (titleName3 != null && iconName3 != null) ...[
            UserListTile(titleName: titleName3!, iconName: iconName3!),
            SizedBox(height: 0),
          ],
          //   ListTile(
          //   leading: Icon(Icons.forward_to_inbox_sharp,color: Color.fromARGB(153, 0, 0, 0),),
          //   title: Text("Messages",style: TextStyle(color: Color.fromARGB(179, 0, 0, 0),fontWeight: FontWeight.w400),),
          // ),
          SizedBox(
            height: 1,
          ),
        ],
      ),
    );
  }
}
