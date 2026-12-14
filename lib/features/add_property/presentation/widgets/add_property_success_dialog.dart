import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

class AddPropertySuccessDialog extends StatelessWidget {
  const AddPropertySuccessDialog({
    super.key,
    required this.onReturnToDashboard,
    required this.onViewProperty,
  });

  final VoidCallback onReturnToDashboard;
  final VoidCallback onViewProperty;

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onReturnToDashboard,
    required VoidCallback onViewProperty,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AddPropertySuccessDialog(
        onReturnToDashboard: () {
          Navigator.of(dialogContext).pop();
          onReturnToDashboard();
        },
        onViewProperty: () {
          Navigator.of(dialogContext).pop();
          onViewProperty();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.lightGoldActive),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: AppSpacing.v32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 68.r,
                height: 68.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.confirmedAppointmentStatusBG,
                  border: Border.all(color: AppColors.normalGold),
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 36.r,
                  color: AppColors.confirmedAppointmentStatus,
                ),
              ),
              SizedBox(height: AppSpacing.v24),
              Text(
                'تمت إضافة العقار بنجاح',
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont16BlueBoldW700(
                  fontSize: 20,
                  height: 1.4,
                  color: AppColors.darkerBlue,
                ),
              ),
              SizedBox(height: AppSpacing.v8),
              Text(
                'سنراجع تفاصيل عقارك وننشره قريباً',
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont14SecondaryMediumW500(
                  fontSize: 13,
                  height: 1.5,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.v24),
              CustomPrimaryButton(
                text: 'العودة إلى لوحة التحكم',
                onPressed: onReturnToDashboard,
                backgroundColor: AppColors.normalBlue,
                textColor: Colors.white,
                hoverColor: AppColors.normalBlueHover,
                pressedColor: AppColors.normalBlueActive,
                width: double.infinity,
                height: 46.h,
                borderRadius: 10,
              ),
              SizedBox(height: AppSpacing.v8),
              TextButton(
                onPressed: onViewProperty,
                child: Text(
                  'عرض العقار',
                  style:
                      AppTextStyles.cairoFont14SecondaryMediumW500(
                        fontSize: 13,
                        color: AppColors.normalBlue,
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.normalBlue,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
