import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';

class FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const FaqItem({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGrey.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xffc4c7c7),
        ),
      ),
      child: ExpansionTile(
        minTileHeight: 0,
        dense: true,
        visualDensity: VisualDensity.standard,
        tilePadding: EdgeInsets.all(12.r),
        childrenPadding: EdgeInsets.only(
          right: 16.w,
          left: 16.w,
          bottom: 16.h,
        ),
        shape: const Border(),
        iconColor: AppColors.colorTextPrimary,
        collapsedIconColor: AppColors.colorTextPrimary,
        title: Text(
          question,
          style: TextStyle(
            fontFamily: AppFontFamily.cairoMedium,
            fontSize: 12.sp,
            color: AppColors.colorTextPrimary,
          ),
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            answer,
            style: TextStyle(
              fontFamily: AppFontFamily.cairoRegular,
              fontSize: 12.sp,
              color: AppColors.colorTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
