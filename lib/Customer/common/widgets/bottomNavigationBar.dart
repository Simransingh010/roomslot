import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/cart_controller.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/cart_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/home_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/user_profile_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/favouriteScreen/favouriteScreen.dart';

class MyBottomNavigationBar extends StatefulWidget {
  final int selectedIndex;

  const MyBottomNavigationBar({Key? key, this.selectedIndex = 0})
      : super(key: key);

  @override
  State<MyBottomNavigationBar> createState() => _MyBottomNavigationBarState();
}

class _MyBottomNavigationBarState extends State<MyBottomNavigationBar> {
  late int _currentIndex;
  late PageController _pageController = PageController();
  final CartController cartController = Get.put(CartController());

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

  @override
  Widget build(BuildContext context) {
    List<Widget> items = [
      Icon(Icons.home, size: 30, color: Colors.white),
      Icon(Icons.favorite_border, size: 30, color: Colors.white),
      Icon(Icons.account_circle, size: 30, color: Colors.white),
      Stack(
        children: [
          Icon(Icons.shopping_cart, size: 30, color: Colors.white),
          Positioned(
            right: 0,
            top: 0,
            child: Obx(() => cartController.itemCount.value > 0
                ? Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.black ,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cartController.itemCount.value}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                : SizedBox.shrink()),
          ),
        ],
      ),
    ];

    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: [
          HomeScreen(),
          FavouriteScreen(),
          UserProfile(),
          CartScreen(),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        color: Colors.blue,
        buttonBackgroundColor: const Color.fromARGB(255, 241, 41, 6),
        backgroundColor: Colors.transparent,
        items: items,
        height: 60,
        index: _currentIndex,
        onTap: (index) {
          _pageController.jumpToPage(index);
        },
        animationDuration: const Duration(milliseconds: 200),
        animationCurve: Curves.easeInOut,
      ),
    );
  }
}
