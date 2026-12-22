import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class CustomFieldLabel extends StatelessWidget {
  const CustomFieldLabel({super.key, required this.label, this.trailing});

  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final Text text = Text(
      label,
      style: AppTextStyles.cairoFont14SecondaryMediumW500(
        color: AppColors.colorTextPrimary,
      ),
    );

    if (trailing == null) return text;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        text,
        SizedBox(width: AppSpacing.s4),
        trailing!,
      ],
    );
  }
}
