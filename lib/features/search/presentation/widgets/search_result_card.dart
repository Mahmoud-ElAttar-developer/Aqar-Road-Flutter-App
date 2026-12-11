import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class SearchResultCard extends StatelessWidget {
  final Map<String, dynamic> property;
  final VoidCallback? onTap;

  const SearchResultCard({super.key, required this.property, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: AppSpacing.v16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.lightGrey),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                  child: Container(
                    height: 150.h,
                    width: double.infinity,
                    color: AppColors.lightBlue,
                    child: Icon(Icons.apartment, size: 48.sp, color: AppColors.normalBlue),
                  ),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: CircleAvatar(
                    radius: 16.r,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.favorite_border, size: 18.sp, color: AppColors.normalBlue),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    property['title'] ?? 'كمبوند بادية',
                    style: AppTextStyles.cairoFont16BlueBoldW700(),
                  ),
                  SizedBox(height: AppSpacing.v4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        property['location'] ?? '6 أكتوبر، الجيزة',
                        style: AppTextStyles.cairoFont10SecondaryMediumW500(fontSize: 12),
                      ),
                      SizedBox(width: AppSpacing.s4),
                      Icon(Icons.location_on_outlined, size: 14.sp, color: AppColors.colorTextSecondary),
                    ],
                  ),
                  SizedBox(height: AppSpacing.v8),
                  Text(
                    '${property['price']} ج.م',
                    style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(fontSize: 15),
                  ),
                  SizedBox(height: AppSpacing.v8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildSpecItem(Icons.square_foot, '${property['area']} م²'),
                      SizedBox(width: AppSpacing.s12),
                      _buildSpecItem(Icons.bed_outlined, '${property['rooms']} غرف'),
                      SizedBox(width: AppSpacing.s12),
                      _buildSpecItem(Icons.bathtub_outlined, '${property['baths']} حمام'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String text) {
    return Row(
      children: [
        Text(text, style: AppTextStyles.cairoFont10SecondaryMediumW500(fontSize: 11)),
        SizedBox(width: 4.w),
        Icon(icon, size: 14.sp, color: AppColors.colorTextSecondary),
      ],
    );
  }
}
