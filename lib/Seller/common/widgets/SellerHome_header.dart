import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/Seller/screens/chat_screen.dart/chat_gemini.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:lottie/lottie.dart';

class SellerHomeHeader extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback toggleSplashCallback;

  const SellerHomeHeader({
    super.key,
    required this.toggleSplashCallback,
  });

  @override
  Size get preferredSize => const Size.fromHeight(40);

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return Builder(
      builder: (BuildContext context) {
        return AppBar(
          title: Text(
            'Dashboard',
            style: TextStyle(
              fontSize: RSizes.fontSizeLg + 2,
            ),
          ),
          // centerTitle: true,
          iconTheme: IconThemeData(
            color: isDark ? Colors.white : Colors.black,
          ),
          toolbarHeight: 40,
          leadingWidth: MediaQuery.of(context).size.width * 0.3,
          leading: Row(
            children: [
              SizedBox(
                width: RSizes.borderRadiusLg,
              ),
              IconButton(
                icon: Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              SizedBox(
                width: RSizes.borderRadiusLg,
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.swap_horiz),
              onPressed: toggleSplashCallback,
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatGemini(),
                  ),
                );
              },
              icon: Image.asset('assets/logos/customer_care.png'),
            ),
          ],
        );
      },
    );
  }
}

class FirstSplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MyBottomNavigationBar(),
        ),
      );
    });

    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/gif/consumer.json', // Path to your consumer GIF
          // semanticsLabel: 'Consumer Splash Screen',
        ),
      ),
    );
  }
}

class SecondSplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SellerBottomNavigationBar(),
        ),
      );
    });

    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/gif/seller.json', // Path to your seller GIF
          // semanticsLabel: 'Seller Splash Screen',
        ),
      ),
    );
  }
}

// class FirstBottomNavScreen extends StatefulWidget {
//   @override
//   _FirstBottomNavScreenState createState() => _FirstBottomNavScreenState();
// }

// class _FirstBottomNavScreenState extends State<FirstBottomNavScreen> {
//   int _selectedIndex = 0;

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('First Bottom Navigation')),
//       body: Center(
//         child: _selectedIndex == 0
//             ? Text('Home Page', style: TextStyle(fontSize: 24))
//             : _selectedIndex == 1
//                 ? Text('Business Page', style: TextStyle(fontSize: 24))
//                 : Text('School Page', style: TextStyle(fontSize: 24)),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.business),
//             label: 'Business',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.school),
//             label: 'School',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.amber[800],
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }

// class SecondBottomNavScreen extends StatefulWidget {
//   @override
//   _SecondBottomNavScreenState createState() => _SecondBottomNavScreenState();
// }

// class _SecondBottomNavScreenState extends State<SecondBottomNavScreen> {
//   int _selectedIndex = 0;

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Second Bottom Navigation')),
//       body: Center(
//         child: _selectedIndex == 0
//             ? Text('Camera Page', style: TextStyle(fontSize: 24))
//             : _selectedIndex == 1
//                 ? Text('Chat Page', style: TextStyle(fontSize: 24))
//                 : Text('Profile Page', style: TextStyle(fontSize: 24)),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.camera),
//             label: 'Camera',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.chat),
//             label: 'Chat',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.account_circle),
//             label: 'Profile',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.blue[800],
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }

// class NotificationScreen extends StatelessWidget {
//   final List<NotificationModel> notifications;

//   NotificationScreen({required this.notifications});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Notifications')),
//       body: Center(child: Text('Notification Screen')),
//     );
//   }
// }

// class CartScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Cart')),
//       body: Center(child: Text('Cart Screen')),
//     );
//   }
// }

// class AddSiteScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add Site')),
//       body: Center(child: Text('Add Site Screen')),
//     );
//   }
// }

// class NotificationModel {
//   static List<NotificationModel> notifications = [];
// }

// class RSizes {
//   static const borderRadiusLg = 16.0;
// }

// class RTexts {
//   static const locationHome = 'Home Location';
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/AddSiteScreen/AddSiteScreen.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/CartScreen/cart_screen.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/NotificationScreen/notification_screen.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/UserScreen/user_profile_screen.dart';
// import 'package:hill_quest/Costumer/models/notifications_model.dart';
// import 'package:hill_quest/utils/constants/image_strings.dart';
// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:hill_quest/utils/constants/text_strings.dart';
// import 'package:hill_quest/utils/helpers/helper_functions.dart';

// class SellerHomeHeader extends StatelessWidget implements PreferredSizeWidget {
//   const SellerHomeHeader({
//     super.key,
//   });

//   @override
//   Size get preferredSize => const Size.fromHeight(40);
//   @override
//   Widget build(BuildContext context) {
//     final ThemeData theme = Theme.of(context);
//     final bool isDark = theme.brightness == Brightness.dark;
//     return Builder(
//       builder: (BuildContext context) {
//         return AppBar(
//           iconTheme: IconThemeData(
//             color: isDark ? Colors.white : Colors.black,
//             // Use the color defined in the current AppBar's icon theme
//           ),
//           toolbarHeight: 40,
//           leadingWidth: MediaQuery.of(context).size.width * 0.6,
//           leading: Row(
//             children: [
//               const SizedBox(
//                 width: RSizes.borderRadiusLg,
//               ),
//               IconButton(
//                 icon: Icon(Icons.menu),
//                 onPressed: () => Scaffold.of(context).openDrawer(),
//               ),
//               const SizedBox(
//                 width: RSizes.borderRadiusLg,
//               ),
//               Container(
//                 height: MediaQuery.of(context).size.width * 0.1,
//                 width: MediaQuery.of(context).size.width * 0.4,
//                 decoration: BoxDecoration(
//                   border: Border.all(width: 1),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Center(
//                   child: Row(
//                     children: [
//                       Icon(
//                         Icons.location_on,
//                         size: MediaQuery.of(context).size.height * .023,
//                       ),
//                       Text(
//                         RTexts.locationHome,
//                         style: TextStyle(fontSize: 13),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             InkWell(
//               onTap: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => NotificationScreen(
//                         notifications: NotificationModel.notifications,
//                       ),
//                     ));
//               },
//               child: CircleAvatar(
//                 child: Icon(Icons.notifications),
//               ),
//             ),
//             // CartScreen
//             IconButton(
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => CartScreen(),
//                     ));
//               },
//               icon: Icon(Icons.shopping_cart),
//             ),

//             IconButton(
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => AddSiteScreen(),
//                     ));
//               },
//               icon: Icon(Icons.add),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
