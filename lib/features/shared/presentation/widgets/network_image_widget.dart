import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'no_image.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.urls,
    this.width,
    this.height,
  });

  final List<String> urls;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return _getImage(urls);
  }

  Widget _getImage(List<String> urls) {
    if (urls.isEmpty) {
      return NoImage();
    }
    return CachedNetworkImage(
      imageUrl: urls.first,
      fit: .scaleDown,
      progressIndicatorBuilder: (context, url, downLoadProgress) => NoImage(),
      errorWidget: (context, url, error) => NoImage(),
      height: height,
      width: width,
    );
  }
}
