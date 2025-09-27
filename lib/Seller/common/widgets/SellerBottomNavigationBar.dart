import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/user_profile_screen.dart';
import 'package:hill_quest/Seller/common/widgets/drawer/seller_profile.dart';
import 'package:hill_quest/Seller/screens/DashboardScreen/dashboard_screen.dart';
import 'package:hill_quest/Seller/screens/Sites/SitesScreen.dart';

class SellerBottomNavigationBar extends StatefulWidget {
  final int selectedIndex;
  final String? initialScreenType;
  final String? initialTab;

  const SellerBottomNavigationBar({
    Key? key,
    this.selectedIndex = 0,
    this.initialScreenType,
    this.initialTab,
  }) : super(key: key);

  @override
  State<SellerBottomNavigationBar> createState() =>
      _SellerBottomNavigationBarState();
}

class _SellerBottomNavigationBarState extends State<SellerBottomNavigationBar>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late int _currentIndex;
  late PageController _pageController;
  final GlobalKey<State<SiteScreen>> _siteScreenKey =
      GlobalKey<State<SiteScreen>>();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.selectedIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void switchToLEDScreen() {
    setState(() {
      _currentIndex = 1;
    });
    // Switch to LED tab within SiteScreen
    if (_siteScreenKey.currentState != null) {
      (_siteScreenKey.currentState as dynamic).setCurrentTab('led');
    }
  }

  @override
  void didUpdateWidget(covariant SellerBottomNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != _currentIndex) {
      setState(() {
        _currentIndex = widget.selectedIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    const items = [
      Icon(Icons.home, size: 30),
      Icon(Icons.location_city, size: 30),
      Icon(Icons.account_circle, size: 30),
    ];

    return PopScope(
      onPopInvoked: (bool result) {
        if (_currentIndex != 2) {
          setState(() {
            _currentIndex = 2;
          });
          _pageController.jumpToPage(2);
        }
      },
      child: Scaffold(
        extendBody: true,
        body: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          children: [
            const DashboardScreen(),
            SiteScreen(
                key: _siteScreenKey,
                initialScreenType: widget.initialScreenType,
                initialTab: widget.initialTab),
            SellerProfile(),
          ],
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          child: CurvedNavigationBar(
            color: Colors.blue.withOpacity(0.65),
            buttonBackgroundColor: const Color.fromARGB(255, 241, 41, 6),
            backgroundColor: Colors.transparent,
            items: items,
            height: 60,
            index: _currentIndex,
            onTap: (index) {
              _pageController.jumpToPage(index);
            },
            animationDuration: const Duration(milliseconds: 150),
            animationCurve: Curves.easeInOut,
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
