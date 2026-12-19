import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    this.isRead = false,
    this.onTap,
  });

  final String title;
  final String description;
  final String time;
  final IconData icon;
  final bool isRead;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightGrey.withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(16.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.lightBlueHover,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  textDirection: TextDirection.ltr,
                  size: 24.sp,
                  color: AppColors.normalBlue,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    fontFamily: AppFontFamily.cairoSemiBold,
                                    fontSize: 16.sp,
                                    color: AppColors.darkBlueHover,
                                  ),
                                ),
                              ),
                              if (!isRead) ...[
                                SizedBox(width: 5.w),
                                Container(
                                  width: 7.r,
                                  height: 7.r,
                                  decoration: const BoxDecoration(
                                    color: AppColors.normalBlue,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          time,
                          style: TextStyle(
                            fontFamily: AppFontFamily.cairoSemiBold,
                            fontSize: 12.sp,
                            height: 1.5,
                            letterSpacing: 0,
                            color: const Color(0xff444748),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      description,
                      style: TextStyle(
                        fontFamily: AppFontFamily.cairoRegular,
                        fontSize: 12.sp,
                        color: AppColors.colorTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
