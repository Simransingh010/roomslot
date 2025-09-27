import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shimmer/shimmer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionRequiredScreen extends StatefulWidget {
  @override
  _SubscriptionRequiredScreenState createState() =>
      _SubscriptionRequiredScreenState();
}

class _SubscriptionRequiredScreenState
    extends State<SubscriptionRequiredScreen> {
  List<Map<String, dynamic>> packages = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSubscriptionPackages();
  }

  Future<void> fetchSubscriptionPackages() async {
    final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/subscription-packages/get'));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        packages = List<Map<String, dynamic>>.from(jsonData['data']);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _subscribeNow(Map<String, dynamic> package) async {
    print("Starting subscription process...");

    try {
      print("Fetching SharedPreferences...");
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('access_token') ?? '';
      print(
          "Access token retrieved: ${accessToken.isNotEmpty ? 'Token available' : 'Token not found'}");

      print("Preparing API request...");
      final url =
          Uri.parse('https://adocities.com/api/v1/subscribe_to_package');
      print("API URL: $url");

      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      };
      print("Request headers prepared: $headers");

      final body = json.encode({
        'package_name': package['package_name']?.toString() ?? '',
        'amount': package['amount'] ?? 0.0,
        'validation_in_month': package['validation_in_month'] ?? 0,
        'role': package['role'] ?? '',
        'no_ledscreen': package['no_ledscreen'] ?? 0,
        'no_hoarding': package['no_hoarding'] ?? 0,
        'no_package': package['no_package'] ?? 0,
        'no_premium_spot': package['no_premium_spot'] ?? 0,
      });
      print("Request body prepared: $body");

      print("Sending API request...");
      final response = await http.post(url, headers: headers, body: body);
      print("API response received. Status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Subscription successful!");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Successfully subscribed to package',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.black87,
            duration: Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => SellerBottomNavigationBar(selectedIndex: 0),
          ),
        );
        // Navigate to appropriate screen after successful subscription
        print("TODO: Implement navigation after successful subscription");
      } else {
        print("Subscription failed. Status code: ${response.statusCode}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.red),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Failed to subscribe: ${response.body}',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.black87,
            duration: Duration(seconds: 4),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    } catch (e) {
      print("An error occurred during subscription: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    }

    print("Subscription process completed.");
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: dark ? RColors.dark : RColors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero section
                  Container(
                    width: double.infinity,
                    height: size.height * 0.26,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            'assets/gif/on_boarding_1.gif',
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          left: 20,
                          child: Text(
                            'Become a Site Provider',
                            style: theme.textTheme.headlineLarge?.copyWith(
                              color: RColors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 32,
                              shadows: [
                                Shadow(
                                  blurRadius: 15,
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                ),
                              ],
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      RColors.primary,
                                      RColors.primary.withOpacity(0.7)
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: RColors.primary.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  'Choose Your Subscription Package',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: RColors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(height: 14),
                              isLoading
                                  ? _buildShimmerEffect(dark, size)
                                  : _buildSubscriptionPackages(dark, size),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),
                ],
              ),
            ),
            // Add cross button with warp background
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) =>
                            MyBottomNavigationBar(selectedIndex: 0)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerEffect(bool dark, Size size) {
    return Shimmer.fromColors(
      baseColor: dark ? Colors.grey[800]! : Colors.grey[300]!,
      highlightColor: dark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Column(
        children: List.generate(
            3,
            (index) => Container(
                  width: size.width * 0.9,
                  height: 200,
                  margin: EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                )),
      ),
    );
  }

  Widget _buildSubscriptionPackages(bool dark, Size size) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: packages.length,
      itemBuilder: (context, index) {
        final package = packages[index];
        return Card(
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          color: dark ? Colors.grey[800] : Colors.white,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  package['package_name'] ?? 'Package Name',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                _buildPackageDetail('Price', '₹${package['amount'] ?? 'N/A'}'),
                _buildPackageDetail('Duration',
                    '${package['validation_in_month'] ?? 'N/A'} months'),
                _buildPackageDetail(
                    'LED Screens', '${package['no_ledscreen'] ?? 'N/A'}'),
                _buildPackageDetail(
                    'Hoardings', '${package['no_hoarding'] ?? 'N/A'}'),
                _buildPackageDetail(
                    'Packages', '${package['no_package'] ?? 'N/A'}'),
                _buildPackageDetail(
                    'Premium Spots', '${package['no_premium_spot'] ?? 'N/A'}'),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _subscribeNow(package),
                    child: Text('Subscribe Now'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: RColors.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPackageDetail(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text, IconData icon, bool dark) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: RColors.primary, size: 20),
          SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: dark ? RColors.white : RColors.dark,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
