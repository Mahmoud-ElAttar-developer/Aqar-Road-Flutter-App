import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';

class CustomSelectableChips<T> extends StatelessWidget {
  const CustomSelectableChips({
    super.key,
    required this.options,
    required this.labelOf,
    required this.onSelected,
    this.selected,
    this.selectedItems,
    this.label,
    this.columns,
    this.itemHeight = 36,
    this.spacing,
    this.runSpacing,
    this.borderRadius = 8,
    this.horizontalPadding,
    this.selectedColor = AppColors.normalGold,
    this.unselectedColor = AppColors.lightGoldHover,
    this.selectedTextColor = Colors.white,
    this.unselectedTextColor = AppColors.colorTextSecondary,
  });

  final List<T> options;
  final String Function(T option) labelOf;
  final ValueChanged<T> onSelected;

  // Single-choice mode: the selected option.
  final T? selected;

  // Multi-choice mode: when not null, every option inside this set is
  // highlighted and [selected] is ignored.
  final Set<T>? selectedItems;

  // Optional label above the chips.
  final String? label;

  // Layout.
  final int? columns;
  final double itemHeight;
  final double? spacing; // defaults to AppSpacing.s12
  final double? runSpacing; // defaults to AppSpacing.v12
  final double borderRadius;

  // Horizontal padding inside each chip (defaults to AppSpacing.s16).
  final double? horizontalPadding;

  // Colors.
  final Color selectedColor;
  final Color unselectedColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;

  @override
  Widget build(BuildContext context) {
    final double gap = spacing ?? AppSpacing.s12;
    final double runGap = runSpacing ?? AppSpacing.v12;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          CustomFieldLabel(label: label!),
          SizedBox(height: AppSpacing.v8),
        ],
        LayoutBuilder(
          builder: (context, constraints) {
            // Equal width per chip when a column count is given.
            final double? itemWidth = columns == null
                ? null
                : (constraints.maxWidth - gap * (columns! - 1)) / columns!;

            return Wrap(
              spacing: gap,
              runSpacing: runGap,
              children: [
                for (final option in options) _buildChip(option, itemWidth),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildChip(T option, double? width) {
    // Multi-choice when selectedItems is given, single-choice otherwise.
    final bool isSelected =
        selectedItems?.contains(option) ?? (option == selected);

    return SizedBox(
      width: width,
      height: itemHeight,
      child: Material(
        color: isSelected ? selectedColor : unselectedColor,
        borderRadius: BorderRadius.circular(borderRadius),
        child: InkWell(
          onTap: () => onSelected(option),
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding ?? AppSpacing.s16,
            ),
            child: Center(
              // Shrink to the text width when no fixed width is given.
              widthFactor: width == null ? 1 : null,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  labelOf(option),
                  maxLines: 1,
                  style: AppTextStyles.cairoFont14SecondaryMediumW500(
                    color: isSelected ? selectedTextColor : unselectedTextColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
