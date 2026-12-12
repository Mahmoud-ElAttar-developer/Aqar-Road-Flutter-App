import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.showLogo = false,
    this.centered = false,
  });

  final String title;
  final String subtitle;

  final bool showLogo;

  final bool centered;

  @override
  Widget build(BuildContext context) {
    final TextAlign textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        if (showLogo) ...[
          Image.asset(
            'assets/images/logo.png',
            height: 100.h,
            fit: BoxFit.contain,
          ),
          SizedBox(height: AppSpacing.v16),
        ],

        // Title.
        Text(
          title,
          textAlign: textAlign,
          style: AppTextStyles.tajwalFont20BlueBoldW700(),
        ),
        SizedBox(height: AppSpacing.v8),

        // Description.
        Text(
          subtitle,
          textAlign: textAlign,
          style: AppTextStyles.cairoFont14SecondaryMediumW500(),
        ),
      ],
    );
  }
}
