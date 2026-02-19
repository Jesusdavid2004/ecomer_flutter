import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() => runApp(const LuxurySurgicalStoreApp());

class LuxurySurgicalStoreApp extends StatefulWidget {
  const LuxurySurgicalStoreApp({super.key});

  @override
  State<LuxurySurgicalStoreApp> createState() => _LuxurySurgicalStoreAppState();
}

class _LuxurySurgicalStoreAppState extends State<LuxurySurgicalStoreApp> {
  final List<Product> cart = [];

  void addToCart(Product product) => setState(() => cart.add(product));
  void removeFromCartAt(int index) => setState(() => cart.removeAt(index));
  void clearCart() => setState(() => cart.clear());

  @override
  Widget build(BuildContext context) {
    const wood = Color(0xFF8B5A2B);
    const darkWood = Color(0xFF2B1B14);
    const paper = Color(0xFFF6EFE7);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Luxury Surgical Store',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: wood, brightness: Brightness.light),
        scaffoldBackgroundColor: paper,
        appBarTheme: const AppBarTheme(
          backgroundColor: darkWood,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFFFFBF7),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0x1A2B1B14)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: wood,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: wood,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(
              cartCount: cart.length,
              onOpenCart: () => Navigator.pushNamed(context, '/cart'),
            ),
        '/details': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product;
          return ProductDetailScreen(
            product: product,
            cartCount: cart.length,
            onAddToCart: () => addToCart(product),
            onOpenCart: () => Navigator.pushNamed(context, '/cart'),
          );
        },
        '/cart': (context) => CartScreen(
              cart: cart,
              onRemoveAt: removeFromCartAt,
              onPay: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Payment'),
                    content: const Text('Payment successful. Thank you!'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
                clearCart();
              },
            ),
      },
    );
  }
}
