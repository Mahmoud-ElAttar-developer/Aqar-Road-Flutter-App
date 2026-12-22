import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

import 'add_property_loading.dart';

class AddPropertyNavButtons extends StatelessWidget {
  const AddPropertyNavButtons({
    super.key,
    required this.onNext,
    this.onPrevious,
    this.nextText = 'التالي',
    this.previousText = 'السابق',
    this.isNextEnabled = true,
    this.isNextLoading = false,
  });

  final VoidCallback onNext;

  // When null, the previous button is not shown.
  final VoidCallback? onPrevious;

  final String nextText;
  final String previousText;

  // Next button states.
  final bool isNextEnabled;
  final bool isNextLoading;

  @override
  Widget build(BuildContext context) {
    final Widget nextButton = isNextLoading
        ? SizedBox(
            width: double.infinity,
            height: 48,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.normalGold,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: AddPropertyLoading(
                  size: 28.r,
                  color: AppColors.colorTextBtn1,
                ),
              ),
            ),
          )
        : CustomPrimaryButton(
            text: nextText,
            onPressed: onNext,
            isEnabled: isNextEnabled,
            backgroundColor: AppColors.normalGold,
            textColor: AppColors.colorTextBtn1,
            hoverColor: AppColors.normalGoldHover,
            pressedColor: AppColors.normalGoldActive,
            disabledTextColor: AppColors.normalGold,
            width: double.infinity,
            height: 48,
          );

    // First page: only the next button.
    if (onPrevious == null) return nextButton;

    final Widget previousButton = CustomPrimaryButton(
      text: previousText,
      onPressed: onPrevious,
      backgroundColor: Colors.white,
      textColor: AppColors.darkBlue,
      borderColor: AppColors.normalGold,
      hoverColor: AppColors.lightGoldHover,
      pressedColor: AppColors.lightGoldActive,
      width: double.infinity,
      height: 48,
    );

    return Row(
      children: [
        Expanded(child: nextButton),
        SizedBox(width: AppSpacing.s16),
        Expanded(child: previousButton),
      ],
    );
  }
}
