import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/common/widgets/drawer/drawer.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/custom_carousel.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/home_header.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/package_sitelist.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/site_list.dart';
import 'package:hill_quest/data/remote_service/models/request_models/homepage_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = '/HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isFirstSplash = true;
  final BaseBloc _homeBloc = BaseBloc();
  final BaseBloc _detailBloc = BaseBloc();
  String? loginStatus;
  String? accessToken;
  String? userName;

  get dark => RHelperFunctions.isDarkMode(context);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  List<City> _allCities = [];
  List<City> _filteredCities = [];
  String _selectedCity = '';
  TextEditingController _searchController =
      TextEditingController(text: 'Hamirpur');
  bool _isUserTyping = false;

  String _selectedOption = 'LED Screens';

  GetHomepageResponseModel? _homeData;

  @override
  void initState() {
    super.initState();
    _loadLoginData();
    _loadSavedCity();
    _checkAndRequestPermissions();
  }

  Future<void> _checkAndRequestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.storage,
      Permission.location,
      Permission.camera,
      Permission.phone,
    ].request();

    statuses.forEach((permission, status) {
      if (!status.isGranted) {
        print('${permission.toString()} is not granted');
        // You can show a dialog here to explain why the permission is needed
      }
    });
  }

  Future<void> _loadSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedCity = prefs.getString('selected_city') ?? 'Hamirpur';
    });
    _loadHomeData(_selectedCity);
  }

  Future<void> _saveSelectedCity(String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_city', city);
    setState(() {
      _selectedCity = city;
    });
  }

  Future<void> _initializeData() async {
    await _fetchCities();
    _loadHomeData(_selectedCity);
  }

  Future<void> _fetchCities([String query = '']) async {
    try {
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/cities/all?query=$query'),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _allCities = (data['data'] as List)
              .map((city) => City.fromJson(city))
              .toList();
          _filteredCities = _allCities;
        });
      }
    } catch (e) {
      print('Error fetching cities: $e');
    }
  }

  void _filterCities(String query) {
    setState(() {
      _filteredCities = _allCities
          .where(
              (city) => city.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _loadHomeData(String city) {
    _homeBloc.add(
      HomepageEvents(
        homepageRequestModel: HomepageRequestModel(city: city),
      ),
    );
    print("HomepageEvents added to _homeBloc with city: $city");
  }

  Future<void> _loadLoginData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      loginStatus = prefs.getString('login_status');
      accessToken = prefs.getString('access_token');
      userName = prefs.getString('user_name') ?? 'User';
    });
    print('Login Status: $loginStatus');
    print('Access Token: $accessToken');
    print('User Name: $userName');
  }

  void _toggleSplashScreen() {
    setState(() {
      _isFirstSplash = !_isFirstSplash;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            _isFirstSplash ? FirstSplashScreen() : SecondSplashScreen(),
      ),
    );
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

  void _onCitySelected(String city) {
    setState(() {
      _selectedCity = city;
    });
    _saveSelectedCity(city);
    _loadHomeData(city);
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      key: _scaffoldKey,
      appBar: HomeHeader(
        toggleSplashCallback: _toggleSplashScreen,
        onCitySelected: _onCitySelected,
        initialCity: _selectedCity,
      ),
      drawer: AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<BaseBloc, BaseState>(
              bloc: _homeBloc,
              builder: (context, state) {
                print("Current state: $state");
                if (state is BaseLoadingState) {
                  return _buildLoadingAnimation();
                } else if (state is HomepageSuccessState) {
                  _homeData = state.getHomepageResponseModel;
                  return _buildHomeContent();
                } else if (state is BaseErrorState) {
                  print(
                      "BaseErrorState received with message: ${state.message}");
                  return Center(
                    child: Text('No data available for this city!')
                        .animate()
                        .fadeIn(duration: 500.ms),
                  );
                } else {
                  return _buildLoadingAnimation();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    if (_homeData == null) {
      return _buildLoadingAnimation();
    }

    // Find carousel data and explore data
    final carouselData = _homeData!.homeScreenItem.firstWhere(
      (item) => item.dataType == 'carousel_premium',
      orElse: () => HomeScreenItem(
        heading: '',
        dataType: '',
        id: 0,
        elementItems: [],
      ),
    );

    final exploreData = _homeData!.homeScreenItem.firstWhere(
      (item) => item.dataType == 'tab_view',
      orElse: () => HomeScreenItem(
        heading: '',
        dataType: '',
        id: 0,
        elementItems: [],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: _buildGreetingText(dark),
                ),
                _buildHighlightsTitle(),
                CustomCarouselSlider(
                  siteData: carouselData.elementItems,
                ),
                const SizedBox(height: RSizes.spaceBtwInputFields),
                _buildHorizontalOptionsList(context, exploreData.elementItems),
                const SizedBox(height: RSizes.spaceBtwInputFields),
                _buildContentBasedOnSelection(context, _homeData!.allData),
              ],
            ),
          ),
        ).animate().fadeIn(duration: 300.ms);
      },
    );
  }

  Widget _buildGreetingText(bool dark) {
    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(color: dark ? Colors.white : Colors.black),
            children: [
              const TextSpan(text: 'Hey ', style: TextStyle(fontSize: 30.0)),
              TextSpan(
                text: userName ?? 'User',
                style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 34.0,
                    fontWeight: FontWeight.bold),
              ),
              const TextSpan(
                  text: ', Let\'s Start Exploring',
                  style: TextStyle(fontSize: 30.0)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    final isDark = RHelperFunctions.isDarkMode(context);
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6),
            spreadRadius: 1,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: "Search a city",
              hintStyle: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600]),
              prefixIcon: Icon(Icons.location_city,
                  color: isDark ? Colors.grey[400] : Colors.grey[600]),
              border: InputBorder.none,
            ),
            onChanged: (value) {
              setState(() {
                _isUserTyping = true;
              });
              _filterCities(value);
            },
          ),
          if (_isUserTyping &&
              _searchController.text.length >= 3 &&
              _filteredCities.isNotEmpty)
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: 200,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _filteredCities.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_filteredCities[index].name),
                    onTap: () {
                      setState(() {
                        _selectedCity = _filteredCities[index].name;
                        _searchController.text = _selectedCity;
                        _filteredCities.clear();
                        _isUserTyping = false;
                      });
                      _loadHomeData(_selectedCity);
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHighlightsTitle() {
    return Container(
      height: RSizes.spaceBtwItems + 5,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 16),
      alignment: Alignment.centerLeft,
      child: const Text(
        'Highlights For You',
        style: TextStyle(
            fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildHorizontalOptionsList(
      BuildContext context, List<ElementItem> options) {
    return Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedOption == options[index].caption;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ConstrainedBox(
              constraints: BoxConstraints.tightFor(width: 120, height: 50),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedOption = options[index].caption;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
                  foregroundColor: isSelected ? Colors.white : Colors.black,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                child:
                    Text(options[index].caption, textAlign: TextAlign.center),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContentBasedOnSelection(BuildContext context, AllData allData) {
    Widget content;
    switch (_selectedOption) {
      case 'Hoardings':
        content = allData.exploreHoarding.isEmpty
            ? _buildEmptyMessage('No hoardings available for this city')
            : SiteList(siteData: allData.exploreHoarding);
        break;
      case 'Packages':
        content = allData.explorePackage.isEmpty
            ? _buildEmptyMessage('No packages available for this city')
            : SiteList(siteData: allData.explorePackage);
        break;
      case 'LED Screens':
      default:
        content = allData.exploreLedScreen.isEmpty
            ? _buildEmptyMessage('No LED screens available for this city')
            : SiteList(siteData: allData.exploreLedScreen);
        break;
    }
    return SizedBox(
      height: 400,
      child: content,
    );
  }

  Widget _buildEmptyMessage(String message) {
    return Center(
      child: Text(
        message,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}

class City {
  final int id;
  final String name;

  City({required this.id, required this.name});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
    );
  }

  @override
  String toString() => name;
}

class SiteData {
  final int id;
  final String title;
  final String serviceLocation;
  final int price;
  final String image;
  final String itemType;

  SiteData({
    required this.id,
    required this.title,
    required this.serviceLocation,
    required this.price,
    required this.image,
    required this.itemType,
  });
}
