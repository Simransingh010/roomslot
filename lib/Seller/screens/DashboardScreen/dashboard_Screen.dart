import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Seller/common/widgets/SellerHome_header.dart';
// import 'package:hill_quest/Seller/common/widgets/SellerHome_header.dart';
import 'package:hill_quest/Seller/common/widgets/drawer/SellerDrawer.dart';
import 'package:hill_quest/Seller/screens/DashboardScreen/widgets/active_packages.dart';
import 'package:hill_quest/Seller/screens/DashboardScreen/widgets/bar_chart_widget.dart';
import 'package:hill_quest/Seller/screens/DashboardScreen/widgets/dashboard_booked_hoardings.dart';
import 'package:hill_quest/Seller/screens/DashboardScreen/widgets/dashboard_card.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/data/remote_service/models/response_models/dashboard_response_model.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final BaseBloc _dashboardBloc = BaseBloc();
  bool _isFirstSplash = true;

  @override
  void initState() {
    super.initState();
    _dashboardBloc.add(GetDashboardEvents());
  }

  void _toggleSplashScreen() {
    setState(() {
      _isFirstSplash = !_isFirstSplash;
    });

    if (_isFirstSplash) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SecondSplashScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => FirstSplashScreen()),
      );
    }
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

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return BlocBuilder<BaseBloc, BaseState>(
      bloc: _dashboardBloc,
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return _buildLoadingAnimation();
        } else if (state is GetDashboardSuccessState) {
          final dashboardData = state.dashboardResponseModel.data;
          return Scaffold(
            drawer: SellerAppDrawer(),
            backgroundColor: dark ? Colors.grey[900] : Colors.white,
            appBar: SellerHomeHeader(toggleSplashCallback: _toggleSplashScreen),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(dark, isSmallScreen),
                    SizedBox(height: size.height * 0.02),
                    _buildEarningsContainer(dark, size, isSmallScreen,
                        dashboardData.earnings.total),
                    SizedBox(height: size.height * 0.02),
                    Center(
                        child: _buildChartCard(dark, dashboardData.earnings)),
                    SizedBox(height: size.height * 0.02),
                    _buildCurrentlyBookedSection(
                        dark, size, isSmallScreen, dashboardData),
                    SizedBox(height: size.height * 0.02),
                    _buildCurrentlyNotBookedSection(
                        dark, size, isSmallScreen, dashboardData),
                    SizedBox(height: size.height * 0.02),
                    _buildSellerAccountDetails(
                        dark, size, isSmallScreen, dashboardData),
                  ],
                ),
              ),
            ),
          );
        } else if (state is BaseErrorState) {
          return Center(child: Text(state.message));
        } else {
          return _buildLoadingAnimation();
        }
      },
    );
  }

  Widget _buildHeader(bool dark, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              'Dashboard',
              style: TextStyle(
                fontSize: isSmallScreen ? 26.0 : 32.0,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : Colors.black,
                letterSpacing: 0.5,
                shadows: [
                  Shadow(
                    blurRadius: 3.0,
                    color: dark ? Colors.black54 : Colors.grey[300]!,
                    offset: Offset(1.0, 1.0),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 8.0),
      ],
    );
  }

  Widget _buildEarningsContainer(
      bool dark, Size size, bool isSmallScreen, int amount) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.03),
      decoration: BoxDecoration(
        color: dark ? Colors.grey[800] : Colors.grey[200],
        borderRadius: BorderRadius.circular(16.0),
      ),
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.01,
        horizontal: size.width * 0.05,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildEarningsColumn(
              'Total Earnings', '₹$amount', dark, isSmallScreen),
          _buildEarningsColumn('Upcoming Payment', 'N/A', dark, isSmallScreen),
        ],
      ),
    );
  }

  Widget _buildEarningsColumn(
      String title, String amount, bool dark, bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isSmallScreen ? 14.0 : 16.0,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            amount,
            style: TextStyle(
              fontSize: isSmallScreen ? 20.0 : 24.0,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard(bool dark, Earnings earnings) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: BarChartWidget(earnings: earnings),
    );
  }

  Widget _buildCurrentlyBookedSection(
      bool dark, Size size, bool isSmallScreen, Data dashboardData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Currently Booked',
            style: TextStyle(
              fontSize: isSmallScreen ? 18.0 : 20.0,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
        ),
        SizedBox(height: size.height * 0.01),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              SizedBox(width: 15),
              DashBoardCard(
                onClick: () => _navigateToScreen(BookedHoardingScreen()),
                title: 'Hoardings',
                subtitle: '${dashboardData.bookings.hoardings}',
                color: Colors.blue.withOpacity(dark ? 0.7 : 0.2),
                textColor: dark ? Colors.white : Colors.black,
              ),
              SizedBox(width: RSizes.spaceBtwItems),
              DashBoardCard(
                title: 'Packages',
                subtitle: '${dashboardData.bookings.packages}',
                color: Colors.green.withOpacity(dark ? 0.7 : 0.2),
                textColor: dark ? Colors.white : Colors.black,
              ),
              SizedBox(width: RSizes.spaceBtwItems),
              DashBoardCard(
                onClick: () => _navigateToScreen(BookedHoardingScreen()),
                title: 'LED Screens',
                subtitle: '${dashboardData.bookings.ledScreens}',
                color: Colors.orange.withOpacity(dark ? 0.7 : 0.2),
                textColor: dark ? Colors.white : Colors.black,
              ),
              SizedBox(width: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentlyNotBookedSection(
      bool dark, Size size, bool isSmallScreen, Data dashboardData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Available Inventory',
            style: TextStyle(
              fontSize: isSmallScreen ? 18.0 : 20.0,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
        ),
        SizedBox(height: size.height * 0.01),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              SizedBox(width: 15),
              DashBoardCard(
                onClick: () => _navigateToScreen(BookedHoardingScreen()),
                title: 'Hoardings',
                subtitle: '${dashboardData.inventory.hoardings.available}',
                color: Colors.blue.withOpacity(dark ? 0.7 : 0.2),
                textColor: dark ? Colors.white : Colors.black,
              ),
              SizedBox(width: RSizes.spaceBtwItems),
              DashBoardCard(
                title: 'LED Screens',
                subtitle: '${dashboardData.inventory.ledScreens.available}',
                color: Colors.orange.withOpacity(dark ? 0.7 : 0.2),
                textColor: dark ? Colors.white : Colors.black,
              ),
              SizedBox(width: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSellerAccountDetails(
      bool dark, Size size, bool isSmallScreen, Data dashboardData) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Subscription Details',
              style: TextStyle(
                fontSize: isSmallScreen ? 18.0 : 20.0,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : Colors.black,
              ),
            ),
          ),
          ActivePackages(),
          SizedBox(height: size.height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDashboardCard(
                title: 'Valid Till',
                subtitle: dashboardData.subscription.validTill,
                dark: dark,
                isSmallScreen: isSmallScreen,
                onTap: () {},
                icon: Icons.calendar_today,
                color: Colors.red,
              ),
              _buildDashboardCard(
                title: 'Package',
                subtitle: dashboardData.subscription.packageName,
                dark: dark,
                isSmallScreen: isSmallScreen,
                onTap: () {},
                icon: Icons.card_membership,
                color: Colors.red,
              ),
            ],
          ),
          SizedBox(height: size.height * 0.15),
        ],
      ),
    );
  }

  Widget _buildDashboardCard({
    required String title,
    required String subtitle,
    required bool dark,
    required bool isSmallScreen,
    required VoidCallback onTap,
    required IconData icon,
    required Color color,
  }) {
    return DashBoardCard(
      onClick: onTap,
      title: title,
      subtitle: subtitle,
      color: color.withOpacity(dark ? 0.7 : 0.2),
      textColor: dark ? Colors.white : Colors.black,
      // icon: icon,
      // iconColor: color,
    );
  }

  void _navigateToScreen(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }
}
