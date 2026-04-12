import 'package:crafty_bay/features/products/data/models/product_model.dart';

class CartItemModel {
  final String id;
  final ProductModel productModel;
  final int quantity;
  final String? size;
  final String? color;

  CartItemModel({
    required this.id,
    required this.productModel,
    required this.quantity,
    this.size,
    this.color,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      productModel: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
      size: json['size'],
      color: json['color'],
    );
  }
}
