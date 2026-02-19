import '../models/product.dart';

const List<Product> demoProducts = [
  Product(
    id: 'p1',
    name: 'Scalpel #15',
    description: 'Precision scalpel with premium handle finish.',
    priceCop: 120000,
    imageAsset: 'assets/images/scalpel.jpg',
    category: 'Cutting',
  ),
  Product(
    id: 'p2',
    name: 'Kelly Clamp',
    description: 'High-grade clamp designed for reliability and comfort.',
    priceCop: 180000,
    imageAsset: 'assets/images/kelly_clamp.jpg',
    category: 'Clamping',
  ),
  Product(
    id: 'p3',
    name: 'Mayo Scissors',
    description: 'Sharp, balanced scissors for surgical procedures.',
    priceCop: 210000,
    imageAsset: 'assets/images/mayo_scissors.jpg',
    category: 'Cutting',
  ),
  Product(
    id: 'p4',
    name: 'Needle Holder',
    description: 'Ergonomic grip with strong locking mechanism.',
    priceCop: 240000,
    imageAsset: 'assets/images/needle_holder.jpg',
    category: 'Suturing',
  ),
];
