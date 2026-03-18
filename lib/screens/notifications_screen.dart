import 'package:flutter/material.dart';
import '../utils/constants.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppConstants.backgroundColor,
        appBar: AppBar(
          title: Text('Notifications(3)'),
          backgroundColor: AppConstants.primaryColor,
          bottom: TabBar(
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Offers'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              children: [
                _buildNotificationItem(
                  'Your Coins are Expiring!',
                  'Use Them to Grab All Your Favourite Products & Avail Extra Discounts on Sale Prices & More',
                  '2 days ago',
                ),
                _buildNotificationItem(
                  'Atta, Rice, Oil. Up to 50% Off!',
                  'No min. order value! Avail Free Shipping on order value of Min ₹600 Shop Now >',
                  '3 days ago',
                ),
                _buildNotificationItem(
                  'Up to 60% Off | Headphones & Earphones',
                  'Wireless, wired, in-car, on car, noise cancellation - we got them all. Pick yours now at an amazing price!',
                  '6 days ago',
                ),
              ],
            ),
            
            Center(
              child: Text('No offers available'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(String title, String message, String time) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 8),
            Text(
              time,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}