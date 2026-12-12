import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';

class AuthStepper extends StatelessWidget {
  const AuthStepper({super.key, required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _StepCircle(number: 3, active: currentStep == 3),
          _line(),
          _StepCircle(number: 2, active: currentStep == 2),
          _line(),
          _StepCircle(number: 1, active: currentStep == 1),
        ],
      ),
    );
  }

  Widget _line() {
    return Container(
      width: 45.w,
      height: 1,
      color: AppColors.normalGold.withValues(alpha: 0.5),
    );
  }
}

class _StepCircle extends StatelessWidget {
  const _StepCircle({required this.number, required this.active});

  final int number;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 29.w,
      height: 29.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.normalGold : Colors.transparent,
        border: Border.all(color: AppColors.normalGold, width: 1),
      ),
      child: Text(
        '$number',
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: active ? Colors.white : AppColors.colorTextSecondary,
        ),
      ),
    );
  }
}
