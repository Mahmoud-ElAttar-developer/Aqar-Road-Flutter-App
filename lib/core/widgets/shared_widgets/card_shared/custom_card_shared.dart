import 'package:flutter/material.dart';

import 'widgets_card/custom_card_slider.dart';
import 'widgets_card/custom_card_details.dart';

class CustomCardShared extends StatelessWidget {
  final List<String> images;
  final String title;
  final String location;
  final int bathrooms;
  final int bedrooms;
  final double area;
  final String price;
  final String savedTime;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  const CustomCardShared({
    super.key,
    required this.images,
    required this.title,
    required this.location,
    required this.bathrooms,
    required this.bedrooms,
    required this.area,
    required this.price,
    required this.savedTime,
    this.isFavorite = true,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F2E8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            CustomCardSlider(
              images: images,
              isFavorite: isFavorite,
              onFavoriteTap: onFavoriteTap,
            ),
            const SizedBox(height: 10),
            CustomCardDetails(
              title: title,
              location: location,
              bathrooms: bathrooms,
              bedrooms: bedrooms,
              area: area,
              price: price,
              savedTime: savedTime,
            ),
          ],
        ),
      ),
    );
  }
}
