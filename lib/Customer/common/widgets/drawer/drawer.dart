import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/common/widgets/gradientButton/gradientButton.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/UserBooking/userBooking.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/signup.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/privacy_modal.dart';
import 'package:hill_quest/Customer/features/authentication/screens/verification/verification.dart';
import 'package:hill_quest/wallet/wallet_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hill_quest/Seller/screens/chat_screen.dart/chat_gemini.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/terms_modal.dart';
import 'package:hill_quest/common.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  late Future<bool> _isLoggedInFuture;

  @override
  void initState() {
    super.initState();
    _refreshLoginState();
  }

  void _refreshLoginState() {
    setState(() {
      _isLoggedInFuture = _isLoggedIn();
    });
    _isLoggedInFuture.then((value) => print("Is logged in: $value"));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.85,
      clipBehavior: Clip.hardEdge,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          FutureBuilder<Map<String, String>>(
            future: _getUserInfo(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final userInfo =
                    snapshot.data ?? {'name': '', 'email': '', 'address': ''};
                return Column(
                  children: [
                    //     children: [
                    //       // Icon(Icons.location_on, color: Colors.white),
                    //       // SizedBox(width: 8),
                    //       // Expanded(
                    //       //   child: Text(
                    //       //     Common.displayAddress,
                    //       //     style: TextStyle(
                    //       //       color: Colors.white,
                    //       //       fontSize: 14,
                    //       //       fontWeight: FontWeight.bold,
                    //       //     ),
                    //       //     overflow: TextOverflow.ellipsis,
                    //       //   ),
                    //       // ),
                    //     ],
                    //   ),
                    // ),
                    UserAccountsDrawerHeader(
                      accountName: Text(userInfo['name'] ?? ''),
                      accountEmail: Text(userInfo['email'] ?? ''),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.shade800,
                            Colors.blue.shade200,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      margin: EdgeInsets.zero,
                      // currentAccountPictureSize: Size.square(50),
                      // otherAccountsPicturesSize: Size.square(30),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink(); // Placeholder while loading
            },
          ),
          const SizedBox(height: 10),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 16),
          //   child: GradientButton(text: "Search Site", onPressed: () {}),
          // ),
          // const SizedBox(height: 10),
          FutureBuilder<bool>(
            future: _isLoggedInFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final isLoggedIn = snapshot.data ?? false;
                return isLoggedIn
                    ? const SizedBox
                        .shrink() // Remove the logout button from here
                    : _buildLoginSignupButtons(context);
              }
              return const CircularProgressIndicator();
            },
          ),

          const SizedBox(height: 10),
          FutureBuilder<String?>(
            future: _getUserRole(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final userRole = snapshot.data;
                if (userRole == 'customer') {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GradientButton(
                      text: "Register as Site Provider",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Verification()),
                        );
                      },
                    ),
                  );
                } else if (userRole != null &&
                    userRole.contains('siteprovider')) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GradientButton(
                      text: "Register as Site Provider",
                      onPressed: () {
                        _showAlreadySiteProviderSnackBar(context);
                      },
                    ),
                  );
                }
              }
              return SizedBox
                  .shrink(); // Hide button if role is not determined or doesn't match conditions
            },
          ),
          const SizedBox(height: 10),
          // _buildListTile(context, Icons.home, 'Owner'),
          // _buildListTile(
          //     context, Icons.star_half_outlined, 'Rating and Reviews'),
          _buildContactListTile(context, Icons.message, 'Contact Us/Help'),
          ListTile(
            leading: Icon(Icons.wallet),
            title: Text('Wallet'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WalletScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(CupertinoIcons.building_2_fill),
            title: Text('Bookings'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UserBooking()),
              );
            },
          ),

          _buildListTile(context, Icons.description, 'Terms of Use'),
          ListTile(
            leading: Icon(Icons.support_agent),
            title: Text('Customer Service'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChatGemini()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.privacy_tip_rounded),
            title: Text('Privacy Policy'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PrivacyPolicyWebView()),
              );
            },
          ),
          const SizedBox(height: 2),

          FutureBuilder<bool>(
            future: _isLoggedInFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final isLoggedIn = snapshot.data ?? false;
                return isLoggedIn
                    ? _buildLogoutButton(context)
                    : const SizedBox.shrink();
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 70),
          // const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        if (title == 'Terms of Use') {
          _showTermsModal(context);
        } else {
          _showWorkInProgressDialog(context, title);
        }
      },
    );
  }

  void _showTermsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return TermsWebView();
      },
    );
  }

  Widget _buildContactListTile(
      BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () => _showContactDialog(context),
    );
  }

  // Widget _buildFeedbackListTile(BuildContext context) {
  //   return ListTile(
  //     leading: Icon(Icons.feedback),
  //     title: Text('Share Feedback'),
  //     onTap: () {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(builder: (context) => const ShareFeedback()),
  //       );
  //     },
  //   );
  // }

  void _showWorkInProgressDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Work in Progress"),
              Stack(
                alignment: Alignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 4.0, end: 0.0),
                    duration: Duration(seconds: 4),
                    builder: (context, value, _) => CircularProgressIndicator(
                      value: value / 4,
                      strokeWidth: 3,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                    onEnd: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 16),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    splashRadius: 16,
                  ),
                ],
              ),
            ],
          ),
          content: Text(
            "We are currently working on the '$feature' feature. Stay tuned for updates!",
          ),
        );
      },
    );
  }

  Widget _buildLoginSignupButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              text: "Login",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                ).then((_) => _refreshLoginState());
              },
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              text: "Sign Up",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignupScreen()),
                ).then((_) => _refreshLoginState());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GradientButton(
        text: "Sign Out",
        onPressed: () => _showLogoutConfirmationDialog(context),
      ),
    );
  }

  Future<Map<String, String>> _getUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('user_name') ?? '',
      'email': prefs.getString('user_email') ?? '',
    };
  }

  Future<String?> _getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_role');
  }

  void _showAlreadySiteProviderSnackBar(BuildContext context) {
    final snackBar = SnackBar(
      content: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade900,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'You are already registered as a site provider.',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void _showLogoutConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('Confirm Logout'),
          content: Text('Do you really want to logout?'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: Text('No', style: TextStyle(fontSize: 18)),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            CupertinoDialogAction(
              child: Text('Yes', style: TextStyle(fontSize: 18)),
              isDestructiveAction: true,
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

    _refreshLoginState(); // Refresh the login state

    // Add a mounted check before using context
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MyBottomNavigationBar()),
      );
    }
  }

  Future<bool> _isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final loginStatus = prefs.getString('status');
    final bearerToken = prefs.getString('access_token');

    print("Login Status: $loginStatus");
    print("Bearer Token: $bearerToken");

    final isLoggedIn = loginStatus == 'success' &&
        bearerToken != null &&
        bearerToken.isNotEmpty;
    print("Is Logged In: $isLoggedIn");

    return isLoggedIn;
  }

  void _showContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Contact Us',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'We\'re here to help! Reach out to our admin:',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
              _buildContactItem(
                context,
                icon: Icons.phone,
                text: '+911234567890',
                onTap: () => _launchPhoneDialer('+911234567890'),
              ),
              SizedBox(height: 15),
              _buildContactItem(
                context,
                icon: Icons.email,
                text: 'admin@gmail.com',
                onTap: () => _launchEmail(
                  'admin@gmail.com',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: Text(
                'Close',
                style: TextStyle(fontSize: 18),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildContactItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 24),
          SizedBox(width: 10),
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).primaryColor,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }

  void _launchPhoneDialer(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  void _launchEmail(String email) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    await launchUrl(launchUri);
  }
}
