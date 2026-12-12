
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class FeaturedSection extends StatelessWidget {
  const FeaturedSection({super.key});

  static const Color navyColor = Color(0xFF17243B);
  static const Color goldColor = Color(0xFFBDA75F);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Text(
                loc.featuredProperties,
                style: AppTextStyles.cairoFont16BlueBoldW700(),
              ),
              const Spacer(),
              Text(loc.viewAll,
                style: AppTextStyles.cairoFont16BlueBoldW700(),
              ),
              SizedBox(width: 6.w),
              Icon(
                Icons.arrow_back_ios_new,
                size: 19.sp,
                color: Colors.black,
              ),
            ],
          ),
        ),

        SizedBox(height: 10.h),

        // Properties List
        SizedBox(
          height: 212.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            reverse: true,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: 5,
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              return const PropertyCard();
            },
          ),
        ),
      ],
    );
  }
}

// ==========================================
// Property Card
// ==========================================

class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172.w,
      height: 212.h,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.e2White,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.normalGold,
          width: 0.8.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Property Image
          SizedBox(
            height: 106.h,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/hero_house.png',
                  fit: BoxFit.cover,
                ),

                // Favorite Icon
                Positioned(
                  top: 7.h,
                  left: 7.w,
                  child: Icon(
                    Icons.favorite,
                    color: Colors.red.shade700,
                    size: 25.sp,
                  ),
                ),

                // Verified Icon
                Positioned(
                  top: 7.h,
                  right: 7.w,
                  child: Icon(
                    Icons.verified,
                    color: Colors.green.shade700,
                    size: 23.sp,
                  ),
                ),
              ],
            ),
          ),

          // Property Details
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  7.w,
                  5.h,
                  7.w,
                  4.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Property Name
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'كمبوند بادية',
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: const Color(0xFF17243B),
                          fontWeight: FontWeight.w900,
                          fontSize: 18.sp,
                          height: 1.2,
                        ),
                      ),
                    ),

                    SizedBox(height: 3.h),

                    // Location
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 17.sp,
                          color: FeaturedSection.goldColor,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            '6 أكتوبر، التوسعات الشمالية',
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 5.h),

                    // Property Price
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        '15,450,000 ج.م',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: FeaturedSection.goldColor,
                          fontWeight: FontWeight.w900,
                          fontSize: 18.sp,
                          height: 1.2,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Property Features
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            PropertyFeature(
                              icon: Icons.bathtub_outlined,
                              text: '4 حمام',
                            ),
                            SizedBox(width: 5),
                            PropertyFeature(
                              icon: Icons.bed_outlined,
                              text: '5 غرف',
                            ),
                            SizedBox(width: 5),
                            PropertyFeature(
                              icon: Icons.square_foot,
                              text: '320م2',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// Property Feature
// ==========================================

class PropertyFeature extends StatelessWidget {
  final IconData icon;
  final String text;

  const PropertyFeature({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: FeaturedSection.goldColor,
          size: 19.sp,
        ),
        SizedBox(width: 2.w),
        Text(
          text,
          style: TextStyle(
            color: FeaturedSection.navyColor,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}
