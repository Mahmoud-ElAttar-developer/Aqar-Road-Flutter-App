import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/profile/presentation/profile_sections/profile_section_account.dart';
import 'package:real_estate_app/features/profile/presentation/profile_sections/profile_section_preferences.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/widgets_menu_card/user_profile_card.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_font_family.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: CustomAppBar(title: 'حسابي'),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: EdgeInsets.only(top: 24.h, bottom: 32.h),
            children: [
              UserProfileCard(),
              ProfileSectionAccount(),
              ProfileSectionPreferences(),
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlueHover,
                  foregroundColor: AppColors.normalBlue,
                  minimumSize: Size(0, 48.h),
                  padding: EdgeInsets.all(12.r),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  textStyle: TextStyle(
                    fontFamily: AppFontFamily.cairoBold,
                    fontSize: 12.sp,
                  ),
                ),
                icon: Icon(Icons.logout, size: 20.sp),
                label: const Text('تسجيل الخروج'),
              ),
              SizedBox(height: 10.h),
              TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.redColor,
                  padding: EdgeInsets.all(12.r),
                  textStyle: TextStyle(
                    fontFamily: AppFontFamily.cairoBold,
                    fontSize: 12.sp,
                  ),
                ),
                icon: Icon(Icons.delete_outline, size: 20.sp),
                label: const Text('حذف الحساب'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
