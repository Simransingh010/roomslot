import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: dark ? Colors.grey[900] : Colors.grey[100],
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: dark ? Colors.white : Colors.black,
            // Use the color defined in the current AppBar's icon theme
          ),
          title: Text(
            'Notifications',
            style: TextStyle(
                fontSize: 20, color: dark ? Colors.white : Colors.black),
          ),
          bottom: TabBar(
            dividerColor: Colors.transparent,
            labelPadding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.15,
            ),
            tabAlignment: TabAlignment.start,
            dragStartBehavior: DragStartBehavior.start,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(50), color: Colors.blue),
            isScrollable: true,
            automaticIndicatorColorAdjustment: true,
            labelColor: Colors.white,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            unselectedLabelColor: dark ? Colors.white : Colors.black,
            unselectedLabelStyle: const TextStyle(),
            tabs: [
              Tab(text: 'Bought'),
              Tab(text: 'Your Listings'), // Add more tabs if needed
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildNotificationList(context, 'Bought'),
            _buildNotificationList(context, 'Your Listings'),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList(BuildContext context, String category) {
    final dark = RHelperFunctions.isDarkMode(context);

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 5, // Static number of notifications
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _buildNotificationCard(context, index, category);
      },
    );
  }

  Widget _buildNotificationCard(
      BuildContext context, int index, String category) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: dark ? Colors.grey[800] : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: _getRandomColor(),
          child: Icon(_getRandomIcon(), color: Colors.white),
        ),
        title: Text(
          _getNotificationTitle(index, category),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: dark ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              _getNotificationContent(index, category),
              style:
                  TextStyle(color: dark ? Colors.grey[300] : Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              '${_getRandomTime()} ago',
              style: TextStyle(
                color: dark ? Colors.grey[400] : Colors.grey[700],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods for generating random notification data
  Color _getRandomColor() {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red
    ];
    return colors[DateTime.now().microsecond % colors.length];
  }

  IconData _getRandomIcon() {
    final icons = [
      Icons.shopping_cart,
      Icons.local_offer,
      Icons.notifications,
      Icons.star,
      Icons.message
    ];
    return icons[DateTime.now().microsecond % icons.length];
  }

  String _getNotificationTitle(int index, String category) {
    if (category == 'Bought') {
      return 'Purchase Confirmation #${1000 + index}';
    } else {
      return 'New Inquiry for Listing #${2000 + index}';
    }
  }

  String _getNotificationContent(int index, String category) {
    if (category == 'Bought') {
      return 'Your order for Item ${index + 1} has been confirmed and is being processed.';
    } else {
      return 'A potential buyer has shown interest in your listed item. Check your messages for details.';
    }
  }

  String _getRandomTime() {
    final times = ['2 min', '15 min', '1 hour', '3 hours', '1 day'];
    return times[DateTime.now().microsecond % times.length];
  }
}
