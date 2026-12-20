import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_stepper.dart';

class AddPropertyHeader extends StatelessWidget {
  const AddPropertyHeader({super.key, required this.currentStep});

  final int currentStep;

  // TODO: move to localization.
  static const List<String> _steps = [
    'معلومات اساسية',
    'التفاصيل',
    'الصور والوسائط',
    'السعر والتواصل',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اضف تفاصيل عقارك بسهولة',
          style: AppTextStyles.cairoFont14SecondaryMediumW500(
            fontSize: 16,
            color: AppColors.colorTextSecondary,
          ),
        ),
        SizedBox(height: AppSpacing.v16),
        CustomStepper(steps: _steps, currentStep: currentStep),
      ],
    );
  }
}
