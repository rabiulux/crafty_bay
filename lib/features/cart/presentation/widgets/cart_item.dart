import 'package:cached_network_image/cached_network_image.dart';
import 'package:crafty_bay/features/cart/data/models/cart_item_model.dart';
import 'package:crafty_bay/features/shared/presentation/widgets/network_image_widget.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/asset_paths.dart';
import '../../../../app/constants.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/increment_decrement_button.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key, required this.cartItemModel,
  });
  final CartItemModel cartItemModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: .symmetric(horizontal: 16, vertical: 4),
      shadowColor: AppColors.themeColor.withAlpha(20),
      color: Colors.white,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppNetworkImage(urls: cartItemModel.productModel.photos, width: 90, height: 90,),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: .start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            cartItemModel.productModel.title,
                            style: context.textTheme.titleMedium,
                          ),
                          Text('Color: ${cartItemModel.color ?? ''}  Size: ${cartItemModel.size ?? ''}'),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      '${Constants.takaSign} 180',
                      style: TextStyle(
                        color: AppColors.themeColor,
                        fontWeight: .w600,
                        fontSize: 18,
                      ),
                    ),
                    IncrementDecrementButton(
                      onChange: (int value) {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
