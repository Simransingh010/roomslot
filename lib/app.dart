import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/cart_controller.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/cart_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/home_screen.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/service/messaging_service.dart';
import 'package:hill_quest/utils/theme/theme.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:permission_handler/permission_handler.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  String? _deviceId;
  final messagingService = MessagingService();

  @override
  void initState() {
    super.initState();
    messagingService.init(context).then((value) {
      _getDeviceId();
      _requestNotificationPermission();
    });
  }

  Future<void> _getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    try {
      _deviceId = MessagingService.fcmToken;
      // if (Platform.isAndroid) {
      //   final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      //   _deviceId = androidInfo.id;
      // } else if (Platform.isIOS) {
      //   final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      //   _deviceId = iosInfo.identifierForVendor;
      // }
      print('Device ID: $_deviceId');
      await _sendDeviceIdToApi(_deviceId);
    } catch (e) {
      print('Failed to get device ID: $e');
    }
  }

  Future<void> _requestNotificationPermission() async {
    PermissionStatus status = await Permission.notification.request();

    if (status.isGranted) {
      print('Notification permission granted');
    } else if (status.isDenied) {
      print('Notification permission denied');
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  Future<void> _sendDeviceIdToApi(String? deviceId) async {
    if (deviceId == null) return;
    final url = Uri.parse('https://adocities.com/api/v1/deviceids/post');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'deviceid': deviceId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('Device ID sent successfully');
    } else {
      final responseBody = jsonDecode(response.body);
      if (responseBody['message'] == 'Device ID already exists') {
        print('Device ID already exists');
      } else {
        print('Failed to send device ID: ${response.statusCode}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: RAppTheme.lightTheme,
      darkTheme: RAppTheme.darkTheme,
      home: const MyBottomNavigationBar(),
      initialRoute: '/',
      routes: {
        '/HomeScreen': (context) => const HomeScreen(),
        // SiteBookingScreen.routeName: (context) => const SiteBookingScreen(),
        '/DashboardScreen': (context) => const SellerBottomNavigationBar(),
        '/cart': (context) => const CartScreen(),
      },
      initialBinding: BindingsBuilder(() {
        Get.put(CartController());
      }),
    );
  }
}
