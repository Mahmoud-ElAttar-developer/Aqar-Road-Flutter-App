import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CustomCardImage extends StatelessWidget {
  final String image;
  final double width;
  final double height;

  const CustomCardImage({
    super.key,
    required this.image,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: image,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => const Center(
        child: CircularProgressIndicator(),
      ),
      errorWidget: (context, url, error) => const Center(
        child: Icon(Icons.broken_image),
      ),
    );
  }
}