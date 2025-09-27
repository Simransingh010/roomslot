import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/gestures.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_package_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomPackageScreen extends StatefulWidget {
  final BaseBloc _addPackageItemBloc = BaseBloc();
  final String packageName;
  final int packageId;
  final BaseBloc _getPackageItemBloc = BaseBloc();

  CustomPackageScreen({
    Key? key,
    required this.packageName,
    required this.packageId,
  }) : super(key: key);

  @override
  _CustomPackageScreenState createState() => _CustomPackageScreenState();
}

class _CustomPackageScreenState extends State<CustomPackageScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<dynamic> _ledScreens = [];
  List<dynamic> _hoardings = [];
  bool _isLoadingLED = false;
  bool _isLoadingHoarding = false;

  // Add this map to track loading state for each item
  Map<String, bool> _itemLoadingStates = {};

  // Add this set to keep track of added items
  Set<String> _addedItems = Set<String>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadLEDScreens();
    _loadHoardings();

    widget._addPackageItemBloc.stream.listen(
      (state) {
        if (state is AddPackageItemSuccessState) {
          setState(() {
            _addedItems.add(state.itemKey);
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Item added to package successfully',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: EdgeInsets.all(10),
              elevation: 6,
              duration: Duration(seconds: 3),
            ),
          );
        } else if (state is BaseErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to add item: ${state.message}',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: EdgeInsets.all(10),
              elevation: 6,
              duration: Duration(seconds: 3),
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    widget._addPackageItemBloc.close();
    super.dispose();
  }

  Future<void> _loadLEDScreens() async {
    setState(() {
      _isLoadingLED = true;
    });

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String token = prefs.getString('access_token') ?? '';

      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/led_screen_listing'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];
          final List<dynamic> screens = data['items'];
          setState(() {
            _ledScreens =
                screens.where((screen) => screen['step'] == 4).toList();
            _isLoadingLED = false;
          });
        } else {
          throw Exception('Invalid response format');
        }
      } else {
        throw Exception('Failed to load LED screens');
      }
    } catch (e) {
      print('Error loading LED screens: $e');
      setState(() {
        _isLoadingLED = false;
      });
    }
  }

  Future<void> _loadHoardings() async {
    setState(() {
      _isLoadingHoarding = true;
    });

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String token = prefs.getString('access_token') ?? '';

      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/hoarding_listing'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];
          final List<dynamic> hoardings = data['items'];
          setState(() {
            _hoardings =
                hoardings.where((hoarding) => hoarding['step'] == 4).toList();
            _isLoadingHoarding = false;
          });
        } else {
          throw Exception('Invalid response format');
        }
      } else {
        throw Exception('Failed to load hoardings');
      }
    } catch (e) {
      print('Error loading hoardings: $e');
      setState(() {
        _isLoadingHoarding = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: dark ? Colors.black : Colors.grey[300],
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: dark ? Colors.white : Colors.black,
        ),
        title: Text(
          widget.packageName,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: dark ? Colors.white : Colors.black,
          ),
        ),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: Theme.of(context).primaryColor,
            child: TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              labelPadding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.15,
              ),
              tabAlignment: TabAlignment.start,
              dragStartBehavior: DragStartBehavior.start,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.blue,
              ),
              isScrollable: true,
              automaticIndicatorColorAdjustment: true,
              labelColor: Colors.white,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              unselectedLabelColor: dark ? Colors.white : Colors.black,
              unselectedLabelStyle: const TextStyle(),
              tabs: const [
                Tab(text: 'LED Screens'),
                Tab(text: 'Hoardings'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(_ledScreens, _isLoadingLED, 'LED Screen'),
          _buildList(_hoardings, _isLoadingHoarding, 'Hoarding'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _finalizePackage(context),
        icon: Icon(Icons.check),
        label: const Text('Finalize Package'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildList(List<dynamic> items, bool isLoading, String type) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (items.isEmpty) {
      return Center(child: Text('No $type available'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildListItem(items[index], type);
      },
    );
  }

  Widget _buildListItem(dynamic item, String type) {
    String itemKey = '${item['item_id']}_$type';
    bool isAdded = _addedItems.contains(itemKey);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        children: [
          InkWell(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildItemImage(item),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'],
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        _buildItemDetails(item),
                      ],
                    ),
                  ),
                  _buildAddButton(item, type),
                ],
              ),
            ),
          ),
          if (isAdded)
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                  child: Container(
                    color: Colors.white.withOpacity(0.1),
                    child: Center(
                      child: Icon(Icons.check_circle,
                          color: Colors.green, size: 50),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildItemImage(dynamic item) {
    if (item['relatedimages'] != null && item['relatedimages'].isNotEmpty) {
      return Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: NetworkImage(item['relatedimages'][0]['url']),
            fit: BoxFit.cover,
          ),
        ),
      );
    } else {
      return Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(Icons.image, size: 40, color: Colors.grey[400]),
      );
    }
  }

  Widget _buildItemDetails(dynamic item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Size: ${item['width_size']} x ${item['length_size']}'),
        Text('Area: ${item['area_sqft']} sqft'),
        Text('Location: ${item['service_location']}'),
      ],
    );
  }

  Widget _buildAddButton(dynamic item, String type) {
    String itemKey = '${item['item_id']}_$type';
    bool isAdded = _addedItems.contains(itemKey);

    return BlocBuilder<BaseBloc, BaseState>(
      bloc: widget._addPackageItemBloc,
      builder: (context, state) {
        bool isLoading = _itemLoadingStates[itemKey] ?? false;
        if (isLoading) {
          return SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          );
        }
        return IconButton(
          icon: Icon(
            isAdded ? Icons.check_circle : Icons.add_circle,
            color: isAdded ? Colors.grey : Colors.green,
          ),
          onPressed: isAdded ? null : () => _addItemToPackage(item, type),
        );
      },
    );
  }

  void _addItemToPackage(dynamic item, String type) {
    String itemKey = '${item['item_id']}_$type';
    setState(() {
      _itemLoadingStates[itemKey] = true;
    });

    String itemType;
    if (type.toLowerCase() == 'led screen') {
      itemType = 'explore_led_screen';
    } else if (type.toLowerCase() == 'hoarding') {
      itemType = 'explore_hoarding';
    } else {
      print('Unexpected item type: $type');
      return;
    }

    if (item['item_id'] == null) {
      print('Error: Item ID is null');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to add item: Invalid item ID')),
      );
      return;
    }

    final addPackageItemRequestModel = AddPackageItemRequestModel(
      package_id: widget.packageId.toString(),
      item_id: item['item_id'].toString(),
      item_type: itemType,
    );

    print('Adding item to package: ${addPackageItemRequestModel.toString()}');

    widget._addPackageItemBloc.add(AddPackageItemEvents(
      addPackageItemRequestModel: addPackageItemRequestModel,
      itemKey: itemKey, // Pass the itemKey to the event
    ));

    // Update the listener to handle individual item states
    widget._addPackageItemBloc.stream.listen((state) {
      if (state is AddPackageItemSuccessState || state is BaseErrorState) {
        setState(() {
          _itemLoadingStates[itemKey] = false;
        });

        // ... existing success/error handling code ...
      }
    });
  }

  void _finalizePackage(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
          builder: (context) => SellerBottomNavigationBar(
                selectedIndex: 1,
              )),
      (Route<dynamic> route) => false,

      // builder: (context) => PackageFinalScreen(
      //   packageName: widget.packageName,
      //   packageId: widget.packageId.toString(),
      // ),
    );
  }
}
