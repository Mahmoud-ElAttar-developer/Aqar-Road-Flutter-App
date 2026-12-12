import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AkarContentWidget extends StatelessWidget {
  final String svgIcon;
  final int value;
  final String title;

  const new({
    super.key,
    required this.svgIcon,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xfff5f2e8),
        borderRadius: BorderRadius.circular(12.r),
      ),
      width: 79.w,
      height: 66.h,
      alignment: Alignment.center,
      child: Column(
        children: [
          SvgPicture.asset(svgIcon),
          SizedBox(height: AppSpacing.v4),
          Text(
            '$value',
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
          ),
          Text(
            title,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
          ),
        ],
      ),
    );
  }
}
