import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({
    super.key,
    required this.cart,
    required this.onRemoveAt,
    required this.onPay,
  });

  final List<Product> cart;
  final void Function(int index) onRemoveAt;
  final VoidCallback onPay;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int get totalCop => widget.cart.fold(0, (sum, p) => sum + p.priceCop);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: widget.cart.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cart.length,
                    itemBuilder: (context, i) {
                      final p = widget.cart[i];
                      return ListTile(
                        leading: Image.asset(p.imageAsset, width: 48, fit: BoxFit.cover),
                        title: Text(p.name),
                        subtitle: Text('COP ${p.priceCop}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => widget.onRemoveAt(i),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Total: COP $totalCop', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: widget.onPay,
                        child: const Text('Pay now'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
