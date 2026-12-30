import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? item =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (item == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'About Item',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFff7043),
        ),
        body: Center(
          child: Text(
            'No item details found!',
            style: GoogleFonts.poppins(fontSize: 18),
          ),
        ),
      );
    }

    final String name = item['name'] ?? 'Unknown Item';
    final String image =
        item['image'] ??
        'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=80';
    final dynamic price = item['price'] ?? '--';
    final String quality = item['quality'] ?? '--';
    final String quantity = item['quantity'] ?? '--';
    final List<dynamic> nearRestaurants = (item['nearRestaurants'] is List)
        ? List<dynamic>.from(item['nearRestaurants'])
        : <dynamic>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'About Item',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFff7043),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  image,
                  height: 160,
                  width: 160,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 160,
                    width: 160,
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.fastfood,
                      size: 48,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFff7043),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Price: ${price == '--' ? '—' : "₹$price"}',
              style: GoogleFonts.poppins(fontSize: 18, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            Text(
              'Taste / Quality: $quality',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Quantity: $quantity',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Nearest Restaurants: ${nearRestaurants.isNotEmpty ? nearRestaurants.join(", ") : '--'}',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFff7043),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.shopping_cart),
                label: Text(
                  'Order',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/orderform', arguments: item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
