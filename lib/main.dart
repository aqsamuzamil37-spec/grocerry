import 'package:flutter/material.dart';

void main() {
  runApp(const FreshMartApp());
}

// ─── MAIN APP ───────────────────────────────────────────────────────────────

class FreshMartApp extends StatelessWidget {
  const FreshMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Georgia',
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

// ─── COLORS ─────────────────────────────────────────────────────────────────

const Color kGreen = Color(0xFF1B5E20);
const Color kGreenLight = Color(0xFF4CAF50);
const Color kAccent = Color(0xFFF9A825);

// ─── HOME SCREEN ────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAF8),
      body: CustomScrollView(
        slivers: [

          // ── APP BAR ─────────────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: kGreen,
            elevation: 0,
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('🛒', style: TextStyle(fontSize: 18)),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('FreshMart',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800)),
                    Text('Deliver to: Lahore',
                        style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () {},
              ),
              Stack(
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_bag_outlined, color: Colors.white),
                    onPressed: () {},
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: kAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('3',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // ── BODY CONTENT ────────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Search Bar
                Container(
                  margin: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.07),
                          blurRadius: 20,
                          offset: Offset(0, 4)),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search fresh groceries...',
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                      prefixIcon: Icon(Icons.search_rounded, color: kGreenLight),
                      suffixIcon: Container(
                        margin: EdgeInsets.all(8),
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: kGreen,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('Filter',
                            style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                // Hero Banner
                Container(
                  height: 260,
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: kGreen.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: Offset(0, 8)),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800&q=80',
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(color: kGreen),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.65),
                                Colors.black.withValues(alpha: 0.1),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(22, 16, 22, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: kAccent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text('🌿 100% Organic & Fresh',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700)),
                              ),
                              SizedBox(height: 10),
                              Text('Fresh Farm\nGroceries\nDelivered!',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w900,
                                      height: 1.15)),
                              SizedBox(height: 14),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kAccent,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30)),
                                ),
                                child: Text('Shop Now →',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Offer Strip
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      _offerBox(Icons.local_shipping_outlined, 'Free Delivery', 'Above Rs. 999', Color(0xFFE3F2FD), 0),
                      _offerBox(Icons.bolt_outlined, 'Hot Deals', 'Up to 40% off', Color(0xFFFFF3E0), 1),
                      _offerBox(Icons.replay_outlined, 'Easy Return', '7-day return', Color(0xFFE8F5E9), 2),
                    ],
                  ),
                ),

                // Categories Title
                _sectionTitle('Categories'),

                // Categories List
                SizedBox(
                  height: 110,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    children: [
                      _categoryItem('Fruits', 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?w=300&q=80', Color(0xFFFF6B35)),
                      _categoryItem('Vegetables', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=300&q=80', Color(0xFF4CAF50)),
                      _categoryItem('Dairy', 'https://images.unsplash.com/photo-1628088062854-d1870b4553da?w=300&q=80', Color(0xFF2196F3)),
                      _categoryItem('Bakery', 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=300&q=80', Color(0xFFFF9800)),
                      _categoryItem('Meat', 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=300&q=80', Color(0xFFE53935)),
                      _categoryItem('Snacks', 'https://images.unsplash.com/photo-1621939514649-280e2ee25f60?w=300&q=80', Color(0xFF9C27B0)),
                    ],
                  ),
                ),

                // Featured Products Title
                _sectionTitle('Featured Products'),

                // Featured Products List
                SizedBox(
                  height: 230,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                    children: [
                      _productCard('Fresh Apples', 'Rs. 250', '/kg', 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&q=80', 4.8, false),
                      _productCard('Whole Milk', 'Rs. 120', '/L', 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400&q=80', 4.6, false),
                      _productCard('Brown Eggs', 'Rs. 180', '/dz', 'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w=400&q=80', 4.9, false),
                      _productCard('Broccoli', 'Rs. 90', '/500g', 'https://images.unsplash.com/photo-1459411621453-7b03977f4bfc?w=400&q=80', 4.5, false),
                      _productCard('Strawberries', 'Rs. 320', '/box', 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=400&q=80', 4.7, false),
                    ],
                  ),
                ),

                // Promo Banner
                Container(
                  height: 140,
                  margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: Offset(0, 8)),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=800&q=80',
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(color: Color(0xFFFF6B35)),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.6),
                                Colors.transparent,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                    color: kAccent,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text('LIMITED OFFER',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w900)),
                              ),
                              SizedBox(height: 6),
                              Text('Get 20% Off\nFirst Order!',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      height: 1.2)),
                              SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: kGreen,
                                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20)),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text('Claim Now',
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Today's Deals Title
                _sectionTitle("Today's Deals 🔥"),

                // Deals Grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.4,
                  children: [
                    _dealCard('Avocados', 'Rs. 199', '/2 pcs', 'https://images.unsplash.com/photo-1601039641847-7857b994d704?w=400&q=80'),
                    _dealCard('Orange Juice', 'Rs. 150', '/L', 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=400&q=80'),
                    _dealCard('Sourdough', 'Rs. 280', '/loaf', 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400&q=80'),
                    _dealCard('Fresh Tomatoes', 'Rs. 80', '/kg', 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400&q=80'),
                  ],
                ),

                SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: Offset(0, -4)),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (i) => setState(() => selectedIndex = i),
          selectedItemColor: kGreen,
          unselectedItemColor: Colors.grey.shade400,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          unselectedLabelStyle: TextStyle(fontSize: 11),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_border_rounded), label: 'Wishlist'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  // ─── SECTION TITLE ──────────────────────────────────────────────────────
  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
          Text('See all →',
              style: TextStyle(fontSize: 13, color: Color(0xFF4CAF50), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  // ─── OFFER BOX ──────────────────────────────────────────────────────────
  Widget _offerBox(IconData icon, String label, String sub, Color color, int index) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: index < 2 ? 8 : 0),
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: kGreen, size: 26),
            SizedBox(height: 5),
            Text(label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: kGreen)),
            Text(sub,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 9, color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }

  // ─── CATEGORY ITEM ──────────────────────────────────────────────────────
  Widget _categoryItem(String name, String imageUrl, Color color) {
    return Container(
      width: 80,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: color.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: Offset(0, 4)),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: color.withValues(alpha: 0.2),
                  child: Icon(Icons.image_not_supported, color: color),
                ),
              ),
            ),
          ),
          SizedBox(height: 6),
          Text(name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF333333))),
        ],
      ),
    );
  }

  // ─── PRODUCT CARD ───────────────────────────────────────────────────────
  Widget _productCard(String name, String price, String unit, String imageUrl, double rating, bool isFav) {
    return Container(
      width: 155,
      margin: EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 15,
              offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  imageUrl,
                  height: 120,
                  width: 155,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    height: 120,
                    color: Colors.grey.shade100,
                    child: Icon(Icons.image, color: Colors.grey),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    size: 14,
                    color: isFav ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Color(0xFFF9A825), size: 13),
                    SizedBox(width: 2),
                    Text('$rating', style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: price,
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: kGreen)),
                          TextSpan(text: unit,
                              style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                        ],
                      ),
                    ),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: kGreen, shape: BoxShape.circle),
                      child: Icon(Icons.add, color: Colors.white, size: 16),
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

  // ─── DEAL CARD ──────────────────────────────────────────────────────────
  Widget _dealCard(String name, String price, String unit, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 15,
              offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (c, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: Colors.grey.shade100,
                        child: Center(
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: kGreenLight),
                        ),
                      );
                    },
                    errorBuilder: (c, e, s) => Container(
                        color: Colors.grey.shade100,
                        child: Icon(Icons.image_not_supported, color: Colors.grey)),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: Colors.red.shade600,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text('DEAL',
                          style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w900)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('$price$unit',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: kGreen)),
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(color: kGreen, shape: BoxShape.circle),
                      child: Icon(Icons.add, color: Colors.white, size: 14),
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
}