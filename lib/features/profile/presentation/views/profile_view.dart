import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_state.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/profile_section_account.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/profile_section_preferences.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/user_profile_card.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_font_family.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EditProfileCubit(),
      child: Scaffold(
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
                BlocBuilder<EditProfileCubit, EditProfileState>(
                  buildWhen: (previous, current) =>
                      previous.updatedProfile != current.updatedProfile,
                  builder: (context, state) {
                    final profile = state.updatedProfile;

                    return UserProfileCard(
                      name: profile?.name ?? '',
                      email: profile?.email ?? '',
                      phone: profile?.phone ?? '',
                      countryCode: profile?.countryCode ?? state.countryCode,
                    );
                  },
                ),
                ProfileSectionAccount(),
                ProfileSectionPreferences(),
                ElevatedButton.icon(
                  onPressed: () async {
                    await getIt<AuthRepository>().logout();
                    if (!context.mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                      (route) => false,
                    );
                  },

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
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم تفعيل هذه الميزة عند ربط الـ API'),
                      ),
                    );
                  },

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
      ),
    );
  }
}
