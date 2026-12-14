import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class PropertyTitleWidget extends StatelessWidget {
  final String title;
  final double rate;

  const new({super.key, required this.title, required this.rate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
      child: Row(
        children: [
          Text(
            title,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
              fontSize: 20,
              height: 1.0,
              color: AppColors.colorTextPrimary,
            ),
          ),
          SizedBox(width: AppSpacing.s4),
          Text(
            '($rate)',
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
              height: 1.0,
              color: Color(0xff6b6b80),
            ),
          ),
          SizedBox(width: AppSpacing.s4),
          SvgPicture.asset('assets/icons/star.svg'),
        ],
      ),
    );
  }
}
