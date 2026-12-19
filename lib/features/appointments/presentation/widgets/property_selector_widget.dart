import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class PropertySelectorWidget extends StatelessWidget {
  const PropertySelectorWidget({
    super.key,
    this.title,
    this.hint = 'اختر العقار...',
    this.onTap,
    this.imageUrl,
  });

  final String? title;
  final String hint;
  final VoidCallback? onTap;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final hasValue = title != null && title!.isNotEmpty;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: double.infinity,
        height: 82.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xFF6F643D), width: 1.w),
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              // Property icon
              imageUrl != null
                  ? Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: AppColors.e2White,
                        borderRadius: BorderRadius.circular(9.r),
                        image: DecorationImage(
                          image: NetworkImage(imageUrl!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                  : Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: AppColors.e2White,
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Icon(
                        Icons.apartment_rounded,
                        size: 25.sp,
                        color: const Color(0xFF444444),
                      ),
                    ),

              SizedBox(width: 12.w),

              // Title
              Expanded(
                child: Text(
                  hasValue ? title! : hint,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(
                    fontSize: 12,
                    height: 20 / 12,
                    color: hasValue
                        ? const Color(0xFF333333)
                        : const Color(0xff444748),
                  ),
                ),
              ),

              SizedBox(width: 8.w),

              // Dropdown arrow
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 24.sp,
                color: const Color(0xFF777777),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
