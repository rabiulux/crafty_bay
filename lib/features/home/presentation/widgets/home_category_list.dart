import 'package:crafty_bay/features/category/presentation/providers/category_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/presentation/widgets/category_card.dart';

class HomeCategoryList extends StatelessWidget {
  const HomeCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Consumer<CategoryListProvider>(
        builder: (context, categoryListProvider, _) {
          if (categoryListProvider.getInitialCategoriesInProgress) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            // shrinkWrap: true,
            // primary: false,
            itemCount: getCategoryListLength(
              categoryListProvider.categories.length,
            ),
            itemBuilder: (context, index) =>
                CategoryCard(categoryModel: categoryListProvider.categories[index]),
            separatorBuilder: (_, __) => const SizedBox(width: 8),
          );
        },
      ),
    );
  }

  int getCategoryListLength(int length) {
    return length > 10 ? 10 : length;
  }
}
