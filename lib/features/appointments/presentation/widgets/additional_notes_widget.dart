import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AdditionalNotesWidget extends StatelessWidget {
  final String title;
  final String hintText;
  final double? height;
  final String? Function(String? value)? validator;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const AdditionalNotesWidget({
    super.key,
    required this.title,
    required this.hintText,
    this.height,
    this.validator,
    this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.cairoFont14PrimaryRegularW400()),

        SizedBox(height: 10.h),

        Container(
          width: double.infinity,
          height: height?.h ?? 94.h,
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: const Color(0xffc4c7c7), width: 1.w),
          ),
          child: TextFormField(
            controller: controller,
            maxLines: null,
            expands: true,
            textAlign: TextAlign.right,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: AppTextStyles.cairoFont14PrimaryRegularW400(
                fontSize: 12,
                height: 20 / 12,
                color: Color(0xff444748),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 12.h,
              ),
              border: InputBorder.none,
            ),
            keyboardType: keyboardType,
            validator:
                validator ??
                (value) {
                  if (value!.isEmpty) {
                    return 'هذا الحقل مطلوب...';
                  }
                  return null;
                },
          ),
        ),
      ],
    );
  }
}
