import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.cartCount,
    required this.onAddToCart,
    required this.onOpenCart,
  });

  final Product product;
  final int cartCount;
  final VoidCallback onAddToCart;
  final VoidCallback onOpenCart;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product details'),
        actions: [
          TextButton.icon(
            onPressed: widget.onOpenCart,
            icon: const Icon(Icons.shopping_cart),
            label: Text('Cart: ${widget.cartCount}'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(p.imageAsset, height: 240, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('COP ${p.priceCop}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(p.description),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
              widget.onAddToCart();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to cart')),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Add to cart'),
          ),
        ],
      ),
    );
  }
}
