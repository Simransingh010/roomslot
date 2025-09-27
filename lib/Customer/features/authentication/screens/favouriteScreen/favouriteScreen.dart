import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/common/widgets/drawer/drawer.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/site_detail_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/favouriteScreen/widgets/favourite_detail_screen.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  _FavouriteScreenState createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List<Explore> favourites = [];
  bool isLoading = true;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    fetchFavourites();
  }

  Future<void> fetchFavourites() async {
    setState(() {
      isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/favourites'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (mounted) {
          setState(() {
            favourites = (data['data'] as List).map((item) {
              final itemDetails = item['item_details'];
              return Explore(
                id: itemDetails['id'],
                title: itemDetails['title'],
                serviceLocation: itemDetails['service_location'],
                price: itemDetails['price'] ?? 0,
                image: itemDetails['image'],
                itemType: item['item_type'],
                availabilityStatus: AvailabilityStatus(
                  isCurrentlyAvailable: itemDetails['availability_status']
                          ['is_currently_available'] ??
                      false,
                  nextAvailableDate: itemDetails['availability_status']
                          ['next_available_date'] ??
                      '',
                  bookingRange: BookingRange(
                    from: itemDetails['availability_status']['booking_range']
                            ['from'] ??
                        '',
                    to: itemDetails['availability_status']['booking_range']
                            ['to'] ??
                        '',
                  ),
                  daysAvailable: itemDetails['availability_status']
                          ['days_available']
                      ?.toDouble(),
                  isBookable: itemDetails['availability_status']['is_bookable'],
                ),
              );
            }).toList();
            isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      print('Error fetching favourites: $e');
    }
  }

  Future<void> removeFavourite(String itemType, String itemId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) {
      // Handle the case where the token is not available
      _showSnackBar('Token not available. Please log in again.', Colors.red);
      return;
    }

    final response = await http.post(
      Uri.parse('https://adocities.com/api/v1/favourites/remove'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'item_type': itemType,
        'item_id': itemId,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['message'] == 'Favourite removed successfully') {
        setState(() {
          favourites
              .removeWhere((favourite) => favourite.id.toString() == itemId);
        });
        _showSnackBar('Favourite removed successfully', Colors.green);
      } else {
        // Handle error
        _showSnackBar('Failed to remove favourite.', Colors.red);
      }
    } else {
      // Handle error
      _showSnackBar('Failed to remove favourite.', Colors.red);
    }
  }

  void _handleSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final filteredFavourites = favourites.where((favourite) {
      final title = favourite.title?.toLowerCase() ?? '';
      return title.contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              dark ? Colors.grey[900]! : Colors.blue[50]!,
              dark ? Colors.grey[800]! : Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                iconTheme: IconThemeData(
                  color: dark ? Colors.white : Colors.black,
                ),
                title: Text(
                  'My Favourites',
                  style: TextStyle(
                    fontSize: RSizes.md + 3,
                    color: dark ? Colors.white : Colors.black,
                  ),
                ),
              ),
              // ... existing search TextField ...
              Expanded(
                child: isLoading
                    ? Center(
                        child: Lottie.asset(
                          'assets/Animation - 1724737486522.json',
                          width: 200,
                          height: 200,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: fetchFavourites,
                        child: filteredFavourites.isEmpty
                            ? ListView(
                                children: [
                                  SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height /
                                              3),
                                  Center(
                                    child: Text(
                                      'No favourites found',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: dark
                                            ? Colors.white70
                                            : Colors.black54,
                                      ),
                                    ).animate().fadeIn(duration: 500.ms),
                                  ),
                                ],
                              )
                            : ListView.builder(
                                itemCount: filteredFavourites.length,
                                itemBuilder: (context, index) {
                                  final favourite = filteredFavourites[index];
                                  return _buildFavouriteListItem(favourite);
                                },
                              ),
                      ),
              ),
            ],
          ),
        ),
      ),
      drawer: AppDrawer(),
    );
  }

  Widget _buildFavouriteListItem(Explore favourite) {
    return Dismissible(
      key: Key(favourite.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        removeFavourite(favourite.itemType ?? '', favourite.id.toString());
      },
      child: GestureDetector(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FavouriteBookingScreen(siteData: favourite),
            ),
          );
          if (result == true) {
            fetchFavourites();
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: favourite.image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          favourite.image!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.error,
                                size: 30, color: Colors.grey[600]);
                          },
                        ),
                      )
                    : Icon(Icons.favorite, size: 30, color: Colors.grey[600]),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      favourite.title ?? 'No Title',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Location: ${favourite.serviceLocation ?? 'N/A'}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    SizedBox(height: 4),
                    _buildAvailabilityStatus(favourite),
                    SizedBox(height: 4),
                    _buildDateRange(favourite),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildAvailabilityStatus(Explore favourite) {
    final status = favourite.availabilityStatus;
    final isAvailable = status.isCurrentlyAvailable;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: isAvailable
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isAvailable
              ? Colors.green.withOpacity(0.5)
              : Colors.red.withOpacity(0.5),
        ),
      ),
      child: Text(
        isAvailable
            ? '✓ Available Now'
            : '⏰ Available from ${status.nextAvailableDate}',
        style: TextStyle(
          fontSize: 12,
          color: isAvailable ? Colors.green[700] : Colors.red[700],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDateRange(Explore favourite) {
    return Row(
      children: [
        Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            '${favourite.availabilityStatus.bookingRange.from} - ${favourite.availabilityStatus.bookingRange.to}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  void _showSnackBar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor.withOpacity(0.8),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.all(16),
        elevation: 6,
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'DISMISS',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }
}
