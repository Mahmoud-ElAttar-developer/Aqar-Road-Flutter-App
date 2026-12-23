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
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: const Color(0xffc4c7c7), width: 1.w),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.cairoFont14PrimaryRegularW400()),

        SizedBox(height: 10.h),

        Container(
          width: double.infinity,
          constraints: BoxConstraints(minHeight: height?.h ?? 94.h),
          child: TextFormField(
            controller: controller,
            maxLines: null,
            minLines: height == null ? 3 : 1,
            textAlign: TextAlign.right,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: hintText,
              isDense: true,
              filled: true,
              fillColor: const Color(0xffffffff),
              visualDensity: const VisualDensity(vertical: -1),
              hintStyle: AppTextStyles.cairoFont14PrimaryRegularW400(
                fontSize: 12,
                height: 20 / 12,
                color: Color(0xff444748),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 12.h,
              ),
              border: border,
              enabledBorder: border,
              focusedBorder: border,
              errorBorder: border,
              focusedErrorBorder: border,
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
