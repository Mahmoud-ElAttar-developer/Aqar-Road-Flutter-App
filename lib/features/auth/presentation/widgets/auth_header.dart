import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title, style: AppTextStyles.tajwalFont20BlueBoldW700()),
        SizedBox(height: 8.h),
        Text(
          subtitle,
          style: AppTextStyles.cairoFont14SecondaryMediumW500(
            color: AppColors.colorTextSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
