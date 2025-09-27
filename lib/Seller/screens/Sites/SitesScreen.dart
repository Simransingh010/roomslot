import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/Seller/screens/Sites/widgets/hoarding_list.dart';
import 'package:hill_quest/Seller/screens/Sites/widgets/led_list.dart';
import 'package:hill_quest/Seller/screens/Sites/widgets/package_list.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class SiteScreen extends StatefulWidget {
  final String? initialScreenType;
  final String? initialTab;

  const SiteScreen({
    Key? key,
    this.initialScreenType,
    this.initialTab,
  }) : super(key: key);

  @override
  _SiteScreenState createState() => _SiteScreenState();
}

class _SiteScreenState extends State<SiteScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);

    // Set the initial tab based on the initialScreenType
    if (widget.initialScreenType != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (widget.initialScreenType == 'LED') {
          _tabController.animateTo(0);
        } else if (widget.initialScreenType == 'Hoarding') {
          _tabController.animateTo(1);
        }
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: dark ? Colors.black : Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: dark ? Colors.black : Colors.white,
        iconTheme: IconThemeData(
          color: dark ? Colors.white : Colors.black,
        ),
        title: Text(
          'Your Sites',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: dark ? Colors.white : Colors.black,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(65),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: dark ? Colors.grey[900] : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              padding: const EdgeInsets.all(2),
              labelPadding: const EdgeInsets.symmetric(horizontal: 8),
              tabAlignment: TabAlignment.fill,
              isScrollable: false,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.blue,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: dark ? Colors.grey[400] : Colors.grey[700],
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
              tabs: [
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.tv, size: 20),
                      SizedBox(width: 4),
                      Text('LED'),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.view_agenda_outlined, size: 20),
                      SizedBox(width: 4),
                      Text('Hoarding'),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.inventory_2_outlined, size: 20),
                      SizedBox(width: 4),
                      Text('Package'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 16),
        child: TabBarView(
          controller: _tabController,
          children: const [
            LEDList(),
            HoardingList(),
            PackageList(),
          ],
        ),
      ),
    );
  }
}
