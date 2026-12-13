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
              Text(loc.viewAll, style: AppTextStyles.cairoFont16BlueBoldW700()),
              SizedBox(width: 6.w),
              Icon(Icons.arrow_back_ios_new, size: 19.sp, color: Colors.black),
            ],
          ),
        ),

        SizedBox(height: 10.h),

        // Properties List (API Ready)
        SizedBox(
          height: 225.h,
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

// ===================================================
// Property Card
// ===================================================

class PropertyCard extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final String location;
  final String price;
  final String bathsCount;
  final String bedsCount;
  final String area;
  final bool isFavorite;
  final bool isVerified;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const PropertyCard({
    super.key,
    this.imageUrl,
    this.title = 'اسم العقار',
    this.location = 'الموقع / المدينة',
    this.price = '0 ج.م',
    this.bathsCount = '0 حمام',
    this.bedsCount = '0 غرف',
    this.area = '0 م²',
    this.isFavorite = false,
    this.isVerified = true,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          onTap ??
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('سيتم تفعيل هذه الميزة في Sprint 3'),
              ),
            );
          },

      child: Container(
        width: 172.w,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.e2White,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.normalGold, width: 0.8.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Property Image Placeholder (API Ready)
            SizedBox(
              height: 100.h,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  imageUrl != null && imageUrl!.isNotEmpty
                      ? Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _buildImagePlaceholder(),
                        )
                      : _buildImagePlaceholder(),

                  // Favorite Icon
                  Positioned(
                    top: 7.h,
                    left: 7.w,
                    child: GestureDetector(
                      onTap:
                          onFavoriteTap ??
                          () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'سيتم تفعيل هذه الميزة في Sprint 3',
                                ),
                              ),
                            );
                          },
                    ),
                  ),

                  // Verified Icon
                  if (isVerified)
                    Positioned(
                      top: 7.h,
                      right: 7.w,
                      child: Icon(
                        Icons.verified,
                        color: Colors.green.shade700,
                        size: 21.sp,
                      ),
                    ),
                ],
              ),
            ),

            // Property Details
            Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: EdgeInsets.fromLTRB(7.w, 6.h, 7.w, 8.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Property Name
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF17243B),
                        fontWeight: FontWeight.w900,
                        fontSize: 15.sp,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 3.h),

                    // Location
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 15.sp,
                          color: FeaturedSection.goldColor,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),

                    // Property Price
                    Text(
                      price,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: FeaturedSection.goldColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 15.sp,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // Property Features
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PropertyFeature(
                            icon: Icons.bathtub_outlined,
                            text: bathsCount,
                          ),
                          SizedBox(width: 5.w),
                          PropertyFeature(
                            icon: Icons.bed_outlined,
                            text: bedsCount,
                          ),
                          SizedBox(width: 5.w),
                          PropertyFeature(icon: Icons.square_foot, text: area),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: Center(
        child: Icon(
          Icons.apartment_rounded,
          size: 36.sp,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }
}

// ===================================================
// Property Feature
// ===================================================

class PropertyFeature extends StatelessWidget {
  final IconData icon;
  final String text;

  const PropertyFeature({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: FeaturedSection.goldColor, size: 17.sp),
        SizedBox(width: 2.w),
        Text(
          text,
          style: TextStyle(color: FeaturedSection.navyColor, fontSize: 13.sp),
        ),
      ],
    );
  }
}
