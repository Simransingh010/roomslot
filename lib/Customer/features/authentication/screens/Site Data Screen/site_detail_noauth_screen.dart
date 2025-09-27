import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/galleryView.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/data/remote_service/models/request_models/no_auth_detail_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/no_auth_detail_response_model.dart';
import 'package:shimmer/shimmer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/Map_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';

class NoAuthSiteBookingScreen extends StatefulWidget {
  final Explore siteData;

  const NoAuthSiteBookingScreen({Key? key, required this.siteData})
      : super(key: key);

  static String get routeName => '/NoAuthSiteBookingScreen';

  @override
  State<NoAuthSiteBookingScreen> createState() =>
      _NoAuthSiteBookingScreenState();
}

class _NoAuthSiteBookingScreenState extends State<NoAuthSiteBookingScreen> {
  final BaseBloc _noauthdetailBloc = BaseBloc();
  Explore? siteData;
  NoAuthDetailResponseModel? detaildata;
  bool isFavorite = false;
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
      print("Error: siteData is null");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred. Please try again.')),
      );
    }
  }

  Future<void> _loadData() async {
    try {
      if (siteData != null) {
        _noauthdetailBloc.add(
          NoAuthDetailEvents(
            noAuthDetailRequestModel: NoAuthDetailRequestModel(
              item_id: siteData!.id.toString(),
              item_type: siteData?.itemType.toString() ?? '',
            ),
          ),
        );
      }
    } catch (e) {
      print("Error in _loadData: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'An error occurred while loading data. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        actions: [
          _buildActionButton(Icons.favorite_outline, () {}),
          _buildActionButton(Icons.share, () {}),
        ],
      ),
      body: Stack(
        children: [
          siteData == null
              ? Center(
                  child: Text('No data available',
                      style: TextStyle(color: textColor)))
              : BlocBuilder<BaseBloc, BaseState>(
                  bloc: _noauthdetailBloc,
                  builder: (context, state) {
                    if (state is BaseLoadingState) {
                      return Center(
                        child: Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Column(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 200,
                                color: Colors.white,
                              ),
                              SizedBox(height: 16),
                              Container(
                                width: double.infinity,
                                height: 24,
                                color: Colors.white,
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: List.generate(
                                  4,
                                  (_) => Expanded(
                                    child: Container(
                                      height: 80,
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16),
                              Container(
                                width: double.infinity,
                                height: 48,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      );
                    } else if (state is BaseErrorState) {
                      return Center(
                          child: Text('Error: ${state.message}',
                              style: TextStyle(color: textColor)));
                    } else if (state is NoAuthDetailSuccessState) {
                      final detailData = state.noAuthDetailResponseModel;
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildImageSection(context, detailData),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildTitleSection(detailData, textColor),
                                  SizedBox(height: 16),
                                  _buildPriceSection(
                                      detailData, isDarkMode, primaryColor),
                                  SizedBox(height: 16),
                                  _buildInfoSection(
                                      detailData, isDarkMode, primaryColor),
                                  SizedBox(height: 16),
                                  _buildActionButtons(context, detailData),
                                  const SizedBox(height: 16),
                                  _buildSalientFeaturesSection(detailData,
                                      isDarkMode, primaryColor, textColor),
                                  SizedBox(height: 16),
                                  _buildAdditionalInfoSection(
                                      isDarkMode, primaryColor, textColor),
                                  SizedBox(height: 16),
                                  _buildMapSection(detailData),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return Center(
                        child: Text('No data available',
                            style: TextStyle(color: textColor)));
                  },
                ),
          if (_message != null)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _message!,
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: IconButton(
        icon: Icon(icon, color: Theme.of(context).iconTheme.color),
        onPressed: () => _showLoginDialog(
            icon == Icons.favorite_outline ? 'favorite' : 'share'),
      ),
    );
  }

  void _showLoginDialog(String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Login Required'),
          content: Text(
              'Please log in first to ${action == 'favorite' ? 'add to favorites' : 'share'}.'),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Login'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ],
        );
      },
    );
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
      BuildContext context, NoAuthDetailResponseModel detailData) {
    return Stack(
      children: [
        detailData.data.images.isNotEmpty
            ? CarouselSlider.builder(
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.4,
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                ),
                itemCount: detailData.data.images.length,
                itemBuilder: (context, index, realIndex) {
                  return CachedNetworkImage(
                    imageUrl: detailData.data.images[index].url,
                    fit: BoxFit.cover,
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.4,
                    placeholder: (context, url) => ShimmerLoading(),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  );
                },
              )
            : ShimmerLoading(),
      ],
    );
  }

  Widget _buildTitleSection(
      NoAuthDetailResponseModel detailData, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          detailData.data.title ?? 'No Title',
          style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
        ),
        SizedBox(height: 4),
        Text(
          detailData.data.location.city ?? 'No City',
          style: TextStyle(fontSize: 16, color: textColor.withOpacity(0.7)),
        ),
      ],
    );
  }

  Widget _buildInfoSection(NoAuthDetailResponseModel detailData,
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
              '${detailData.data.priceSettings.noMonth} months'),
          SizedBox(height: 8),
          _buildInfoRow(Icons.date_range, 'Available from',
              _formatDate(detailData.data.availability.from)),
          SizedBox(height: 8),
          _buildInfoRow(Icons.date_range, 'Available to',
              _formatDate(detailData.data.availability.to)),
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

  Widget _buildPriceSection(NoAuthDetailResponseModel detailData,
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
                if (detailData.data.priceSettings.price != 0) ...[
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: '\u20B9 ${detailData.data.priceSettings.price}',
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
                    'Duration: ${detailData.data.priceSettings.noMonth} months',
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
      BuildContext context, NoAuthDetailResponseModel detailData) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _showLoginDialog('book'),
        child: Text('BOOK NOW', style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildSalientFeaturesSection(NoAuthDetailResponseModel detailData,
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
          ...detailData.data.salientFeatures.map((feature) {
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
                      feature.featureText,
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

  Widget _buildMapSection(NoAuthDetailResponseModel detailData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Location: ${detailData.data.serviceLocation}',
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
              latitude: detailData.data.location.latitude,
              longitude: detailData.data.location.longitude,
            ),
          ),
        ),
      ],
    );
  }
}

class ShimmerLoading extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.4,
        color: Colors.white,
      ),
    );
  }
}
