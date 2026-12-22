import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

/// Horizontal step indicator (numbered circles connected by lines).
///
/// Steps that were reached (completed or current) are filled with gold,
/// upcoming steps are outlined. The current step label is highlighted.
/// The widget follows the text direction, so in RTL the first step is on
/// the right.
class CustomStepper extends StatelessWidget {
  const CustomStepper({
    super.key,
    required this.steps,
    required this.currentStep,
  });

  /// Step labels, in order.
  final List<String> steps;

  /// Zero-based index of the current step.
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    assert(steps.isNotEmpty, 'steps must not be empty');
    assert(
      currentStep >= 0 && currentStep < steps.length,
      'currentStep is out of range',
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Every step takes an equal width, so labels sit under their circles.
        for (int i = 0; i < steps.length; i++) Expanded(child: _buildStep(i)),
      ],
    );
  }

  // One step: [line] (circle) [line] with its label below.
  Widget _buildStep(int index) {
    final bool isReached = index <= currentStep;
    final bool isCurrent = index == currentStep;
    final bool isFirst = index == 0;
    final bool isLast = index == steps.length - 1;

    return Column(
      children: [
        Row(
          children: [
            // Half line before the circle (none for the first step).
            Expanded(child: isFirst ? const SizedBox.shrink() : _buildLine()),
            _buildCircle(index, isReached),
            // Half line after the circle (none for the last step).
            Expanded(child: isLast ? const SizedBox.shrink() : _buildLine()),
          ],
        ),
        SizedBox(height: AppSpacing.v8),
        Text(
          steps[index],
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.cairoFont14SecondaryMediumW500(
            fontSize: 12,
            height: 1.3,
            color: isCurrent
                ? AppColors.darkGold
                : AppColors.colorTextSecondary,
          ),
        ),
      ],
    );
  }

  // Numbered circle: filled when reached, outlined otherwise.
  Widget _buildCircle(int index, bool isReached) {
    return Container(
      width: 38.r,
      height: 38.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isReached ? AppColors.normalGold : Colors.transparent,
        border: Border.all(color: AppColors.normalGold, width: 1),
      ),
      child: Text(
        '${index + 1}',
        style: AppTextStyles.cairoFont14SecondaryMediumW500(
          fontSize: 20,
          height: 1,
          color: isReached ? Colors.white : AppColors.normalGold,
        ),
      ),
    );
  }

  // Connecting line with a small gap on the side that touches the circle.
  Widget _buildLine() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.s4),
      child: Container(height: 1, color: AppColors.normalGold),
    );
  }
}
