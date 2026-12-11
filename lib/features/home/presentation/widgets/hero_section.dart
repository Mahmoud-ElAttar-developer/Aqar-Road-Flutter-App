
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';
import 'package:real_estate_app/features/home/presentation/widgets/search_bar_section.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final loc = AppLocalizations.of(context)!;

    final imageWidth = 200.w;
    final textWidth = screenWidth - imageWidth - 20.w;

    return SizedBox(
      height: 235.h,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Hero Image
          Positioned(
            left: 0,
            top: 24.h,
            width: imageWidth,
            height: 178.h,
            child: Image.asset(
              'assets/images/hero_house.png',
              fit: BoxFit.cover,
            ),
          ),

          // Hero Text
          Positioned(
            right: 16.w,
            top: 36.h,
            width: textWidth.clamp(
              120.w,
              screenWidth * 0.52,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  loc.discoverYourNextHome,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.cairoFont16BlueBoldW700(),
                ),

                SizedBox(height: 12.h),

                Text(
                  loc.integratedPropertySearch,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                ),
              ],
            ),
          ),

          // Overlapping Search Bar
          Positioned(
            left: 24.w,
            right: 24.w,
            top: 177.h,
            child: const SearchBarSection(),
          ),
        ],
      ),
    );
  }
}
