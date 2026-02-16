class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final List<String> images;
  final String category;
  final double rating;
  final int reviewCount;
  final int stock;
  final bool isTrending;
  final bool isFeatured;
  final List<String> tags;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.images,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.stock,
    this.isTrending = false,
    this.isFeatured = false,
    this.tags = const [],
  });

  bool get isOnSale => originalPrice > price;
  double get discountPercentage => isOnSale ? ((originalPrice - price) / originalPrice * 100) : 0;
  bool get isInStock => stock > 0;
}