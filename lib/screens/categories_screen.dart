import 'package:flutter/material.dart';
import '../utils/constants.dart';

// categories page - shows all product categories in a grid
class CategoriesScreen extends StatelessWidget {
  // two sections of categories
  final List<Map<String, dynamic>> categorySections = [
    {
      'title': 'Popular Categories',
      'categories': [
        {
          'name': 'Smartphones',
          'image':
              'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=400',
          'color': Colors.blue,
          'icon': Icons.smartphone,
        },
        {
          'name': 'Fashion',
          'image':
              'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=400',
          'color': Colors.pink,
          'icon': Icons.shopping_bag,
        },
        {
          'name': 'Electronics',
          'image':
              'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400',
          'color': Colors.orange,
          'icon': Icons.electrical_services,
        },
        {
          'name': 'Home & Kitchen',
          'image':
              'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
          'color': Colors.green,
          'icon': Icons.home,
        },
        {
          'name': 'Beauty',
          'image':
              'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400',
          'color': Colors.purple,
          'icon': Icons.face,
        },
        {
          'name': 'Toys & Baby',
          'image':
              'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?w=400',
          'color': Colors.amber,
          'icon': Icons.toys,
        },
      ],
    },
    {
      'title': 'More Categories',
      'categories': [
        {
          'name': 'Sports',
          'image':
              'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
          'color': Colors.red,
          'icon': Icons.sports_baseball,
        },
        {
          'name': 'Grocery',
          'image':
              'https://images.unsplash.com/photo-1542838132-92c53300491e?w=400',
          'color': Colors.lightGreen,
          'icon': Icons.shopping_basket,
        },
        {
          'name': 'Medicines',
          'image':
              'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=400',
          'color': Colors.deepOrange,
          'icon': Icons.medical_services,
        },
        {
          'name': 'Books',
          'image':
              'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=400',
          'color': Colors.brown,
          'icon': Icons.menu_book,
        },
        {
          'name': 'Automotive',
          'image':
              'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=400',
          'color': Colors.blueGrey,
          'icon': Icons.directions_car,
        },
        {
          'name': 'Travel',
          'image':
              'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=400',
          'color': Colors.teal,
          'icon': Icons.flight,
        },
      ],
    },
  ];

  CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // no scaffold here because this is inside HomeScreen's scaffold
    return Container(
      color: AppConstants.backgroundColor,
      child: ListView.builder(
        itemCount: categorySections.length,
        itemBuilder: (context, sectionIndex) {
          final section = categorySections[sectionIndex];
          return _buildCategorySection(section['title'], section['categories']);
        },
      ),
    );
  }

  // builds one section (title + grid of category cards)
  Widget _buildCategorySection(
    String title,
    List<Map<String, dynamic>> categories,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.85,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return CategoryCardWithImage(
              name: category['name'],
              image: category['image'],
              color: category['color'],
              icon: category['icon'],
            );
          },
        ),
        SizedBox(height: 16),
      ],
    );
  }
}

// card widget for each category - shows image with fallback icon
class CategoryCardWithImage extends StatelessWidget {
  final String name;
  final String image;
  final Color color;
  final IconData icon;

  const CategoryCardWithImage({
    super.key,
    required this.name,
    required this.image,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            // image section - takes 3/4 of the card height
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                    // if image fails to load, show icon instead
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: color.withOpacity(0.2),
                        child: Center(
                          child: Icon(icon, color: color, size: 40),
                        ),
                      );
                    },
                    // show loading spinner while image loads
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(color),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            // category name
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
