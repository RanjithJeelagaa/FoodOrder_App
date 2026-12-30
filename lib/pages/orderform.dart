import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderFormPage extends StatefulWidget {
  const OrderFormPage({super.key});

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '', email = '', address = '', phone = '', quantity = '1';
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? item =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Form',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFff7043),
      ),
      body: item == null
          ? Center(
              child: Text(
                'No item details found!',
                style: GoogleFonts.poppins(fontSize: 18),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          item['image'],
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item['name'] ?? '',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFff7043),
                      ),
                    ),
                    Text(
                      'Price: ₹${item['price']}',
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                    Text(
                      'Quality: ${item['quality'] ?? '--'}',
                      style: GoogleFonts.poppins(fontSize: 14),
                    ),
                    Text(
                      'Quantity: ${item['quantity'] ?? '--'}',
                      style: GoogleFonts.poppins(fontSize: 14),
                    ),
                    Text(
                      'Near Restaurants: ${(item['nearRestaurants'] as List<dynamic>?)?.join(", ") ?? '--'}',
                      style: GoogleFonts.poppins(fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Name',
                        border: OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.person),
                      ),
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Enter your name' : null,
                      onSaved: (val) => name = val ?? '',
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.email),
                      ),
                      validator: (val) => val == null || !val.contains('@')
                          ? 'Enter valid email'
                          : null,
                      onSaved: (val) => email = val ?? '',
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Phone',
                        border: OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.phone),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (val) => val == null || val.length < 10
                          ? 'Enter valid phone'
                          : null,
                      onSaved: (val) => phone = val ?? '',
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Address',
                        border: OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.home),
                      ),
                      validator: (val) => val == null || val.isEmpty
                          ? 'Enter your address'
                          : null,
                      onSaved: (val) => address = val ?? '',
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Order Quantity',
                        border: OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.shopping_bag),
                      ),
                      initialValue: '1',
                      keyboardType: TextInputType.number,
                      validator: (val) =>
                          val == null ||
                              int.tryParse(val) == null ||
                              int.parse(val) < 1
                          ? 'Enter valid quantity'
                          : null,
                      onSaved: (val) => quantity = val ?? '1',
                    ),
                    const SizedBox(height: 24),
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
                        icon: const Icon(Icons.check_circle),
                        label: Text(
                          isLoading ? 'Confirming...' : 'Confirm Order',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        onPressed: isLoading
                            ? null
                            : () async {
                                if (!_formKey.currentState!.validate()) return;
                                _formKey.currentState!.save();
                                setState(() => isLoading = true);
                                await FirebaseFirestore.instance
                                    .collection('orders')
                                    .add({
                                      'name': name,
                                      'email': email,
                                      'phone': phone,
                                      'address': address,
                                      'item': item['name'],
                                      'price': item['price'],
                                      'quality': item['quality'],
                                      'quantity': quantity,
                                      'nearRestaurants':
                                          item['nearRestaurants'],
                                      'timestamp': FieldValue.serverTimestamp(),
                                    });
                                setState(() => isLoading = false);
                                Navigator.pushNamed(context, '/order');
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
