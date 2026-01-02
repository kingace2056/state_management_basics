class Product {
  final int id;
  final String name;
  final double price;
  final String image;
  final double rating;
  final int reviewCount;
  final List<String> colors;
  final List<String> sizes;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.colors,
    required this.sizes,
    required this.description,
  });
}

class CartItem {
  final int id;
  final Product product;
  final int quantity;
  final String selectedSize;
  final String selectedColor;

  CartItem({
    required this.id,
    required this.product,
    required this.quantity,
    required this.selectedSize,
    required this.selectedColor,
  });

  double get totalPrice => product.price * quantity;
}

// Sample data
final List<Product> sampleProducts = [
  Product(
    id: 1,
    name: "Men's Harrington Jacket",
    price: 148.00,
    image: 'https://picsum.photos/seed/harrington/400/400',
    rating: 4.5,
    reviewCount: 213,
    colors: ['Lemon', 'Black', 'Navy'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description:
        'Built for life and made to last, this full-zip corduroy jacket is part of our Nike Life collection. The spacious fit gives you plenty of room to layer underneath, while the soft corduroy keeps it casual and timeless.',
  ),
  Product(
    id: 2,
    name: "Men's Coaches Jacket",
    price: 52.00,
    image: 'https://picsum.photos/seed/coaches/400/400',
    rating: 4.2,
    reviewCount: 156,
    colors: ['Black', 'White', 'Navy'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description:
        'A classic coaches jacket perfect for any season. Lightweight and versatile design.',
  ),
  Product(
    id: 3,
    name: "Men's Fleece Pullover Hoodie",
    price: 100.00,
    image: 'https://picsum.photos/seed/fleece/400/400',
    rating: 4.7,
    reviewCount: 298,
    colors: ['Green', 'Black', 'Gray'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description: 'Cozy and comfortable fleece hoodie for everyday wear.',
  ),
  Product(
    id: 4,
    name: "Max Cirro Men's Slides",
    price: 55.00,
    image: 'https://picsum.photos/seed/slides/400/400',
    rating: 4.3,
    reviewCount: 89,
    colors: ['Black', 'White', 'Blue'],
    sizes: ['6', '7', '8', '9', '10', '11', '12'],
    description: 'Comfortable slides for casual wear.',
  ),
  Product(
    id: 5,
    name: "Fleece Skate Hoodie",
    price: 110.00,
    image: 'https://picsum.photos/seed/skate/400/400',
    rating: 4.6,
    reviewCount: 234,
    colors: ['Yellow', 'Purple', 'Orange'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description: 'Urban style skate hoodie with premium fleece.',
  ),
  Product(
    id: 6,
    name: "Men's Ice-Dye Pullover Hoodie",
    price: 128.97,
    image: 'https://picsum.photos/seed/icedye/400/400',
    rating: 4.4,
    reviewCount: 167,
    colors: ['Tie-Dye', 'Purple', 'Green'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description: 'Unique ice-dye pattern pullover hoodie.',
  ),
  Product(
    id: 7,
    name: "Premium Athletic Jacket",
    price: 175.00,
    image: 'https://picsum.photos/seed/athletic/400/400',
    rating: 4.8,
    reviewCount: 445,
    colors: ['Red', 'Black', 'Blue'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description: 'Premium quality athletic jacket for performance.',
  ),
  Product(
    id: 8,
    name: "Casual Denim Shirt",
    price: 89.99,
    image: 'https://picsum.photos/seed/denim/400/400',
    rating: 4.1,
    reviewCount: 112,
    colors: ['Blue', 'Black', 'Light Blue'],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    description: 'Classic denim shirt for everyday style.',
  ),
];
