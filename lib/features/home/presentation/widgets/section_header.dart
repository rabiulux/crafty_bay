import 'package:flutter/material.dart';

import '../../../../app/extensions/utils_extension.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key, required this.title, required this.onTapSeaAll,
  });

  final String title;
  final VoidCallback onTapSeaAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(title, style: context.textTheme.titleLarge, ),
          TextButton(onPressed: onTapSeaAll, child: Text('See all')),
        ],
      ),
    );
  }
}