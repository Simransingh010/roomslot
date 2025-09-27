import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/common/widgets/gradientButton/gradientButton.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/UserBooking/userBooking.dart';
import 'package:hill_quest/Customer/features/authentication/screens/onboarding/onboarding.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/privacy_modal.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/Seller/screens/sellerBooking/seller_booking.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/terms_modal.dart';
import 'package:url_launcher/url_launcher.dart';

class SellerAppDrawer extends StatefulWidget {
  @override
  _SellerAppDrawerState createState() => _SellerAppDrawerState();
}

class _SellerAppDrawerState extends State<SellerAppDrawer> {
  late Future<bool> _isLoggedInFuture;
  late Future<Map<String, String>> _userDataFuture;

  @override
  void initState() {
    super.initState();
    _refreshLoginState();
    _userDataFuture = _getUserData();
  }

  void _refreshLoginState() {
    setState(() {
      _isLoggedInFuture = _isLoggedIn();
    });
  }

  Future<Map<String, String>> _getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('user_name') ?? 'User Name',
      'email': prefs.getString('user_email') ?? 'user@example.com',
    };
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
            future: _userDataFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final userData = snapshot.data ??
                    {'name': 'User Name', 'email': 'user@example.com'};
                return UserAccountsDrawerHeader(
                  accountName: Text(userData['name']!),
                  accountEmail: Text(userData['email']!),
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
                );
              }
              return const CircularProgressIndicator();
            },
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: Icon(Icons.location_city),
            title: Text('Add Site'),
            onTap: () {
              // Navigator.pop(context);
              // Navigator.of(context)
              // .pushReplacementNamed('/seller_home', arguments: 0);
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          SellerBottomNavigationBar(selectedIndex: 1)));
            },
          ),
          ListTile(
            leading: Icon(Icons.chat),
            title: Text('Bookings'),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (context) => const SellerBooking())),
          ),
          ListTile(
            leading: Icon(Icons.chat),
            title: Text('Help'),
            onTap: () => _showContactDialog(context),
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
          ListTile(
            leading: Icon(Icons.description),
            title: Text('Terms of Use'),
            onTap: () => _showTermsModal(context),
          ),
          SizedBox(height: 2),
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
          SizedBox(height: MediaQuery.of(context).size.height * 0.1),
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
                Navigator.of(context).pop();
              },
            ),
            CupertinoDialogAction(
              child: Text('Yes', style: TextStyle(fontSize: 18)),
              isDestructiveAction: true,
              onPressed: () async {
                Navigator.of(context).pop();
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
    await prefs.clear();

    _refreshLoginState();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MyBottomNavigationBar()),
    );
  }

  Future<bool> _isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final loginStatus = prefs.getString('status');
    final bearerToken = prefs.getString('access_token');

    final isLoggedIn = loginStatus == 'success' &&
        bearerToken != null &&
        bearerToken.isNotEmpty;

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
                onTap: () => _launchEmail('admin@gmail.com'),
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
}
