import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 74.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightGrey.withValues(alpha: 0.25),
                shape: BoxShape.circle,
              ),
              child: IconTheme(
                data: IconThemeData(
                  size: 20.sp,
                  color: AppColors.normalBlue,
                ),
                child: icon,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 12.sp,
                  color: AppColors.colorTextPrimary,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Icon(
              Icons.chevron_right,
              size: 20.sp,
              color: AppColors.colorTextSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
