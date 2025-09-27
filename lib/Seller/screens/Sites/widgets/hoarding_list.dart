import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/addListing.dart';

import 'package:hill_quest/Seller/screens/Sites/widgets/hoardingform.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/Seller/screens/AddSiteScreen/screens/AddSalientFeatures/HoardingAddSalientFeatures.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/upload.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class HoardingList extends StatefulWidget {
  const HoardingList({Key? key}) : super(key: key);

  @override
  _HoardingListState createState() => _HoardingListState();
}

class _HoardingListState extends State<HoardingList> {
  final List<dynamic> _hoardings = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _sortBy = 'title';
  int _totalHoardings = 0;
  int _maxHoardings = 0;
  bool _isNewUser = true;
  bool _isConditionChecked = false;

  @override
  void initState() {
    super.initState();
    _loadHoardings();
    _checkConditions();
  }

  Future<void> _checkConditions() async {
    // Simulate condition checking (replace with actual logic)
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isConditionChecked = true;
    });
  }

  Future<void> _loadHoardings() async {
    print('1. Starting _loadHoardings()');
    if (_isLoading) {
      print('2. Already loading, exiting method');
      return;
    }
    setState(() {
      _isLoading = true;
    });
    print('3. Set _isLoading to true');

    try {
      print('4. Attempting to get SharedPreferences instance');
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String token = prefs.getString('access_token') ?? '';
      print(
          '5. Retrieved access token: ${token.isNotEmpty ? 'Token found' : 'Token not found'}');

      print('6. Preparing to make API call');
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/hoarding_listing'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );
      print('7. API call completed. Status code: ${response.statusCode}');

      if (response.statusCode == 200) {
        print('8. Successful API response (200)');
        final Map<String, dynamic> responseData = json.decode(response.body);
        print('9. Response body decoded');

        if (responseData['success'] == true) {
          print('10. Success flag is true in response');
          final data = responseData['data'];
          final List<dynamic> hoardings = data['items'];
          print('11. Extracted ${hoardings.length} hoardings from response');

          setState(() {
            _hoardings.clear();
            _hoardings.addAll(hoardings);
            _isLoading = false;
            _totalHoardings = data['count'] ?? 0;
            _maxHoardings = data['no_hoarding'] ?? 0;
            _isNewUser = _totalHoardings == 0 && _maxHoardings == 0;
          });
          print('12. State updated with new data');
        } else {
          print('10. Success flag is false in response');
          throw Exception('Invalid response format');
        }
      } else {
        print('8. Failed API response (${response.statusCode})');
        throw Exception('Failed to load hoardings');
      }
    } catch (e) {
      print('Error loading hoardings: $e');
      setState(() {
        _isLoading = false;
      });
      print('13. Error caught and _isLoading set to false');
    }
    print('14. _loadHoardings() completed');
  }

  Future<void> _refreshList() async {
    await _loadHoardings();
  }

  void _handleSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  void _handleSort(String sortBy) {
    setState(() {
      _sortBy = sortBy;
      _hoardings
          .sort((a, b) => a[sortBy].toString().compareTo(b[sortBy].toString()));
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredHoardings = _hoardings
        .where((hoarding) =>
            hoarding['title'].toLowerCase().contains(_searchQuery) ||
            hoarding['service_location'].toLowerCase().contains(_searchQuery))
        .toList();

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: _buildAddButton(),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              onChanged: _handleSearch,
              decoration: InputDecoration(
                hintText: 'Search hoardings...',
                hintStyle: TextStyle(
                  color: Colors.grey[600],
                ),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshList,
              child: _isLoading
                  ? _buildLoadingAnimation()
                  : ListView.builder(
                      itemCount: filteredHoardings.length,
                      itemBuilder: (context, index) {
                        final hoarding = filteredHoardings[index];
                        return _buildHoardingListItem(hoarding)
                            .animate()
                            .fadeIn(duration: 300.ms, delay: (50 * index).ms);
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHoardingListItem(dynamic hoarding) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          // Image
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: hoarding['relatedimages'] != null &&
                    hoarding['relatedimages'].isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      hoarding['relatedimages'][0]['url'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.error,
                            size: 30, color: Colors.grey[600]);
                      },
                    ),
                  )
                : Icon(Icons.ad_units, size: 30, color: Colors.grey[600]),
          ),
          SizedBox(width: 16),
          // Data
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hoarding['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                    'Size: ${hoarding['width_size']} x ${hoarding['length_size']}'),
                Text('Area: ${hoarding['area_sqft']} sqft'),
                Text('Location: ${hoarding['service_location']}'),
                SizedBox(height: 8),
                Row(
                  children: [
                    _buildStepStatus(hoarding['step']),
                    Spacer(),
                    if (hoarding['step'] != 4)
                      ElevatedButton(
                        onPressed: () => _handleEdit(hoarding),
                        child: Text('Edit'),
                        style: ElevatedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleEdit(dynamic hoarding) {
    final int step = hoarding['step'];
    final String itemId = hoarding['item_id'].toString();
    final String itemType = hoarding['item_type'];

    switch (step) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HoardingAddSalientFeatures(
              hoardingId: itemId,
              itemType: itemType,
            ),
          ),
        );
        print(
            'Navigating to HoardingAddSalientFeatures with hoardingId: $itemId, itemType: $itemType');
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Upload(
              itemId: itemId,
              itemType: itemType,
            ),
          ),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddListing(
              itemId: int.parse(itemId),
              itemType: itemType,
            ),
          ),
        );
        break;
      default:
        print('Unhandled step: $step');
        break;
    }
  }

  Widget _buildStepStatus(int step) {
    if (step == 4) {
      return Text(
        'Successfully Added',
        style: TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.bold,
        ),
      );
    } else if (step >= 1 && step <= 3) {
      return Row(
        children: [
          Text(
            'Pending',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            icon: Icon(Icons.info_outline, color: Colors.orange),
            onPressed: () {
              // TODO: Implement info dialog
            },
          ),
        ],
      );
    }
    return SizedBox.shrink(); // Return an empty widget if step is not 1-4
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

    if (_isNewUser || _totalHoardings < _maxHoardings) {
      return ElevatedButton.icon(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => HoardingForm()),
          );
        },
        icon: Icon(Icons.add),
        label: Text('Add Hoarding'),
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, 50),
        ),
      );
    } else {
      return Text(
        'You have reached max limit, please upgrade subscription to add more',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      );
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
