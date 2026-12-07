import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CustomCardImage extends StatelessWidget {
  final String image;

  const CustomCardImage({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    if (image.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: image,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) {
          return const ColoredBox(
            color: Color(0xFFD9D9D9),
            child: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF6F643D),
                strokeWidth: 2,
              ),
            ),
          );
        },
        errorWidget: (context, url, error) {
          return const ColoredBox(
            color: Color(0xFFD9D9D9),
            child: Center(
              child: Icon(Icons.broken_image_outlined),
            ),
          );
        },
      );
    }

    return Image.asset(
      image,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const ColoredBox(
          color: Color(0xFFD9D9D9),
          child: Center(
            child: Icon(Icons.broken_image_outlined),
          ),
        );
      },
    );
  }
}