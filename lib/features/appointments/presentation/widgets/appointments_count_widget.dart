import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AppointmentsCountWidget extends StatelessWidget {
  final String svgIcon;
  final int count;
  final Color? countColor;
  final String title;

  const new({
    super.key,
    required this.svgIcon,
    required this.count,
    required this.title,
    this.countColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffffffff),
        border: Border.all(width: 1, color: Color(0xfff3f4f6)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      width: 111.34.w,
      height: 98.h,
      alignment: Alignment.center,
      child: Column(
        children: [
          SizedBox(height: AppSpacing.v12),
          SvgPicture.asset(svgIcon),
          SizedBox(height: AppSpacing.v4),
          Text(
            '$count',
            style: AppTextStyles.tajwalFont20BlueBoldW700(
              fontFamily: AppFontFamily.cairoBold,
              color: countColor ?? Color(0xff6b7280),
              height: 28 / 20,
            ),
          ),
          SizedBox(height: AppSpacing.v4),
          Text(
            title,
            style: AppTextStyles.cairoFont16BlueBoldW700(
              fontSize: 12,
              color: Color(0xff6b7280),
              height: 18 / 12,
            ),
          ),
        ],
      ),
    );
  }
}
