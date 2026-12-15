import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class CustomDropdownField<T> extends StatelessWidget {
  const CustomDropdownField({
    super.key,
    required this.items,
    required this.onChanged,
    this.label,
    this.hint,
    this.validator,
    this.autovalidateMode,
    this.enabled = true,
    this.borderRadius = 8,
    this.fillColor = AppColors.lightGrey,
    this.disabledFillColor = AppColors.darkGrey,
    this.borderColor = Colors.transparent,
    this.focusedBorderColor = AppColors.normalBlue,
    this.errorBorderColor = AppColors.redColor,
  });

  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool enabled;
  final String? label;
  final String? hint;
  final FormFieldValidator<T>? validator;
  final AutovalidateMode? autovalidateMode;
  final double borderRadius;
  final Color fillColor;
  final Color disabledFillColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(color: color, width: 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.cairoFont14SecondaryMediumW500(
              color: AppColors.colorTextPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.v8),
        ],

        DropdownButtonFormField<T>(
          items: items,
          onChanged: enabled ? onChanged : null,
          validator: validator,
          autovalidateMode: autovalidateMode,
          isExpanded: true,
          borderRadius: BorderRadius.circular(borderRadius),
          dropdownColor: AppColors.lightGold,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.colorTextSecondary,
          ),
          style: AppTextStyles.cairoFont14PrimaryRegularW400(height: 1.4),
          hint: hint == null
              ? null
              : Text(
                  hint!,
                  style: AppTextStyles.cairoFont14SecondaryMediumW500(
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
          decoration: InputDecoration(
            errorStyle: AppTextStyles.cairoFont10SecondaryMediumW500(
              color: errorBorderColor,
              fontSize: 12,
              height: 1.4,
            ),
            filled: true,
            fillColor: enabled ? fillColor : disabledFillColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: 14,
            ),
            border: _border(borderColor),
            enabledBorder: _border(borderColor),
            disabledBorder: _border(borderColor),
            focusedBorder: _border(focusedBorderColor),
            errorBorder: _border(errorBorderColor),
            focusedErrorBorder: _border(errorBorderColor),
          ),
        ),
      ],
    );
  }
}
