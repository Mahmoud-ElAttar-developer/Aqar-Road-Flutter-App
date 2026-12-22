import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/password_strength.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  const PasswordStrengthIndicator({
    super.key,
    required this.strength,
    required this.label,
  });

  final PasswordStrength strength;

  final String label;

  static const int _segments = 4;

  Color get _activeColor {
    switch (strength) {
      case PasswordStrength.none:
      case PasswordStrength.weak:
        return AppColors.redColor;
      case PasswordStrength.fair:
        return AppColors.waitingAppointmentStatus;
      case PasswordStrength.good:
        return AppColors.normalGold;
      case PasswordStrength.strong:
        return AppColors.confirmedAppointmentStatus;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: List.generate(_segments, (index) {
              final bool isActive = index < strength.level;

              return Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: index == _segments - 1 ? 0 : AppSpacing.s4,
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: isActive
                          ? _activeColor
                          : AppColors.lightGoldActive,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        SizedBox(width: AppSpacing.s8),

        Text(label, style: AppTextStyles.cairoFont10SecondaryMediumW500()),
      ],
    );
  }
}
