import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PropertyImagesSlider extends StatefulWidget {
  final List<String> images;

  const PropertyImagesSlider({super.key, required this.images});

  @override
  State<PropertyImagesSlider> createState() => _PropertyImagesSliderState();
}

class _PropertyImagesSliderState extends State<PropertyImagesSlider> {
  int _currentImage = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        if (widget.images.isNotEmpty)
          CarouselSlider.builder(
            itemCount: widget.images.length,
            itemBuilder: (context, index, realIndex) {
              return CachedNetworkImage(
                imageUrl: widget.images[index],
                width: double.infinity,
                height: 260.h,
                fit: BoxFit.cover,
                placeholder: (_, _) =>
                    Container(color: AppColors.lightGoldActive),
                errorWidget: (_, _, _) => Container(
                  color: AppColors.lightGoldActive,
                  child: const Icon(
                    Icons.home_outlined,
                    size: 60,
                    color: Colors.grey,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 260.h,
              viewportFraction: 1,
              enableInfiniteScroll: widget.images.length > 1,
              onPageChanged: (index, reason) {
                setState(() => _currentImage = index);
              },
            ),
          )
        else
          Container(
            width: double.infinity,
            height: 260.h,
            color: AppColors.lightGoldActive,
            child: const Icon(
              Icons.home_outlined,
              size: 60,
              color: Colors.grey,
            ),
          ),
        if (widget.images.length > 1)
          Positioned(
            bottom: 12.h,
            child: AnimatedSmoothIndicator(
              activeIndex: _currentImage,
              count: widget.images.length,
              effect: ExpandingDotsEffect(
                dotWidth: 8.w,
                dotHeight: 8.h,
                spacing: 5.w,
                activeDotColor: AppColors.normalGold,
                dotColor: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}
