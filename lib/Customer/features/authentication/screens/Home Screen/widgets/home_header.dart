import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/home_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/NotificationScreen/notification_screen.dart';
import 'package:hill_quest/Seller/screens/subscriptionrequired/subscription_required.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:lottie/lottie.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class HomeHeader extends StatefulWidget implements PreferredSizeWidget {
  final VoidCallback toggleSplashCallback;
  final Function(String) onCitySelected;
  final String initialCity;

  const HomeHeader({
    Key? key,
    required this.toggleSplashCallback,
    required this.onCitySelected,
    required this.initialCity,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  _HomeHeaderState createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;
  List<City> _filteredCities = [];
  OverlayEntry? _overlayEntry;
  List<City> _allCities = [];

  bool _isUserTyping = false; // Defined the _isUserTyping variable
  bool _isLoadingLocation = false;

  // Key for the search container to position the overlay correctly
  final GlobalKey _searchKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialCity);
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onFocusChange);
    _fetchAllCities();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.removeListener(_onFocusChange);
    _searchFocusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _onFocusChange() {
    if (_searchFocusNode.hasFocus) {
      _showOverlay(context);
      _filterCities(_searchController.text);
    } else {
      _removeOverlay();
    }
  }

  Future<void> _fetchAllCities() async {
    try {
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/cities/all'),
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true) {
          setState(() {
            _allCities = (responseData['data'] as List)
                .map((city) => City.fromJson(city))
                .toList();
          });
        } else {
          _showSnackBar('Failed to load cities: ${responseData['message']}');
        }
      } else {
        _showSnackBar(
            'Failed to load cities with status code: ${response.statusCode}');
      }
    } catch (e) {
      _showSnackBar('Error fetching cities: $e');
    }
  }

  void _filterCities(String query) {
    setState(() {
      if (query.isNotEmpty) {
        _filteredCities = _allCities
            .where(
                (city) => city.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      } else {
        _filteredCities = [];
      }
    });

    if (_overlayEntry != null) {
      _overlayEntry!.markNeedsBuild();
    }
  }

  Future<void> _fetchLiveLocation() async {
    // Show dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10.0,
                  offset: const Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 60,
                  width: 60,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).primaryColor),
                    strokeWidth: 5,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Fetching your location...",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Please wait while we determine your current location.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        );
      },
    );

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Navigator.of(context).pop(); // Dismiss the dialog
        _showSnackBar('Location services are disabled.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Navigator.of(context).pop(); // Dismiss the dialog
          _showSnackBar('Location permissions are denied.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Navigator.of(context).pop(); // Dismiss the dialog
        _showSnackBar(
            'Location permissions are permanently denied. Please enable them in settings.');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      Navigator.of(context).pop(); // Dismiss the dialog

      if (placemarks.isNotEmpty) {
        String? cityName = placemarks.first.locality;

        if (cityName != null) {
          _showSnackBar('We are not serving in $cityName at the moment.');
          _selectCity('Hamirpur');
        } else {
          _showSnackBar('Unable to determine the city from your location.');
          _selectCity('Hamirpur');
        }
      } else {
        _showSnackBar('Unable to retrieve address from location.');
        _selectCity('Hamirpur');
      }
    } catch (e) {
      Navigator.of(context).pop(); // Dismiss the dialog
      _showSnackBar('Error fetching live location: $e');
    }
  }

  void _showOverlay(BuildContext context) {
    if (_overlayEntry != null) {
      return;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: _getSearchFieldPosition().dy + _getSearchFieldSize().height + 5,
        left: _getSearchFieldPosition().dx,
        width: _getSearchFieldSize().width,
        child: Material(
          elevation: 8.0,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: InkWell(
                    onTap: _isLoadingLocation ? null : _fetchLiveLocation,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.my_location,
                          size: 16,
                          color: Theme.of(context).primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isLoadingLocation
                              ? 'Fetching...'
                              : 'Use current location',
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (_isLoadingLocation) ...[
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (_filteredCities.isNotEmpty) ...[
                  const Divider(height: 1, thickness: 1),
                  Container(
                    constraints: const BoxConstraints(maxHeight: 250),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredCities.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => _selectCity(_filteredCities[index].name),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _filteredCities[index].name,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context)?.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _selectCity(String city) {
    setState(() {
      _searchController.text = city;
      _filteredCities.clear();
      _isUserTyping = false;
    });
    widget.onCitySelected(city);
    _removeOverlay();
    _searchFocusNode.unfocus(); // Remove keyboard when a city is selected
  }

  Offset _getSearchFieldPosition() {
    final RenderBox renderBox =
        _searchKey.currentContext?.findRenderObject() as RenderBox;
    return renderBox.localToGlobal(Offset.zero);
  }

  Size _getSearchFieldSize() {
    final RenderBox renderBox =
        _searchKey.currentContext?.findRenderObject() as RenderBox;
    return renderBox.size;
  }

  void _showSnackBar(String message) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      action: SnackBarAction(
        label: 'Dismiss',
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
      duration: const Duration(seconds: 4),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    return AppBar(
      iconTheme: IconThemeData(
        color: isDark ? Colors.white : Colors.black,
      ),
      title: Container(
        key: _searchKey,
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          decoration: const InputDecoration(
            hintText: "Search city",
            prefixIcon: Icon(Icons.search),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 10),
          ),
          onChanged: (value) {
            _filterCities(value);
            if (!_searchFocusNode.hasFocus) {
              _showOverlay(context);
            }
          },
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotificationScreen(),
              ),
            );
          },
        ),
        FutureBuilder<String>(
          future: _getUserRole(),
          builder: (context, snapshot) {
            if (snapshot.hasData && snapshot.data!.contains("siteprovider")) {
              return IconButton(
                icon: const Icon(Icons.swap_horiz),
                onPressed: widget.toggleSplashCallback,
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Future<String> _getUserRole() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_role') ?? '';
  }
}

class FirstSplashScreen extends StatelessWidget {
  const FirstSplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MyBottomNavigationBar(),
        ),
      );
    });

    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/gif/consumer.json', // Path to your consumer GIF
          // : 'Consumer Splash Screen',
        ),
      ),
    );
  }
}

class SecondSplashScreen extends StatefulWidget {
  const SecondSplashScreen({Key? key}) : super(key: key);

  @override
  State<SecondSplashScreen> createState() => _SecondSplashScreenState();
}

class _SecondSplashScreenState extends State<SecondSplashScreen> {
  final BaseBloc _dashboardBloc = BaseBloc();

  @override
  void initState() {
    super.initState();
    _checkDashboardAccess();
  }

  Future<void> _checkDashboardAccess() async {
    try {
      _dashboardBloc.add(GetDashboardEvents());
    } catch (e) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionRequiredScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BaseBloc, BaseState>(
      bloc: _dashboardBloc,
      listener: (context, state) {
        if (state is GetDashboardSuccessState) {
          // Check if subscription is active
          if (state.dashboardResponseModel.data.subscription.isActive) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SellerBottomNavigationBar(),
              ),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => SubscriptionRequiredScreen(),
              ),
            );
          }
        } else if (state is BaseErrorState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => SubscriptionRequiredScreen(),
            ),
          );
        }
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/gif/seller.json',
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 20),
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              const Text(
                'Loading dashboard...',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _dashboardBloc.close();
    super.dispose();
  }
}
