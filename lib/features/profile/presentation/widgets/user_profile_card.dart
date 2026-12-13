import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_font_family.dart';
import '../../data/models/profile_model.dart';
import '../view_models/edit_profile/edit_profile_cubit.dart';
import '../views/edit_profile_view.dart';
import 'profile_avatar.dart';

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({
    super.key,
    this.id = '',
    this.name = '',
    this.email = '',
    this.phone = '',
    this.countryCode = '',
    this.avatarImage,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final String countryCode;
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
              const ProfileAvatar(),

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
                onPressed: () {
                  final editProfileCubit =
                  context.read<EditProfileCubit>();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: editProfileCubit,
                        child: EditProfileView(
                          profile: ProfileModel(
                            id: id,
                            name: name,
                            email: email,
                            phone: phone,
                            countryCode: countryCode,
                          ),
                        ),
                      ),
                    ),
                  );
                },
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