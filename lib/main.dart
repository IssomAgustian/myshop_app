import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: MaterialApp(
        title: 'MyShop Mini',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF1F2937), // Charcoal
          scaffoldBackgroundColor: const Color(0xFFFFFFFF), // Pure White
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFD4AF37), // Gold Accent
          ).copyWith(
            primary: const Color(0xFF1F2937), // Charcoal
            secondary: const Color(0xFFD4AF37), // Gold Accent
          ),
          appBarTheme: const AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Color(0xFF1F2937), // Charcoal
            foregroundColor: Colors.white,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            selectedItemColor: Color(0xFFD4AF37), // Gold Accent
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            elevation: 8,
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}