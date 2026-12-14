import 'package:flutter/widgets.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class ProertyDescriptionWidget extends StatelessWidget {
  final String description;

  const new({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'وصف العقار',
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
              height: 1.0,
              fontSize: 16,
              color: AppColors.colorTextPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.v8),
          Text(
            description,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
              fontSize: 14,
              height: 24 / 14,
              color: AppColors.colorTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
