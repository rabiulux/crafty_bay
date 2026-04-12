import 'package:crafty_bay/features/category/data/models/category_model.dart';
import 'package:crafty_bay/features/products/presentation/screens/product_list_screen.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ProductListScreen.name,
          arguments: categoryModel,
        );
      },
      child: Column(
        spacing: 4,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.themeColor.withAlpha(50),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.network(
              categoryModel.icon,
              height: 40,
              width: 40,
              fit: BoxFit.contain,
            ),
          ),
          Text(
            categoryModel.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: .w300,
              color: AppColors.themeColor,
            ),
          ),
        ],
      ),
    );
  }
}
