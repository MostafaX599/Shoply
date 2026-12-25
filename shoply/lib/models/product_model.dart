class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String brand;
  final int stock;
  final String thumbnail;
  final String image;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.brand,
    required this.stock,
    required this.thumbnail,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final images = json['images'] as List<dynamic>? ?? [];
    final thumbnail = json['thumbnail'] as String? ?? '';

    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      // JSON numbers may arrive as int or double.
      price: (json['price'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: (json['reviews'] as List<dynamic>?)?.length ?? 0,
      // Some products have no brand.
      brand: json['brand'] as String? ?? 'Unbranded',
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      thumbnail: thumbnail,
      image: images.isNotEmpty ? images.first as String : thumbnail,
    );
  }
}
