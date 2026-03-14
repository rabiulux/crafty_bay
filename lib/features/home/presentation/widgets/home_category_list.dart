import 'package:flutter/material.dart';

import '../../../shared/presentation/widgets/category_card.dart';

class HomeCategoryList extends StatelessWidget {
  const HomeCategoryList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        // shrinkWrap: true,
        // primary: false,
        itemCount: 10,
        itemBuilder: (context, index) => CategoryCard(),
        separatorBuilder: (_, __) => const SizedBox(width: 8),
      ),
    );
  }
}
