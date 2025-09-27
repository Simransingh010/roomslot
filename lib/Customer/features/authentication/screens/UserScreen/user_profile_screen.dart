// import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:hill_quest/Customer/features/authentication/screens/onboarding/onboarding.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/EditProfileScreen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/UserBooking/userBooking.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/widgets/userSection.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/utils/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  String userName = 'User';
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? 'User';
      isLoggedIn = prefs.getString('status') == 'success' &&
          prefs.getString('access_token') != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Theme(
      data: dark ? RAppTheme.darkTheme : RAppTheme.lightTheme,
      child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false, // Remove back button
            title: Text(
              'Welcome, $userName',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.normal),
            ),
            backgroundColor: Colors.white,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(129, 0, 110, 255),
                    Color.fromARGB(233, 22, 123, 255),
                    Color.fromARGB(255, 0, 101, 234)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          body: Container(
              child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              SizedBox(
                height: 10,
              ),
              // _Profile(),
              // userSection(
              //   secName: "My Account",
              //   titleName: "Reviews",
              //   titleName1: "Messages",
              //   // titleName2: "Hill QuestVIP",
              //   // titleName3: "My Reviews",
              //   iconName: Icons.star,
              //   iconName1: Icons.forward_to_inbox,
              //   // iconName2: Icons.stars_outlined,
              //   // iconName3: Icons.star,
              // ),
              // userSection(
              //   secName: "Settings",
              //   titleName: "Language",
              //   titleName1: "Notification",
              //   // titleName2: "Location",
              //   // titleName3: "Notifications",
              //   iconName: Icons.language,
              //   iconName1: Icons.forward_to_inbox,
              //   // iconName2: Icons.location_on_outlined,
              //   // iconName3: Icons.notifications_active_outlined,
              // ),
              // userSection(
              //     secName: "Information",
              //     titleName: "Help Center",
              //     titleName1: "About Us",
              //     iconName: Icons.help_outline_outlined,
              //     iconName1: Icons.info_outline),
              // userSection(secName: "My Account",titleName: "Saved",titleName1: "Messages",titleName2: "Location",titleName3: "My Reviews",iconName: Icons.favorite_border,iconName1:Icons.forward_to_inbox,iconName2: Icons.location_on_outlined,iconName3: Icons.notifications_active_outlined,),
              SizedBox(
                height: 20,
              ),
              _buildProfileButton(
                text: "Edit Profile",
                onPressed: () => _checkLoginAndProceed(
                    "Edit Profile", () => Get.to(() => EditProfileScreen())),
              ),
              SizedBox(height: 10),
              _buildProfileButton(
                text: "My Booking",
                onPressed: () => _checkLoginAndProceed(
                    "My Booking", () => Get.to(() => UserBooking())),
              ),
              SizedBox(height: 10),
              if (isLoggedIn)
                _buildProfileButton(
                  text: "Sign Out",
                  onPressed: () => _showLogoutConfirmationDialog(context),
                ),
              SizedBox(height: 10),
              // _myResume(),
              // _MyStats()
            ],
          ))),
    );
  }

  Widget _buildProfileButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 50),
      child: ElevatedButton(
        onPressed: () => _checkLoginAndProceed(text, onPressed),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Future<void> _checkLoginAndProceed(
      String buttonText, VoidCallback onPressed) async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getString('status') == 'success' &&
        prefs.getString('access_token') != null;

    if (isLoggedIn) {
      onPressed();
    } else {
      _showLoginRequiredDialog(buttonText);
    }
  }

  void _showLoginRequiredDialog(String feature) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10.0,
                  offset: const Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  "Login Required",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Please login to access $feature.",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        "Cancel",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LoginScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogoutConfirmationDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('Confirm Logout'),
          content: Text('Do you really want to logout?'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: Text(
                'No',
                style: TextStyle(fontSize: 18, color: Colors.blue),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            CupertinoDialogAction(
              child: Text(
                'Yes',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red),
              ),
              onPressed: () async {
                Navigator.of(context).pop(); // Close the dialog
                await _logout(context);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clear all stored data

    // Navigate to login screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }
}

class _MyStats extends StatelessWidget {
  const _MyStats({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Views",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "Check details ",
                style: TextStyle(color: Colors.grey[500]),
              )
            ],
          ),
          Row(
            children: [
              Text.rich(TextSpan(children: [
                TextSpan(
                    text: "+37",
                    style: TextStyle(
                        color: Colors.grey[500], fontWeight: FontWeight.bold)),
                TextSpan(
                    text: " from last week",
                    style: TextStyle(color: Colors.grey[500])),
              ])),
            ],
          ),
          // Container(
          //     width: MediaQuery.sizeOf(context).width * 1.0,
          //     child: LineChartWidget()),
          Container(
            margin: EdgeInsets.only(left: 210),
            width: 140,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                    width: 25,
                    child: Image.asset("assets/compIcons/snapchat.png")),
                Container(
                    width: 25,
                    child: Image.asset("assets/compIcons/netflix.png")),
                Container(
                    width: 25, child: Image.asset("assets/compIcons/meta.png")),
                Container(
                    width: 25,
                    child: Image.asset("assets/compIcons/apple.png")),
                Container(
                    width: 25,
                    child: Text(
                      " +5",
                      style: TextStyle(
                          color: Colors.grey[400], fontWeight: FontWeight.w700),
                    )),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}

class _myResume extends StatelessWidget {
  const _myResume({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        // height: 100,
        width: MediaQuery.sizeOf(context).width * 0.9,
        margin: EdgeInsets.symmetric(horizontal: 17.0, vertical: 10),
        child: Column(
          children: [
            Container(
              width: 300,
              margin: EdgeInsets.only(right: 100),
              child: Text(
                "My resume",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height: 18,
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                  width: MediaQuery.sizeOf(context).width * 0.69,
                  height: 150,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Senior Software Developer",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          Icon(
                            Icons.mode_edit_outlined,
                            color: Color(0XFF49AAA0),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.keyboard_arrow_right_rounded),
                          Text("100k / year"),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "San Francisco",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Row(
                        children: [
                          Text(
                            "Full-time  ",
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                          Text("Remote",
                              style: TextStyle(color: Colors.grey[500])),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 14,
                ),
                Container(
                  height: 160,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          padding: EdgeInsets.all(21.5),
                          height: 74,
                          width: MediaQuery.sizeOf(context).height * 0.084,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                          ),
                          child: Image(
                            image: AssetImage("assets/icons/plus.png"),
                            color: Color(0XFF49AAA0),
                          )),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                          padding: EdgeInsets.all(15.5),
                          height: 74,
                          width: MediaQuery.sizeOf(context).height * 0.084,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color(0XFF49AAA0),
                          ),
                          child: Image(
                            image: AssetImage("assets/icons/play.png"),
                            color: Colors.white,
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}

class _Profile extends StatelessWidget {
  const _Profile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      children: [
        Center(
          child: Container(
            height: 140,
            width: 140,
            decoration: BoxDecoration(
              border: Border.all(
                  color: Color(0XFF49AAA0),
                  width: 2.5,
                  style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Container(
              margin: EdgeInsets.all(2.0),
              child: CircleAvatar(
                foregroundColor: Colors.white,
                // backgroundImage: AssetImage("assets/profile/PROF.jpeg"),
                radius: 200,
              ),
            ),
            // decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(10),
            //     image: new DecorationImage(
            //       image: AssetImage("assets/profile/PROF.jpeg"),
            //       fit: BoxFit.fill,
            //     )),
          ),
        ),
        SizedBox(
          height: 18,
        ),
        Text(
          "User Name",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 21),
        ),
        Text(
          "user123@example.com",
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    ));
  }
}
