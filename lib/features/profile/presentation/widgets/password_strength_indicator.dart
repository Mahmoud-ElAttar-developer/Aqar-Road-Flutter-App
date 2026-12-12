
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({
    super.key,
    required this.password,
  });

  int get _strength {
    int score = 0;

    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[a-z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\;/~`]').hasMatch(password)) {
      score++;
    }

    return score == 0 ? 0 : (score * 4 / 5).ceil();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: List.generate(4, (index) {
              final isActive = index < _strength;

              return Expanded(
                child: Container(
                  height: 4.h,
                  margin: EdgeInsets.only(
                    right: index == 0 ? 0 : AppSpacing.s8,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.normalGold
                        : AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              );
            }),
          ),
        ),
        SizedBox(width: AppSpacing.s8),
        Text(
          'قوة كلمة المرور',
          style: TextStyle(
            fontSize: 10.sp,
            color: AppColors.colorTextSecondary,
          ),
        ),
      ],
    );
  }
}
