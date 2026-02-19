import '../models/product.dart';

const List<Product> demoProducts = [
  Product(
    id: 'p1',
    name: 'Scalpel #15 (Luxury)',
    description: 'Precision surgical scalpel with premium handle finish.',
    priceCop: 120000,
    imageAsset: 'assets/images/scalpel.jpg',
  ),
  Product(
    id: 'p2',
    name: 'Kelly Clamp (Stainless)',
    description: 'High-grade clamp designed for reliability and comfort.',
    priceCop: 180000,
    imageAsset: 'assets/images/kelly_clamp.jpg',
  ),
  Product(
    id: 'p3',
    name: 'Mayo Scissors (Pro)',
    description: 'Sharp, balanced scissors for surgical procedures.',
    priceCop: 210000,
    imageAsset: 'assets/images/mayo_scissors.jpg',
  ),
  Product(
    id: 'p4',
    name: 'Needle Holder (Elite)',
    description: 'Ergonomic grip with strong locking mechanism.',
    priceCop: 240000,
    imageAsset: 'assets/images/needle_holder.jpg',
  ),
];
