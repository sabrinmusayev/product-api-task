import 'package:flutter/material.dart';
import 'package:product_api/core/extensions/num_extensions.dart';

class CustomImage extends StatelessWidget {
  final String url;
  final num radius;

  const CustomImage({super.key, required this.url, this.radius = 10});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius.br,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.image_not_supported),
      ),
    );
  }
}
