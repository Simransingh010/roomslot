import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/Seller/screens/Sites/widgets/package_add_form.dart';
import 'package:hill_quest/Seller/screens/Sites/widgets/seller_package_detail.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class PackageList extends StatefulWidget {
  const PackageList({Key? key}) : super(key: key);

  @override
  _PackageListState createState() => _PackageListState();
}

class _PackageListState extends State<PackageList> {
  List<dynamic> packages = [];
  bool isLoading = true;
  bool _isConditionChecked = false;

  @override
  void initState() {
    super.initState();
    fetchPackages();
    _checkConditions();
  }

  Future<void> _checkConditions() async {
    // Simulate condition checking (replace with actual logic)
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isConditionChecked = true;
    });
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

  Widget _buildLoadingAnimation() {
    return Center(
      child: Lottie.asset(
        'assets/Animation - 1724737486522.json',
        width: 200,
        height: 200,
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildAddButton() {
    if (!_isConditionChecked) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: ElevatedButton(
          onPressed: null,
          child: Container(
            width: double.infinity,
            height: 50,
            color: Colors.white,
          ),
        ),
      );
    }

    return ElevatedButton.icon(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => PackageAddForm()),
        );
      },
      icon: Icon(Icons.add),
      label: Text('Add Package'),
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 50),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: _buildAddButton(),
          ),
          Expanded(
            child: isLoading
                ? _buildLoadingAnimation()
                : ListView.builder(
                    itemCount: packages.length,
                    itemBuilder: (context, index) {
                      final package = packages[index];
                      return Card(
                        elevation: 2,
                        margin:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          contentPadding: EdgeInsets.all(16),
                          title: Text(
                            package['name'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 8),
                              Text(
                                'Created: ${_formatDate(package['created_at'])}',
                                style: TextStyle(fontSize: 14),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '`Location`: ${package['city']['name']}',
                                style: TextStyle(fontSize: 14),
                              ),
                              // SizedBox(height: 4),
                              // Text(
                              //   'Status: ${package['status'] ?? 'Pending'}',
                              //   style: TextStyle(
                              //     fontSize: 14,
                              //     color: _getStatusColor(package['status']),
                              //   ),
                              // ),
                            ],
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            // Navigate to package details
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SellerPackageDetailScreen(
                                    packageId: package['id'].toString(),
                                    packageName: package['name']),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    final date = DateTime.parse(dateString);
    return '${date.day}/${date.month}/${date.year}';
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }
}
