import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';


class UserProfileCard extends StatelessWidget {
  const UserProfileCard({
    super.key,
    this.name = 'أحمد محمد',
    this.email = 'ahmed@example.com',
    this.phone = '+20 100 123 4567',
    this.avatarImage,
  });

  final String name;
  final String email;
  final String phone;
  final ImageProvider? avatarImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          constraints: BoxConstraints(minHeight: 268.h),
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.lightGold,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.e2White),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: Offset(0, 1.h),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 48.r,
                    backgroundColor: AppColors.lightBlue,
                    foregroundImage: avatarImage,
                    child: Icon(
                      Icons.person_outline,
                      size: 48.sp,
                      color: AppColors.normalBlue,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Tooltip(
                      message: 'تغيير الصورة',
                      child: Material(
                        color: AppColors.normalBlue,
                        shape: CircleBorder(
                          side: BorderSide(
                            color: AppColors.lightGold,
                            width: 2.w,
                          ),
                        ),
                        child: InkWell(
                          onTap: () {},
                          customBorder: const CircleBorder(),
                          child: Padding(
                            padding: EdgeInsets.all(5.r),
                            child: Icon(
                              Icons.edit_outlined,
                              size: 16.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 16.sp,
                  color: AppColors.colorTextPrimary,
                ),
              ),
              Text(
                email,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoRegular,
                  fontSize: 12.sp,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              Text(
                phone,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoRegular,
                  fontSize: 11.sp,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: AppColors.normalGold,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  textStyle: TextStyle(
                    fontFamily: AppFontFamily.cairoBold,
                    fontSize: 12.sp,
                  ),
                ),
                child: const Text('تعديل البيانات'),
              ),
            ],
          ),
        ),
        SizedBox(height: 25.h),
      ],
    );
  }
}
