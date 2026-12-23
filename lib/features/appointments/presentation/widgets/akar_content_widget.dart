import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AkarContentWidget extends StatelessWidget {
  final String svgIcon;
  final num value;
  final String title;

  const AkarContentWidget({
    super.key,
    required this.svgIcon,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 66.h),
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xfff5f2e8),
        borderRadius: BorderRadius.circular(12.r),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgIcon,
            width: 20.w,
            height: 20.h,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 4.h),
          Text(
            '$value',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
          ),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
          ),
        ],
      ),
    );
  }
}
