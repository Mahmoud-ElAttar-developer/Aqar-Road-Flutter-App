import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../property_status/custom_property_status.dart';
import 'custom_card_image.dart';

class CustomCardSlider extends StatefulWidget {
  final List<String> images;

  const CustomCardSlider({super.key, required this.images});

  @override
  State<CustomCardSlider> createState() => _CustomCardSliderState();
}

class _CustomCardSliderState extends State<CustomCardSlider> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return const SizedBox.shrink();
    }

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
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
            autoPlay: true,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),
        Positioned(
          top: 16,
          left: 5,
          child: PropertyStatusBadge(type: PropertyStatusType.verified),
        ),
        Positioned(
          top: 6,
          right: 5,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.favorite,
              color: Color(0xFFC51C20),
              size: 26,
            ),
          ),
        ),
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
