import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/addListing.dart';
import 'package:hill_quest/Seller/screens/AddSiteScreen/screens/LedScreenForm.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/Seller/screens/AddSiteScreen/screens/AddSalientFeatures/LedAddSalientFeatures.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/upload.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class LEDList extends StatefulWidget {
  const LEDList({Key? key}) : super(key: key);

  @override
  _LEDListState createState() => _LEDListState();
}

class _LEDListState extends State<LEDList> {
  final List<dynamic> _ledScreens = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _sortBy = 'title';
  int _totalCount = 0;
  int _noLedScreen = 0;
  bool _isNewUser = true; // Initialize as true
  bool _isConditionChecked = false;

  @override
  void initState() {
    super.initState();
    _loadScreens();
    _checkConditions();
  }

  Future<void> _checkConditions() async {
    // Simulate condition checking (replace with actual logic)
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isConditionChecked = true;
    });
  }

  Future<void> _loadScreens() async {
    if (_isLoading) return;
    print('DEBUG: Starting _loadScreens()');
    setState(() {
      _isLoading = true;
    });

    try {
      print('DEBUG: Getting SharedPreferences instance');
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String token = prefs.getString('access_token') ?? '';
      print('DEBUG: Retrieved access token');

      print('DEBUG: Sending GET request to LED screen listing API');
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/led_screen_listing'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );
      print(
          'DEBUG: Received response with status code: ${response.statusCode}');

      if (response.statusCode == 200) {
        print('DEBUG: Parsing response body');
        final Map<String, dynamic> responseData = json.decode(response.body);
        print('DEBUG: Response data: $responseData');

        if (responseData['success'] == true && responseData['data'] != null) {
          print('DEBUG: Successfully retrieved LED screen data');
          final data = responseData['data'];
          final List<dynamic> screens = data['items'];
          print('DEBUG: Number of screens retrieved: ${screens.length}');

          setState(() {
            _ledScreens.clear();
            _ledScreens.addAll(screens);
            _isLoading = false;
            _totalCount = data['count'] ?? 0;
            _noLedScreen = data['no_ledscreen'] ?? 0;
            _isNewUser = false;
          });
          print('DEBUG: State updated with new LED screen data');
        } else if (responseData['success'] == false &&
            responseData['message'] == "No LED Screens found for this user") {
          print('DEBUG: No LED screens found for this user');
          setState(() {
            _ledScreens.clear();
            _isLoading = false;
            _isNewUser = true;
          });
          print('DEBUG: State updated for new user');
        } else {
          print('DEBUG: Invalid response format');
          throw Exception('Invalid response format');
        }
      } else {
        print(
            'DEBUG: Failed to load LED screens. Status code: ${response.statusCode}');
        throw Exception('Failed to load LED screens');
      }
    } catch (e) {
      print('DEBUG: Error loading LED screens: $e');
      setState(() {
        _isLoading = false;
      });
    }
    print('DEBUG: _loadScreens() completed');
  }

  Future<void> _refreshList() async {
    await _loadScreens();
  }

  void _handleSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  void _handleSort(String sortBy) {
    setState(() {
      _sortBy = sortBy;
      _ledScreens
          .sort((a, b) => a[sortBy].toString().compareTo(b[sortBy].toString()));
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredScreens = _ledScreens
        .where((screen) =>
            screen['title'].toLowerCase().contains(_searchQuery) ||
            screen['service_location'].toLowerCase().contains(_searchQuery))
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
                hintText: 'Search LED screens...',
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
                      itemCount: filteredScreens.length,
                      itemBuilder: (context, index) {
                        final screen = filteredScreens[index];
                        return _buildLEDScreenListItem(screen)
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

  Widget _buildLEDScreenListItem(dynamic screen) {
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
            child: screen['relatedimages'] != null &&
                    screen['relatedimages'].isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      screen['relatedimages'][0]['url'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.error,
                            size: 30, color: Colors.grey[600]);
                      },
                    ),
                  )
                : Icon(Icons.tv, size: 30, color: Colors.grey[600]),
          ),
          SizedBox(width: 16),
          // Data
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  screen['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                    'Size: ${screen['width_size']} x ${screen['length_size']}'),
                Text('Area: ${screen['area_sqft']} sqft'),
                Text('Location: ${screen['service_location']}'),
                SizedBox(height: 8),
                Row(
                  children: [
                    _buildStepStatus(screen['step']),
                    Spacer(),
                    if (screen['step'] != 4)
                      ElevatedButton(
                        onPressed: () => _handleEdit(screen),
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

  void _handleEdit(dynamic screen) {
    final int step = screen['step'];
    final String itemId = screen['item_id'].toString();
    final String itemType = screen['item_type'];

    switch (step) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LedAddSalientFeatures(
              ledScreenId: itemId,
              itemType: itemType,
            ),
          ),
        );
        print(
            'Navigating to LedAddSalientFeatures with ledScreenId: $itemId, itemType: $itemType');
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

    if (_isNewUser || _noLedScreen > _totalCount) {
      return ElevatedButton.icon(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => LedScreenForm()),
          );
        },
        icon: Icon(Icons.add),
        label: Text('Add LED Screen'),
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, 50),
        ),
      );
    } else {
      return Text(
        'You have reached your LED Limit, Please Upgrade Package',
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
        textAlign: TextAlign.center,
      );
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
