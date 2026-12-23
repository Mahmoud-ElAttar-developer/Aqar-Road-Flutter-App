import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AppointmentsCountWidget extends StatelessWidget {
  final String svgIcon;
  final int count;
  final Color? countColor;
  final String title;

  const AppointmentsCountWidget({
    super.key,
    required this.svgIcon,
    required this.count,
    required this.title,
    this.countColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 98.h),
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: AppSpacing.v8),
      decoration: BoxDecoration(
        color: const Color(0xffffffff),
        border: Border.all(width: 1, color: const Color(0xfff3f4f6)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgIcon,
            width: 22.w,
            height: 22.h,
            fit: BoxFit.contain,
          ),
          SizedBox(height: AppSpacing.v4),
          Text(
            '$count',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.tajwalFont20BlueBoldW700(
              fontFamily: AppFontFamily.cairoBold,
              color: countColor ?? const Color(0xff6b7280),
              height: 28 / 20,
            ),
          ),
          SizedBox(height: AppSpacing.v4),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.cairoFont16BlueBoldW700(
              fontSize: 12,
              color: const Color(0xff6b7280),
              height: 18 / 12,
            ),
          ),
        ],
      ),
    );
  }
}
