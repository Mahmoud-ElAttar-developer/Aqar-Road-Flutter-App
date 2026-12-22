import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.errorText,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: () => onChanged(!value),
          borderRadius: BorderRadius.circular(4),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.v4),
            child: Row(
              children: [
                // Checkbox.
                SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: Checkbox(
                    value: value,
                    onChanged: (checked) => onChanged(checked ?? false),
                    activeColor: AppColors.normalGold,
                    checkColor: Colors.white,
                    side: BorderSide(
                      color: hasError
                          ? AppColors.redColor
                          : AppColors.normalGold,
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                SizedBox(width: AppSpacing.s8),

                // Label.
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Error message.
        if (hasError)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.v4),
            child: Text(
              errorText!,
              style: AppTextStyles.cairoFont10SecondaryMediumW500(
                color: AppColors.redColor,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
      ],
    );
  }
}
