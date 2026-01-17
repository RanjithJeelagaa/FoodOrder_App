// ...existing code...
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  // Generate a large menu (60 items) programmatically to avoid manual repetition
  List<Map<String, dynamic>> buildMenuItems() {
    final List<Map<String, dynamic>> result = [];
    final categories = {
      'Biryani': [
        'Hyderabadi Biryani',
        'Ambur Biryani',
        'Kolkata Biryani',
        'Lucknowi Biryani',
        'Chettinad Biryani',
        'Malabar Biryani',
      ],
      'KFC': ['Zinger Burger', 'Hot Shot', 'Chicken Popcorn', 'Classic Burger'],
      'Pizza': [
        'Margherita',
        'Pepperoni',
        'BBQ Chicken',
        'Veggie Supreme',
        'Four Cheese',
      ],
      'Indian': ['Paneer Tikka', 'Butter Naan', 'Dal Makhani', 'Aloo Paratha'],
      'Dessert': ['Chocolate Cake', 'Gulab Jamun', 'Rasmalai', 'Brownie'],
      'FastFood': ['Veg Burger', 'Fries', 'Wrap', 'Hotdog'],
    };

    final imageUrls = {
      'Biryani':
          'https://images.unsplash.com/photo-1604908177522-8a2e3d1f4f7b?auto=format&fit=crop&w=800&q=80',
      'KFC':
          'https://images.unsplash.com/photo-1606756791111-4d7e0b6fcee6?auto=format&fit=crop&w=800&q=80',
      'Pizza':
          'https://images.unsplash.com/photo-1548365328-8b8490b6b7e7?auto=format&fit=crop&w=800&q=80',
      'Indian':
          'https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=800&q=80',
      'Dessert':
          'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=80',
      'FastFood':
          'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80',
    };

    int counter = 1;
    categories.forEach((cat, names) {
      for (var name in names) {
        // create few variations to reach >50 items
        for (int v = 0; v < 3; v++) {
          result.add({
            'id': counter,
            'name': v == 0 ? name : '$name ${v + 1}',
            'image': imageUrls[cat],
            'price': 100 + (counter % 10) * 25, // varied price
            'quality': (v == 0)
                ? 'Premium'
                : (v == 1)
                ? 'Fresh'
                : 'Chef Special',
            'quantity': (cat == 'Pizza'
                ? 'Medium'
                : (cat == 'Biryani'
                      ? '350g'
                      : (cat == 'Dessert' ? '1 pc' : '1 pc'))),
            'nearRestaurants': [
              'Nearby ${counter % 5 + 1}',
              'Nearby ${counter % 7 + 1}',
            ],
            'category': cat,
          });
          counter++;
        }
      }
    });

    // Ensure at least 60 items
    while (result.length < 60) {
      result.add({
        'id': counter,
        'name': 'Special Item $counter',
        'image': imageUrls.values.toList()[counter % imageUrls.length],
        'price': 150 + (counter % 8) * 20,
        'quality': 'Special',
        'quantity': '1 pc',
        'nearRestaurants': ['Local ${counter % 3 + 1}'],
        'category': 'Special',
      });
      counter++;
    }

    return result;
  }

  late final List<Map<String, dynamic>> menuItems = buildMenuItems();

  late final List<Map<String, dynamic>> discounts = [
    // create discount tiles from some menu items (first 8 unique picks)
    for (var i = 0; i < 8 && i < menuItems.length; i++)
      {...menuItems[i], 'discount': (10 + (i * 5)).toString() + '% OFF'},
  ];

  String selectedFilter = 'Prices';

  List<Map<String, dynamic>> get filteredMenu {
    List<Map<String, dynamic>> list = List.from(menuItems);

    // apply search
    final query = _searchController.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      list = list
          .where(
            (item) => (item['name'] as String).toLowerCase().contains(query),
          )
          .toList();
    }

    // apply simple filters
    if (selectedFilter == 'Prices') {
      list.sort((a, b) => (a['price'] as int).compareTo(b['price'] as int));
    } else if (selectedFilter == 'Near Restaurants') {
      list = list
          .where((item) => (item['nearRestaurants'] as List).isNotEmpty)
          .toList();
    }
    return list;
  }

  void goToAbout(BuildContext context, Map<String, dynamic> item) {
    Navigator.pushNamed(context, '/about', arguments: item);
  }

  void goToOrderForm(BuildContext context, Map<String, dynamic> item) {
    Navigator.pushNamed(context, '/orderform', arguments: item);
  }

  void goToPage(String route) {
    Navigator.pop(context); // Close drawer
    // avoid pushing duplicate root - use pushReplacement when appropriate
    if (route == '/') {
      Navigator.pushReplacementNamed(context, '/');
    } else {
      Navigator.pushNamed(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final double horizontalPadding = 16;
    final double gridSpacing = 16;
    final double availableWidth = mq.size.width - (horizontalPadding * 2);
    final int crossAxisCount = (mq.size.width > 800)
        ? 4
        : (mq.size.width > 600 ? 3 : 2);
    final double itemWidth =
        (availableWidth - (gridSpacing * (crossAxisCount - 1))) /
        crossAxisCount;
    final double imageHeight = itemWidth * 0.65;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFff7043),
        elevation: 0,
        title: Text(
          'FD Premium Foods',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFff7043)),
              child: Center(
                child: Text(
                  'FD Premium Foods',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: Text('Home', style: GoogleFonts.poppins()),
              onTap: () => goToPage('/'),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text('Orders', style: GoogleFonts.poppins()),
              onTap: () => goToPage('/order'),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text('About', style: GoogleFonts.poppins()),
              onTap: () => goToPage('/about'),
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: Text('Contact', style: GoogleFonts.poppins()),
              onTap: () => goToPage('/contact'),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(horizontalPadding),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search food, restaurants...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFFff7043)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              style: GoogleFonts.poppins(),
              onChanged: (val) => setState(() {}),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              12,
              horizontalPadding,
              0,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Today's Discounts",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFff7043),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              scrollDirection: Axis.horizontal,
              itemCount: discounts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = discounts[index];
                return InkWell(
                  onTap: () => goToAbout(
                    context,
                    item,
                  ), // navigate to about + share details
                  child: Container(
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            item['image'],
                            height: 96,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (_, __, ___) => Container(
                              height: 96,
                              color: Colors.grey.shade200,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['discount'] ?? '',
                                style: GoogleFonts.poppins(
                                  color: Colors.green.shade700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: GridView.builder(
                itemCount: filteredMenu.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio:
                      (itemWidth /
                      (imageHeight + 120)), // adaptive height handling
                  crossAxisSpacing: gridSpacing,
                  mainAxisSpacing: gridSpacing,
                ),
                itemBuilder: (context, index) {
                  final item = filteredMenu[index];

                  return InkWell(
                    onTap: () => goToAbout(
                      context,
                      item,
                    ), // whole card navigates to about
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // keep image height adaptive and not overflowing
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: SizedBox(
                              height: imageHeight,
                              child: Image.network(
                                item['image'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (_, __, ___) =>
                                    Container(color: Colors.grey.shade200),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 8,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '₹${item['price']}',
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xFFff7043),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Quality: ${item['quality']}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(fontSize: 12),
                                ),
                                Text(
                                  'Qty: ${item['quantity']}',
                                  style: GoogleFonts.poppins(fontSize: 12),
                                ),
                                Text(
                                  'Near: ${(item['nearRestaurants'] as List).join(", ")}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FilterChip(
                  label: Text('Prices', style: GoogleFonts.poppins()),
                  selected: selectedFilter == 'Prices',
                  selectedColor: const Color(0xFFff7043).withOpacity(0.2),
                  onSelected: (_) => setState(() => selectedFilter = 'Prices'),
                ),
                FilterChip(
                  label: Text('Food Items', style: GoogleFonts.poppins()),
                  selected: selectedFilter == 'Food Items',
                  selectedColor: const Color(0xFFff7043).withOpacity(0.2),
                  onSelected: (_) =>
                      setState(() => selectedFilter = 'Food Items'),
                ),
                FilterChip(
                  label: Text('Near Restaurants', style: GoogleFonts.poppins()),
                  selected: selectedFilter == 'Near Restaurants',
                  selectedColor: const Color(0xFFff7043).withOpacity(0.2),
                  onSelected: (_) =>
                      setState(() => selectedFilter = 'Near Restaurants'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ...existing code...