import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/bottom_navigation.dart';
import 'categories_screen.dart';
import 'cart_screen.dart';
import 'account_screen.dart';
import 'notifications_screen.dart';

// Main screen that manages all the tabs
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // keeps track of which tab user tapped
  int _currentIndex = 0;

  // all 5 screens - order must match bottom nav tabs
  final List<Widget> _screens = [
    HomeContent(),
    CategoriesScreen(),
    NotificationsScreen(),
    AccountScreen(),
    CartScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFD),

      // only show appbar when on home tab (index 0)
      appBar: _currentIndex != 0
          ? null
          : PreferredSize(
              preferredSize: Size.fromHeight(110),
              child: Container(
                color: Colors.white,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10.0, vertical: 8.0),
                    child: Column(
                      children: [
                        // top row - flipkart and grocery buttons
                        Row(
                          children: [
                            // flipkart logo button
                            Expanded(
                              child: Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Color(0xFF2874F0),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.shopping_bag,
                                        color: Colors.yellow, size: 18),
                                    SizedBox(width: 4),
                                    Text(
                                      'Flipkart',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            // grocery button
                            Expanded(
                              child: Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF1F3F6),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.shopping_basket,
                                        color: Colors.blue, size: 18),
                                    SizedBox(width: 4),
                                    Text(
                                      'Grocery',
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        // bottom row - brand mall toggle + search bar
                        Row(
                          children: [
                            // brand mall toggle
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Brand Mall',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black12,
                                                blurRadius: 2)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'OFF',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 12),

                            // search bar
                            Expanded(
                              child: Container(
                                height: 42,
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: Color(0xFFF1F3F6),
                                  borderRadius: BorderRadius.circular(4),
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.search,
                                        color: Colors.grey[600], size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Search for products',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

      // show the screen based on which tab is selected
      body: _screens[_currentIndex],

      // bottom navigation bar
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

// -----------------------------------------------
// HomeContent - the scrollable content on home tab
// -----------------------------------------------
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  // controller for swipeable banner
  final PageController _bannerController = PageController();
  int _currentBannerIndex = 0;
  Timer? _bannerTimer;

  // banner image urls
  final List<String> banners = [
    'https://cdn.beebom.com/content/2025/09/flipkart-next-sale.jpg',
    'https://pbs.twimg.com/media/CahoYPCUUAALXHm.jpg',
    'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=1200&auto=format&fit=crop',
    'https://www.couponmoto.com/storage/store/description/flipkart-offers.png',
    'https://img1.paisawapas.com/images/2024/07/05173259/Flipkart-Upcoming-Sale--768x384.jpg',
  ];

  // quick action categories (horizontal row below banner)
  final List<Map<String, dynamic>> categoriesWithIcons = [
    {
      'name': 'SuperCoin',
      'icon': Icons.monetization_on,
      'color': Color(0xFFFFB74D),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'name': 'Coupons',
      'icon': Icons.card_giftcard,
      'color': Color(0xFF66BB6A),
      'bgColor': Color(0xFFE8F5E9),
    },
    {
      'name': 'Plus',
      'icon': Icons.add_circle,
      'color': Color(0xFFFFD600),
      'bgColor': Color(0xFFFFFDE7),
    },
    {
      'name': 'Credit',
      'icon': Icons.credit_card,
      'color': Color(0xFF42A5F5),
      'bgColor': Color(0xFFE3F2FD),
    },
    {
      'name': 'Group Buy',
      'icon': Icons.groups,
      'color': Color(0xFFEF5350),
      'bgColor': Color(0xFFFFEBEE),
    },
    {
      'name': 'Liked',
      'icon': Icons.favorite,
      'color': Color(0xFFEC407A),
      'bgColor': Color(0xFFFCE4EC),
    },
    {
      'name': 'Recently\nViewed',
      'icon': Icons.history,
      'color': Color(0xFF7E57C2),
      'bgColor': Color(0xFFEDE7F6),
    },
    {
      'name': 'Rewards',
      'icon': Icons.emoji_events,
      'color': Color(0xFFFF7043),
      'bgColor': Color(0xFFFBE9E7),
    },
  ];

  // product data for "deals of the day" section
  final List<Map<String, dynamic>> featuredProducts = [
    {
      'name': 'iPhone 15 Pro',
      'originalPrice': 84999.0,
      'discountedPrice': 74999.0,
      'image':
          "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pro-finish-select-202309-6-7inch-naturaltitanium?wid=5120&hei=2880&fmt=jpeg",
      'discount': 12.0,
      'category': 'Mobiles',
      'rating': 4.8,
    },
    {
      'name': 'MacBook Air M2',
      'originalPrice': 99990.0,
      'discountedPrice': 89990.0,
      'image':
          'https://maplestore-stage.s3.amazonaws.com/uat/products/Mac/MacBook-AIr-2023-M2/macbook-air-2023-m2-silver.png',
      'discount': 10.0,
      'category': 'Laptops',
      'rating': 4.7,
    },
    {
      'name': 'Samsung S24 Ultra',
      'originalPrice': 129999.0,
      'discountedPrice': 114999.0,
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzalBHZ-MgK8wizNDGfJYys8Tr-nWQiJB35d6RfN1POvfW7jEW3IAk6k0j0dihOj1wxZw&usqp=CAU',
      'discount': 12.0,
      'category': 'Mobiles',
      'rating': 4.6,
    },
    {
      'name': 'Sony Headphones',
      'originalPrice': 19990.0,
      'discountedPrice': 14990.0,
      'image':
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&auto=format&fit=crop',
      'discount': 25.0,
      'category': 'Audio',
      'rating': 4.5,
    },
  ];

  // product data for trending section
  final List<Map<String, dynamic>> trendingProducts = [
    {
      'name': 'Nike Air Max',
      'originalPrice': 12999.0,
      'discountedPrice': 8999.0,
      'image':
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&auto=format&fit=crop',
      'discount': 31.0,
      'category': 'Footwear',
      'rating': 4.4,
    },
    {
      'name': 'Smart Watch Pro',
      'originalPrice': 19999.0,
      'discountedPrice': 13999.0,
      'image':
          'https://images.unsplash.com/photo-1544117519-31a4b719223d?w=500&auto=format&fit=crop',
      'discount': 30.0,
      'category': 'Wearables',
      'rating': 4.3,
    },
    {
      'name': 'Designer Handbag',
      'originalPrice': 8999.0,
      'discountedPrice': 5999.0,
      'image':
          'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=500&auto=format&fit=crop',
      'discount': 33.0,
      'category': 'Fashion',
      'rating': 4.2,
    },
    {
      'name': 'Gaming Console',
      'originalPrice': 49999.0,
      'discountedPrice': 39999.0,
      'image':
          'https://images.unsplash.com/photo-1606144042614-b2417e99c4e3?w=500&auto=format&fit=crop',
      'discount': 20.0,
      'category': 'Gaming',
      'rating': 4.7,
    },
  ];

  // product data for recommended section
  final List<Map<String, dynamic>> recommendedProducts = [
    {
      'name': 'Wireless Earbuds',
      'originalPrice': 7999.0,
      'discountedPrice': 4999.0,
      'image':
          'https://cdn.pixabay.com/photo/2020/05/14/09/54/earphones-5193970_1280.jpg',
      'discount': 38.0,
      'category': 'Audio',
      'rating': 4.5,
    },
    {
      'name': 'Digital Camera',
      'originalPrice': 45999.0,
      'discountedPrice': 34999.0,
      'image':
          'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=500&auto=format&fit=crop',
      'discount': 24.0,
      'category': 'Electronics',
      'rating': 4.6,
    },
    {
      'name': 'Home Speaker',
      'originalPrice': 12999.0,
      'discountedPrice': 8999.0,
      'image':
          'https://images.unsplash.com/photo-1546435770-a3e426bf472b?w=500&auto=format&fit=crop',
      'discount': 31.0,
      'category': 'Audio',
      'rating': 4.3,
    },
    {
      'name': 'Fitness Tracker',
      'originalPrice': 5999.0,
      'discountedPrice': 3999.0,
      'image':
          'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6?w=500&auto=format&fit=crop',
      'discount': 33.0,
      'category': 'Wearables',
      'rating': 4.4,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startBannerTimer(); // start auto-slide when page loads
  }

  @override
  void dispose() {
    // important: cancel timer to avoid memory leaks
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  // this timer auto-slides the banner every 3 seconds
  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_currentBannerIndex < banners.length - 1) {
        _currentBannerIndex++;
      } else {
        _currentBannerIndex = 0; // go back to first banner
      }

      if (_bannerController.hasClients) {
        _bannerController.animateToPage(
          _currentBannerIndex,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  // update dot indicator when user swipes manually
  void _onBannerPageChanged(int index) {
    setState(() {
      _currentBannerIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var column = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCarousel(),
          _buildQuickCategories(),
          _buildDealsSection('Deals of the Day', featuredProducts),
          _buildDealsSection('Trending Now', trendingProducts),
          _buildBigSavingsBanner(),
          _buildDealsSection('Recommended for You', recommendedProducts),
          SizedBox(height: 20),
        ],
      );
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: column,
    );
  }

  // -- banner carousel with auto slide --
  Widget _buildBannerCarousel() {
    return Container(
      height: 200,
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        children: [
          // swipeable banner images
          PageView.builder(
            controller: _bannerController,
            itemCount: banners.length,
            onPageChanged: _onBannerPageChanged,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(banners[index]),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
              );
            },
          ),

          // dot indicators at bottom
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(banners.length, (index) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentBannerIndex == index
                        ? Colors.white
                        : Colors.white54,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // -- horizontal scrollable category icons --
  Widget _buildQuickCategories() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12),
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12),
        itemCount: categoriesWithIcons.length,
        itemBuilder: (context, index) {
          final category = categoriesWithIcons[index];
          return _buildCategoryItem(category);
        },
      ),
    );
  }

  // single category icon with label
  Widget _buildCategoryItem(Map<String, dynamic> category) {
    return Container(
      width: 72,
      margin: EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // circle icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: category['bgColor'],
              shape: BoxShape.circle,
            ),
            child: Icon(
              category['icon'],
              color: category['color'],
              size: 26,
            ),
          ),
          SizedBox(height: 6),
          // label
          Text(
            category['name'],
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.grey[800],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // -- reusable section with title + horizontal product list --
  // used for deals, trending, and recommended sections
  Widget _buildDealsSection(
      String title, List<Map<String, dynamic>> products) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title row with "view all" button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: AppConstants.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),

          // horizontal scrollable product cards
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return _buildProductCard(products[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // -- single product card --
  Widget _buildProductCard(Map<String, dynamic> product) {
    return Container(
      width: 170,
      margin: EdgeInsets.only(right: 15),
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
          // product image with discount badge
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              image: DecorationImage(
                image: NetworkImage(product['image']),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // discount badge on top-right
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${product['discount'].toInt()}% OFF',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // product name, rating, price
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                // star rating
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14),
                    SizedBox(width: 4),
                    Text(
                      '${product['rating']}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                // price row
                Row(
                  children: [
                    Text(
                      '₹${_formatPrice(product['discountedPrice'])}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green[700],
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      '₹${_formatPrice(product['originalPrice'])}',
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // -- flash deal promotional banner --
  Widget _buildBigSavingsBanner() {
    return Container(
      margin: EdgeInsets.all(16),
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
              'https://images.unsplash.com/photo-1601924582970-9238bcb495d9?w=800&auto=format&fit=crop'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          // gradient overlay so text is readable over image
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: [
              Colors.blue[900]!.withOpacity(0.8),
              Colors.transparent,
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'FLASH DEAL',
                      style: TextStyle(
                        color: Colors.yellow[400],
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Limited Time\nElectronics Sale',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      '24 HOURS ONLY',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // cta button
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.yellow[400],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Grab Now',
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // helper to add commas to price (eg: 74999 -> 74,999)
  String _formatPrice(double price) {
    return price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}