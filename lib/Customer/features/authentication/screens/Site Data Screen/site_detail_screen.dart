import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/image_container.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/galleryView.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_favourite_response_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_to_cart_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/detail_screen_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/detail_screen_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/Map_widget.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SiteBookingScreen extends StatefulWidget {
  final Explore? siteData;
  const SiteBookingScreen({Key? key, this.siteData}) : super(key: key);

  static String get routeName => '/SiteBookingScreen';

  @override
  State<SiteBookingScreen> createState() => _SiteBookingScreenState();
}

class _SiteBookingScreenState extends State<SiteBookingScreen> {
  final BaseBloc _detailBloc = BaseBloc();
  final BaseBloc _addtoCartBloc = BaseBloc();
  final BaseBloc _addFavouriteBloc = BaseBloc();
  Explore? siteData;
  DetailScreenResponseModel? detaildata;
  bool isLoading = true;
  String? _message;
  Timer? _messageTimer;

  @override
  void dispose() {
    _messageTimer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    siteData = widget.siteData;
    if (siteData != null) {
      _loadData();
    } else {
      setState(() {
        isLoading = false;
      });
      print("Error: siteData is null");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred. Please try again.')),
      );
    }
  }

  Future<void> _loadData() async {
    try {
      if (siteData != null) {
        _detailBloc.add(
          DetailScreenEvents(
            detailScreenRequestModel: DetailScreenRequestModel(
              item_id: siteData!.id,
              type: siteData?.itemType?.toString() ?? '',
            ),
          ),
        );
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error in _loadData: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'An error occurred while loading data. Please try again.')),
      );
    }
  }

  Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    String? loginStatus = prefs.getString('status');
    bool isLoggedIn = loginStatus == 'success';
    print("User is ${isLoggedIn ? 'logged in' : 'not logged in'}");
    return isLoggedIn;
  }

  Future<int?> _showDurationSelectionDialog(
      BuildContext context, int maxDuration) {
    int selectedDuration = 1;
    return showCupertinoModalPopup<int>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          padding: const EdgeInsets.only(top: 6.0),
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          color: CupertinoColors.systemBackground.resolveFrom(context),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      child: Text('Cancel'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    CupertinoButton(
                      child: Text('Confirm'),
                      onPressed: () =>
                          Navigator.of(context).pop(selectedDuration),
                    ),
                  ],
                ),
                Expanded(
                  child: CupertinoPicker(
                    magnification: 1.22,
                    squeeze: 1.2,
                    useMagnifier: true,
                    itemExtent: 32,
                    scrollController:
                        FixedExtentScrollController(initialItem: 0),
                    onSelectedItemChanged: (int index) {
                      selectedDuration = index + 1;
                    },
                    children: List<Widget>.generate(maxDuration, (int index) {
                      return Center(
                        child: Text(
                          '${index + 1} ${index == 0 ? 'month' : 'months'}',
                          style: const TextStyle(fontSize: 22),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BaseBloc, BaseState>(
      bloc: _detailBloc,
      listener: (context, state) {
        if (state is DetailScreenSuccessState) {
          setState(() {
            detaildata = state.detailScreenResponseModel;
            isLoading = false;
          });
        } else if (state is BaseErrorState) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
        }
      },
      builder: (context, state) {
        if (isLoading) {
          return Scaffold(
            body: _buildShimmerEffect(),
          );
        }

        if (detaildata == null) {
          return Scaffold(
            body: Center(
              child: Text('No data available'),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            actions: [
              _buildActionButton(Icons.favorite_outline, () {}),
              _buildActionButton(Icons.share, () {}),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageSection(context, detaildata),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitleSection(
                          detaildata,
                          Theme.of(context).textTheme.bodyMedium?.color ??
                              Colors.black),
                      SizedBox(height: 16),
                      _buildPriceSection(
                          detaildata,
                          Theme.of(context).brightness == Brightness.dark,
                          Theme.of(context).primaryColor),
                      SizedBox(height: 16),
                      _buildInfoSection(
                          detaildata,
                          Theme.of(context).brightness == Brightness.dark,
                          Theme.of(context).primaryColor),
                      SizedBox(height: 16),
                      _buildActionButtons(context, detaildata!),
                      const SizedBox(height: 16),
                      _buildSalientFeaturesSection(
                          detaildata!,
                          Theme.of(context).brightness == Brightness.dark,
                          Theme.of(context).primaryColor,
                          Theme.of(context).textTheme.bodyMedium?.color ??
                              Colors.black),
                      SizedBox(height: 16),
                      _buildAdditionalInfoSection(
                          Theme.of(context).brightness == Brightness.dark,
                          Theme.of(context).primaryColor,
                          Theme.of(context).textTheme.bodyMedium?.color ??
                              Colors.black),
                      SizedBox(height: 16),
                      _buildMapSection(detaildata!),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerEffect() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.4,
              color: Colors.white,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 24,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: 200,
                    height: 16,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 100,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 80,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 48,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 150,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 100,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 200,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback onPressed) {
    if (icon == Icons.favorite_outline) {
      return BlocConsumer<BaseBloc, BaseState>(
        bloc: _addFavouriteBloc,
        listener: (context, state) {
          if (state is AddFavouriteSuccessState) {
            setState(() {
              detaildata?.data?.isFavourite = true;
            });
            _showMessage('Added to favorites!');
          } else if (state is BaseErrorState) {
            _showMessage('Error: ${state.message}');
          }
        },
        builder: (context, state) {
          bool isFavorite = detaildata?.data?.isFavourite ?? false;
          return IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_outline,
              color:
                  isFavorite ? Colors.pink : Theme.of(context).iconTheme.color,
            ),
            onPressed: () async {
              if (!isFavorite) {
                _addFavouriteBloc.add(
                  AddFavouriteEvents(
                    addFavouriteRequestModel: AddFavouriteRequestModel(
                      itemId: siteData?.id?.toString() ?? '',
                      itemType: siteData?.itemType?.toString() ?? '',
                    ),
                  ),
                );
              } else {
                // Remove from favorites
                final prefs = await SharedPreferences.getInstance();
                final token = prefs.getString('access_token');

                if (token == null) {
                  _showMessage('Token not available. Please log in again.');
                  return;
                }

                final response = await http.post(
                  Uri.parse('https://adocities.com/api/v1/favourites/remove'),
                  headers: {
                    'Authorization': 'Bearer $token',
                    'Content-Type': 'application/x-www-form-urlencoded',
                  },
                  body: {
                    'item_type': siteData?.itemType?.toString() ?? '',
                    'item_id': siteData?.id?.toString() ?? '',
                  },
                );

                if (response.statusCode == 200) {
                  final data = json.decode(response.body);
                  if (data['message'] == 'Favourite removed successfully') {
                    setState(() {
                      detaildata?.data?.isFavourite = false;
                    });
                    _showMessage('Removed from favorites!');
                  } else {
                    _showMessage('Failed to remove from favorites.');
                  }
                } else {
                  _showMessage('Failed to remove from favorites.');
                }
              }
            },
          );
        },
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: IconButton(
          icon: Icon(icon, color: Theme.of(context).iconTheme.color),
          onPressed: onPressed,
        ),
      );
    }
  }

  void _showMessage(String message) {
    setState(() {
      _message = message;
    });
    _messageTimer?.cancel();
    _messageTimer = Timer(Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _message = null;
        });
      }
    });
  }

  Widget _buildImageSection(
      BuildContext context, DetailScreenResponseModel? detailData) {
    return Stack(
      children: [
        detailData?.data?.images?.isNotEmpty == true &&
                detailData!.data!.images![0].url != null
            ? CarouselSlider(
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.4,
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                ),
                items: detailData.data!.images!
                    .map((image) => ImageContainer(
                          imageUrl: image.url!,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.4,
                        ))
                    .toList(),
              )
            : Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.4,
                color: Colors.grey[300],
                child: Center(
                  child: SpinKitPulse(
                    color: Theme.of(context).primaryColor,
                    size: 50.0,
                  ),
                ),
              ),
      ],
    );
  }

  Widget _buildTitleSection(
      DetailScreenResponseModel? detailData, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          detailData?.data?.title ?? 'No Title',
          style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
        ),
        SizedBox(height: 4),
        Text(
          detailData?.data?.location?.city ?? 'No City',
          style: TextStyle(fontSize: 16, color: textColor.withOpacity(0.7)),
        ),
      ],
    );
  }

  Widget _buildInfoSection(DetailScreenResponseModel? detailData,
      bool isDarkMode, Color primaryColor) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow(Icons.calendar_today, 'Duration',
              '${detailData?.data?.priceSettings?.noMonth ?? 'N/A'} months'),
          SizedBox(height: 8),
          _buildInfoRow(
              Icons.date_range,
              'Available from',
              _formatDate(detailData?.data?.availability?.from != null
                  ? DateTime.parse(detailData!.data!.availability!.from!)
                  : null)),
          SizedBox(height: 8),
          _buildInfoRow(
              Icons.date_range,
              'Available to',
              _formatDate(detailData?.data?.availability?.to != null
                  ? DateTime.parse(detailData!.data!.availability!.to!)
                  : null)),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Theme.of(context).primaryColor),
        SizedBox(width: 8),
        Text('$label: ', style: TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }

  Widget _buildPriceSection(DetailScreenResponseModel? detailData,
      bool isDarkMode, Color primaryColor) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDarkMode
              ? [Colors.grey[800]!, Colors.grey[700]!]
              : [Colors.blue[50]!, Colors.blue[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Price',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                if (detailData?.data?.priceSettings != null) ...[
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text:
                              '\u20B9 ${detailData!.data!.priceSettings!.price}',
                          style: TextStyle(
                            color: primaryColor,
                          ),
                        ),
                        TextSpan(
                          text: ' / month',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Duration: ${detailData!.data!.priceSettings!.noMonth} months',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                  ),
                ] else
                  Text(
                    'Price information not available',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                  ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'From average price around this location',
                    style: TextStyle(
                      fontSize: 16,
                      color: isDarkMode ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context, DetailScreenResponseModel detailData) {
    return SizedBox(
      width: double.infinity,
      child: BlocConsumer<BaseBloc, BaseState>(
        bloc: _addtoCartBloc,
        listener: (context, state) {
          if (state is AddToCartSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Item added to cart successfully!')),
            );
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text('Success'),
                  content: Text('Item added to cart!'),
                  actions: <Widget>[
                    TextButton(
                      child: Text('OK'),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                );
              },
            );
          } else if (state is BaseErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
          }
        },
        builder: (context, state) {
          if (detaildata?.data?.isInCart == true ||
              state is AddToCartSuccessState) {
            return ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MyBottomNavigationBar(
                            selectedIndex: 3,
                          )),
                );
              },
              child: Text('Checkout to Cart', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            );
          }
          return ElevatedButton(
            onPressed: state is BaseLoadingState
                ? null
                : () async {
                    bool loggedIn = await isUserLoggedIn();
                    print("loggedIn: $loggedIn");
                    if (loggedIn) {
                      // Check if priceSettings is not empty before accessing it
                      if (detailData?.data?.priceSettings != null) {
                        int? selectedDuration =
                            await _showDurationSelectionDialog(
                          context,
                          detailData!.data!.priceSettings!.noMonth!,
                        );
                        if (selectedDuration != null) {
                          _addtoCartBloc.add(
                            AddToCartEvents(
                              addToCartRequestModel: AddToCartRequestModel(
                                item_id: siteData!.id,
                                type: siteData!.itemType.toString(),
                                quantity: selectedDuration,
                                price: detailData.data!.priceSettings!.price!
                                    .toDouble(),
                                // discount_price: siteData!.price.toDouble(),
                              ),
                            ),
                          );
                          print("Adding to cart:");
                          print("Item ID: ${siteData!.id}");
                          print("Item Type: ${siteData!.itemType}");
                          print("Quantity: $selectedDuration");
                          print(
                              "Price: ${detailData.data!.priceSettings!.price!.toDouble()}");
                          print(
                              "Discount Price: ${siteData!.price.toDouble()}");
                        }
                      } else {
                        // Handle the case when priceSettings is empty
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text('Price information is not available.')),
                        );
                      }
                    } else {
                      bool? shouldLogin = await showCupertinoDialog<bool>(
                        context: context,
                        builder: (BuildContext context) => Theme(
                          data: ThemeData.dark(),
                          child: CupertinoAlertDialog(
                            title: Text('Login Required'),
                            content: Text('Do you want to log in?'),
                            actions: <Widget>[
                              CupertinoDialogAction(
                                child: Text('No'),
                                onPressed: () =>
                                    Navigator.of(context).pop(false),
                              ),
                              CupertinoDialogAction(
                                child: Text('Yes'),
                                onPressed: () =>
                                    Navigator.of(context).pop(true),
                              ),
                            ],
                          ),
                        ),
                      );

                      if (shouldLogin == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LoginScreen()),
                        );
                      }
                    }
                  },
            child: state is BaseLoadingState
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : Text('BOOK NOW', style: TextStyle(fontSize: 18)),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSalientFeaturesSection(DetailScreenResponseModel detailData,
      bool isDarkMode, Color primaryColor, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Salient Features",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          ...(detailData.data?.salientFeatures ?? []).map((feature) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: EdgeInsets.only(top: 6, right: 12),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      feature.featureText ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        color: textColor,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAdditionalInfoSection(
      bool isDarkMode, Color primaryColor, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryColor, width: 1.5),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Additional Information',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
          ),
          SizedBox(height: 8),
          Text(
            'This site offers great amenities and is a perfect choice for families and professionals. The location is prime and provides easy access to the city\'s key areas.',
            style: TextStyle(fontSize: 16, color: textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildMapSection(DetailScreenResponseModel detailData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Location: ${detailData.data?.serviceLocation}',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border:
                Border.all(color: Theme.of(context).primaryColor, width: 1.5),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: MapWidget(
              latitude: detailData.data?.location?.latitude ?? '0',
              longitude: detailData.data?.location?.longitude ?? '0',
            ),
          ),
        ),
      ],
    );
  }
}
