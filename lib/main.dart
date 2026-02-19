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
  final List<Product> _cart = [];

  void addToCart(Product product) {
    setState(() => _cart.add(product));
  }

  void removeFromCartAt(int index) {
    setState(() => _cart.removeAt(index));
  }

  void clearCart() {
    setState(() => _cart.clear());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Luxury Surgical Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(
              cartCount: _cart.length,
              onOpenCart: () => Navigator.pushNamed(context, '/cart'),
            ),
        '/details': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product;
          return ProductDetailScreen(
            product: product,
            cartCount: _cart.length,
            onAddToCart: () => addToCart(product),
            onOpenCart: () => Navigator.pushNamed(context, '/cart'),
          );
        },
        '/cart': (context) => CartScreen(
              cart: _cart,
              onRemoveAt: removeFromCartAt,
              onPay: () {
                // "Luxury" fake checkout: show a dialog and clear cart.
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
