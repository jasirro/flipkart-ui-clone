import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Flipkart';
  
  // Colors - CORRECTED
  static const Color primaryColor = Color(0xFF2874F0);
  static const Color secondaryColor = Color(0xFFFB641B);
  static const Color backgroundColor = Color(0xFFF1F3F6);
  static const Color white = Colors.white;
  
  // Categories - CORRECTED
  static final List<Map<String, dynamic>> categories = [
    {'name': 'Grocery', 'icon': Icons.shopping_basket, 'color': Colors.green},
    {'name': 'Mobiles', 'icon': Icons.smartphone, 'color': Colors.blue},
    {'name': 'Fashion', 'icon': Icons.shopping_bag, 'color': Colors.pink},
    {'name': 'Electronics', 'icon': Icons.electrical_services, 'color': Colors.orange},
    {'name': 'Home', 'icon': Icons.home, 'color': Colors.purple},
    {'name': 'Appliances', 'icon': Icons.kitchen, 'color': Colors.teal},
    {'name': 'Toys & Baby', 'icon': Icons.toys, 'color': Colors.amber},
    {'name': 'Sports', 'icon': Icons.sports_baseball, 'color': Colors.red},
    {'name': 'Medicines', 'icon': Icons.medical_services, 'color': Colors.deepOrange},
  ];
}