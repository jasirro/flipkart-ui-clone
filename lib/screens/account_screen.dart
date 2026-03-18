import 'package:flutter/material.dart';
import '../utils/constants.dart';

// account/profile screen
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          // profile header with gradient background
          SliverAppBar(
            expandedHeight: 180,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppConstants.primaryColor,
                      Color(0xFF2874F0),
                      Color(0xFF1E88E5),
                    ],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 50, left: 20, right: 20),
                  child: Row(
                    children: [
                      // profile photo circle
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          gradient: LinearGradient(
                            colors: [Colors.white, Colors.grey[200]!],
                          ),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 35,
                          color: AppConstants.primaryColor,
                        ),
                      ),
                      SizedBox(width: 16),

                      // user name and phone
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Jabir c',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '+91 •••••8201',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 8),
                            // flipkart plus badge
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.exposure_plus_2_rounded,
                                    color: Colors.yellow,
                                    size: 16,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Flipkart Plus',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // edit profile button
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: Icon(Icons.edit, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // quick action buttons (orders, wishlist, etc)
          SliverToBoxAdapter(child: _buildQuickActions()),

          // account settings section
          SliverToBoxAdapter(child: _buildAccountOptions()),

          // support section
          SliverToBoxAdapter(child: _buildSupportSection()),

          // version and logout
          SliverToBoxAdapter(child: _buildLegalSection()),
        ],
      ),
    );
  }

  // 2x2 grid of quick action buttons
  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.inventory_2_outlined, 'label': 'Orders'},
      {'icon': Icons.favorite_border, 'label': 'Wishlist'},
      {'icon': Icons.card_giftcard, 'label': 'Coupons'},
      {'icon': Icons.headset_mic_outlined, 'label': 'Help Center'},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 3.0,
        ),
        itemCount: actions.length,
        itemBuilder: (context, index) {
          final action = actions[index];
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Icon(
                  action['icon'] as IconData,
                  color: Colors.blue[700],
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  action['label'] as String,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // account settings list
  Widget _buildAccountOptions() {
    final options = [
      {
        'icon': Icons.person_outline,
        'title': 'Personal Information',
        'subtitle': 'Name, mobile number, email',
        'color': Colors.blue,
      },
      {
        'icon': Icons.location_on_outlined,
        'title': 'Addresses',
        'subtitle': '3 saved addresses',
        'color': Colors.green,
      },
      {
        'icon': Icons.credit_card_outlined,
        'title': 'Payments',
        'subtitle': '2 cards, UPI, wallets',
        'color': Colors.orange,
      },
      {
        'icon': Icons.security_outlined,
        'title': 'Login & Security',
        'subtitle': 'Password, 2-step verification',
        'color': Colors.purple,
      },
      {
        'icon': Icons.privacy_tip_outlined,
        'title': 'Privacy Settings',
        'subtitle': 'Data sharing preferences',
        'color': Colors.red,
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // section header
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.settings_outlined,
                  color: Colors.grey[700],
                  size: 22,
                ),
                SizedBox(width: 12),
                Text(
                  'Account Settings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
          // list of setting options
          ...options.map(
            (option) => ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Icon(
                  option['icon'] as IconData,
                  color: option['color'] as Color,
                  size: 20,
                ),
              ),
              title: Text(
                option['title'] as String,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              subtitle: Text(
                option['subtitle'] as String,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              trailing: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // support and help section
  Widget _buildSupportSection() {
    final supportOptions = [
      {
        'icon': Icons.help_outline,
        'title': 'Help Center',
        'color': Colors.blue,
      },
      {
        'icon': Icons.headset_mic_outlined,
        'title': '24x7 Customer Care',
        'color': Colors.green,
      },
      {
        'icon': Icons.description_outlined,
        'title': 'Terms of Use',
        'color': Colors.orange,
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.support_agent_outlined,
                  color: Colors.grey[700],
                  size: 22,
                ),
                SizedBox(width: 12),
                Text(
                  'Support & Legal',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
          ...supportOptions.map(
            (option) => ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Icon(
                  option['icon'] as IconData,
                  color: option['color'] as Color,
                  size: 20,
                ),
              ),
              title: Text(
                option['title'] as String,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              trailing: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // app version + logout button
  Widget _buildLegalSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'App Version',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Flipkart 2025.12.1 • Built with ❤️',
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          SizedBox(height: 16),
          Container(width: double.infinity, height: 1, color: Colors.grey[200]),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.logout, color: Colors.red, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
