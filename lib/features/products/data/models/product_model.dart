class ProductModel {
  final String id;
  final String title;
  final double currentPrice;
  final List<String> photos;

  ProductModel({
    required this.id,
    required this.title,
    required this.currentPrice,
    required this.photos,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] as String,
      title: json['title'] as String,
      currentPrice: (json['current_price'] as num).toDouble(),
      photos: List<String>.from(json['photos'] as List<dynamic>),
    );
  }
}
