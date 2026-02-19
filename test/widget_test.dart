import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ecomers_example/main.dart';

void main() {
  testWidgets('Home shows catalog and cart count starts at 0',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LuxurySurgicalStoreApp());

    expect(find.text('Catalog'), findsOneWidget);
    expect(find.text('Cart: 0'), findsOneWidget);
  });

  testWidgets('Open details and add product to cart',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LuxurySurgicalStoreApp());

    // Tap the first product tile (by tapping its name).
    // Update the text below if you changed the product name in products.dart.
    await tester.tap(find.text('Scalpel #15 (Luxury)'));
    await tester.pumpAndSettle();

    // We are on details screen.
    expect(find.text('Product details'), findsOneWidget);

    // Add to cart.
    await tester.tap(find.text('Add to cart'));
    await tester.pump(); // snackBar frame

    // Open cart from the AppBar.
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Checkout screen.
    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Pay now'), findsOneWidget);
  });

  testWidgets('FAB opens "Add new product" dialog',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LuxurySurgicalStoreApp());

    // Tap FAB (+).
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Add new product'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });
}
