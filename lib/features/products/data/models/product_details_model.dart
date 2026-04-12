class ProductDetailsModel {
  final String id;
  final String title;
  final double currentPrice;
  final List<String> photos;
  final List<String> colors;
  final List<String> sizes;
  final List<String> tags;
  final int availableQuantity;
  final String description;

  ProductDetailsModel({
    required this.id,
    required this.title,
    required this.currentPrice,
    required this.photos,
    required this.colors,
    required this.sizes,
    required this.tags,
    required this.availableQuantity,
    required this.description,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailsModel(
      id: json['_id'] as String,
      title: json['title'] as String,
      currentPrice: (json['current_price'] as num).toDouble(),
      photos: List<String>.from(json['photos'] as List<dynamic>),
      colors: List<String>.from(json['colors'] as List<dynamic>),
      sizes: List<String>.from(json['sizes'] as List<dynamic>),
      tags: List<String>.from(json['tags'] as List<dynamic>),
      availableQuantity: json['available_quantity'] as int,
      description: json['description'] as String,
    );
  }
}