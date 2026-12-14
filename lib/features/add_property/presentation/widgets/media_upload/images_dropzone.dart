import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

class ImagesDropzone extends StatelessWidget {
  const ImagesDropzone({super.key, required this.onPickImages});

  final VoidCallback onPickImages;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: const Radius.circular(12),
        color: AppColors.normalGold.withValues(alpha: 0.45),
        dashPattern: const [6, 4],
        padding: EdgeInsets.zero,
      ),
      child: GestureDetector(
        onTap: onPickImages,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.v24,
          ),
          decoration: BoxDecoration(
            color: AppColors.lightGoldHover,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.file_upload_outlined,
                size: 28.r,
                color: AppColors.normalGold,
              ),
              SizedBox(height: AppSpacing.v8),
              Text(
                'اسحب الصور هنا أو اضغط للرفع',
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont14SecondaryMediumW500(
                  fontSize: 13,
                  height: 1.4,
                  color: AppColors.colorTextPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.v4),
              Text(
                'حد أقصى 10 ميجا للصورة — PNG, JPG, WEBP',
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont10SecondaryMediumW500(
                  fontSize: 11,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.v16),
              CustomPrimaryButton(
                text: 'اختر من جهازك',
                onPressed: onPickImages,
                backgroundColor: AppColors.normalGold,
                textColor: Colors.white,
                hoverColor: AppColors.normalGoldHover,
                pressedColor: AppColors.normalGoldActive,
                width: 150.w,
                height: 40.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
