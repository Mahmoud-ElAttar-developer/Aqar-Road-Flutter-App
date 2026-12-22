import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class EditPropertySavedIndicator extends StatelessWidget {
  const EditPropertySavedIndicator({
    super.key,
    required this.hasSavedData,
    this.hasUnsavedChanges = false,
  });

  final bool hasSavedData;
  final bool hasUnsavedChanges;

  @override
  Widget build(BuildContext context) {
    if (!hasSavedData && !hasUnsavedChanges) {
      return const SizedBox.shrink();
    }

    final label = hasUnsavedChanges
        ? 'تم التعديل ولم يتم الحفظ بعد'
        : 'يحتوي على بيانات محفوظة';

    return Semantics(
      label: label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasSavedData)
            Container(
              width: 18.r,
              height: 18.r,
              decoration: const BoxDecoration(
                color: AppColors.normalGold,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.check, size: 13.r, color: Colors.white),
            ),
          if (hasUnsavedChanges) ...[
            if (hasSavedData) SizedBox(width: 6.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: AppColors.lightGoldActive,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                'تم التعديل',
                style: AppTextStyles.cairoFont10SecondaryMediumW500(
                  fontSize: 10.sp,
                  color: AppColors.normalBlue,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
