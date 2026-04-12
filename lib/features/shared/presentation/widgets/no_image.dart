import 'package:flutter/cupertino.dart';

import '../../../../app/asset_paths.dart';

class NoImage extends StatelessWidget {
  const NoImage({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AssetPaths.noImagePng,
      fit: .scaleDown,
      height: height,
      width: width,
    );
  }
}
