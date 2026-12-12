import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AdditionalNotesWidget extends StatelessWidget {
  const AdditionalNotesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ملاحظات إضافية',
          style: AppTextStyles.cairoFont14PrimaryRegularW400(),
        ),

        SizedBox(height: 10.h),

        Container(
          width: double.infinity,
          height: 94.h,
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: const Color(0xffc4c7c7), width: 1.w),
          ),
          child: TextField(
            maxLines: null,
            expands: true,
            textAlign: TextAlign.right,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: 'أدخل أي ملاحظات خاصة بالموعد هنا...',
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
          ),
        ),
      ],
    );
  }
}
