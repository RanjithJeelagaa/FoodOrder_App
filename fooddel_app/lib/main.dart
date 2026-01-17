import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';

import 'pages/home.dart';
import 'pages/about.dart';
import 'pages/orderform.dart';
import 'pages/order.dart';
import 'pages/contact.dart';

// Make sure you have your firebase_options.dart if using FlutterFire CLI
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // Uncomment below if using generated firebase_options.dart
    // options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FD Premium Foods',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFff7043)),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/about': (context) => const AboutPage(),
        '/orderform': (context) => const OrderFormPage(),
        '/order': (context) => const OrdersPage(),
        '/contact': (context) => const ContactPage(),
      },
    );
  }
}
