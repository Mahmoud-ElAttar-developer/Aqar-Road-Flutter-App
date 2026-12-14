import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../property_status/custom_property_status.dart';
import 'custom_card_image.dart';

class CustomCardSlider extends StatefulWidget {
  final List<String> images;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  const CustomCardSlider({
    super.key,
    required this.images,
    this.isFavorite = true,
    this.onFavoriteTap,
  });

  @override
  State<CustomCardSlider> createState() => _CustomCardSliderState();
}

class _CustomCardSliderState extends State<CustomCardSlider> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        if (widget.images.isNotEmpty)
          CarouselSlider.builder(
            itemCount: widget.images.length,
            itemBuilder: (context, index, realIndex) {
              return CustomCardImage(
                image: widget.images[index],
                width: double.infinity,
                height: double.infinity,
              );
            },
            options: CarouselOptions(
              aspectRatio: 356 / 260,
              viewportFraction: 1,
              autoPlay: widget.images.length > 1,
              autoPlayInterval: const Duration(seconds: 5),
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
            ),
          )
        else
          Container(
            width: double.infinity,
            height: 260,
            color: const Color(0xFFE5E1D6),
            child: const Icon(
              Icons.home_outlined,
              size: 70,
              color: Colors.grey,
            ),
          ),

        const Positioned(
          top: 16,
          left: 5,
          child: PropertyStatusBadge(type: PropertyStatusType.verified),
        ),

        Positioned(
          top: 6,
          right: 5,
          child: Material(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: widget.onFavoriteTap,
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 50,
                height: 50,
                child: Icon(
                  widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: widget.isFavorite
                      ? const Color(0xFFC51C20)
                      : Colors.grey,
                  size: 26,
                ),
              ),
            ),
          ),
        ),

        if (widget.images.length > 1)
          Positioned(
            bottom: 20,
            child: AnimatedSmoothIndicator(
              activeIndex: currentIndex,
              count: widget.images.length,
              effect: const ExpandingDotsEffect(
                dotWidth: 9,
                dotHeight: 9,
                spacing: 5,
                activeDotColor: Color(0xFFB9A666),
                dotColor: Color(0xFF5E5D5D),
              ),
            ),
          ),
      ],
    );
  }
}
