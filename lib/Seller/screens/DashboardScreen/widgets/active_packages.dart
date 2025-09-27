import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:intl/intl.dart';

class ActivePackages extends StatefulWidget {
  const ActivePackages({Key? key}) : super(key: key);

  @override
  _ActivePackagesState createState() => _ActivePackagesState();
}

class _ActivePackagesState extends State<ActivePackages> {
  List<dynamic> packages = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPackages();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> fetchPackages() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';

    final response = await http.get(
      Uri.parse('https://adocities.com/api/v1/get_package_listing'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        packages = data['data'];
        isLoading = false;
      });
    } else {
      // Handle error
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Active Packages",
            style: TextStyle(
              fontSize: RSizes.fontSizeLg,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: RSizes.spaceBtwInputFields),
        Container(
          height: 300, // Adjust this value as needed
          child: isLoading
              ? Center(child: CircularProgressIndicator())
              : packages.isEmpty
                  ? Center(child: Text("No active packages"))
                  : SingleChildScrollView(
                      child: Column(
                        children: packages
                            .map((package) => _buildPackageCard(package, dark))
                            .toList(),
                      ),
                    ),
        ),
      ],
    );
  }

  Widget _buildPackageCard(dynamic package, bool dark) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 8),
      color: dark ? Colors.grey[800] : Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    package['name'],
                    style: TextStyle(
                      fontSize: RSizes.fontSizeLg,
                      fontWeight: FontWeight.bold,
                      color: dark ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                Text(
                  '₹${NumberFormat('#,##,###').format(package['price'] ?? 0)}',
                  style: TextStyle(
                    fontSize: RSizes.fontSizeLg,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            // Text(
            //   'Duration: ${package['duration'] ?? 'N/A'} days',
            //   style: TextStyle(
            //     fontSize: RSizes.frontSizeSm,
            //     color: dark ? Colors.grey[300] : Colors.grey[600],
            //   ),
            // ),
            // SizedBox(height: 8),
            Text(
              'Description: ${package['description'] ?? 'No description available'}',
              style: TextStyle(
                fontSize: RSizes.frontSizeSm,
                color: dark ? Colors.grey[300] : Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(
                //   'Status: ${package['status'] ?? 'N/A'}',
                //   style: TextStyle(
                //     fontSize: RSizes.frontSizeSm,
                //     color: package['status'] == 'active'
                //         ? Colors.green
                //         : Colors.red,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
                // Text(
                //   'Expires: ${_formatDate(package['expiry_date'])}',
                //   style: TextStyle(
                //     fontSize: RSizes.frontSizeSm,
                //     color: dark ? Colors.grey[300] : Colors.grey[600],
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM d, yyyy').format(date);
    } catch (e) {
      return 'N/A';
    }
  }
}
