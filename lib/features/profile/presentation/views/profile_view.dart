import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_state.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/profile_section_account.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/profile_section_preferences.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/user_profile_card.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ProfileView extends StatelessWidget {
  final bool showBackButton;

  const ProfileView({super.key, this.showBackButton = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EditProfileCubit>()..loadProfile(),
      child: BlocConsumer<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state.isLoggedOut) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            );
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        builder: (context, state) {
          final profile = state.profile;

          return Scaffold(
            backgroundColor: AppColors.lightGold,
            appBar: CustomAppBar(
              title: AppLocalizations.of(context)!.myAccount,
              showBackButton: showBackButton,
            ),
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
                    if (state.isLoading && profile == null)
                      const Center(child: CircularProgressIndicator())
                    else
                      UserProfileCard(
                        name: profile?.name ?? '',
                        email: profile?.email ?? '',
                        phone: profile?.phone ?? '',
                        countryCode: profile?.countryCode ?? state.countryCode,
                      ),
                    const ProfileSectionAccount(),
                    const ProfileSectionPreferences(),
                    ElevatedButton.icon(
                      onPressed: state.isLoading
                          ? null
                          : () => context.read<EditProfileCubit>().logout(),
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
                      icon: Transform.rotate(
                        angle: Directionality.of(context) == TextDirection.rtl
                            ? 0
                            : 3.141592653589793,
                        child: const Icon(Icons.logout, weight: 700, size: 25),
                      ),
                      label: Text(AppLocalizations.of(context)!.logout),
                    ),
                    SizedBox(height: 10.h),
                    TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('سيتم تفعيل هذه الميزة قريباً'),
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
                      label: Text(AppLocalizations.of(context)!.deleteAccount),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
