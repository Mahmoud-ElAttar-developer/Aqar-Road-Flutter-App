import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';

/// Reusable dropdown field (area, city, ...), styled like CustomTextField.
///
/// Generic on [T], so options can be strings, enums or objects (ids from the
/// API later). [labelOf] gives the text shown for each option.
///
/// The selected [value] is owned by the parent (screen or cubit): this widget
/// only displays it and reports changes through [onChanged].
class CustomDropdownField<T> extends StatelessWidget {
  const CustomDropdownField({
    super.key,
    required this.items,
    required this.labelOf,
    required this.onChanged,
    this.value,
    this.label,
    this.hint,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.enabled = true,
    this.borderRadius = 8,
    this.fillColor = AppColors.lightGrey,
    this.disabledFillColor = AppColors.darkGrey,
    this.borderColor = Colors.transparent,
    this.errorBorderColor = AppColors.redColor,
  });

  final List<T> items;
  final String Function(T item) labelOf;
  final ValueChanged<T> onChanged;
  final T? value;

  // Texts.
  final String? label;
  final String? hint;

  // Validation (receives the currently selected value, null if none).
  final String? Function(T? value)? validator;
  final AutovalidateMode autovalidateMode;

  final bool enabled;

  // Styling.
  final double borderRadius;
  final Color fillColor;
  final Color disabledFillColor;
  final Color borderColor;
  final Color errorBorderColor;

  // Builds a border with the given color (used for all states).
  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(color: color, width: 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    // FormField gives us validation inside a Form, like TextFormField does.
    return FormField<T>(
      initialValue: value,
      enabled: enabled,
      autovalidateMode: autovalidateMode,
      // Validate the value owned by the parent, not FormField's own copy.
      validator: (_) => validator?.call(value),
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Label above the field.
            if (label != null) ...[
              CustomFieldLabel(label: label!),
              SizedBox(height: AppSpacing.v8),
            ],

            InputDecorator(
              decoration: InputDecoration(
                filled: true,
                fillColor: enabled ? fillColor : disabledFillColor,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                ),
                errorText: state.errorText,
                errorStyle: AppTextStyles.cairoFont10SecondaryMediumW500(
                  color: errorBorderColor,
                  fontSize: 12,
                  height: 1.4,
                ),
                border: _border(borderColor),
                enabledBorder: _border(borderColor),
                disabledBorder: _border(borderColor),
                errorBorder: _border(errorBorderColor),
                focusedErrorBorder: _border(errorBorderColor),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  value: value,
                  isExpanded: true,
                  borderRadius: BorderRadius.circular(borderRadius),
                  // Arrow sits at the end of the field (left in RTL).
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.darkBlue,
                    size: 24,
                  ),
                  hint: hint == null
                      ? null
                      : Text(
                          hint!,
                          style: AppTextStyles.cairoFont14SecondaryMediumW500(
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(
                    height: 1.4,
                  ),
                  items: [
                    for (final item in items)
                      DropdownMenuItem<T>(
                        value: item,
                        child: Text(
                          labelOf(item),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  // A null onChanged disables the dropdown.
                  onChanged: enabled
                      ? (selected) {
                          if (selected == null) return;
                          state.didChange(selected);
                          onChanged(selected);
                        }
                      : null,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}