
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_state.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 48.r,
              backgroundColor: AppColors.lightBlue,
              foregroundImage: state.selectedImage != null
                  ? FileImage(state.selectedImage!)
                  : null,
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
                    onTap: () async {
                      try {
                        await context.read<EditProfileCubit>().pickImage();
                      } catch (_) {
                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('حدث خطأ أثناء اختيار الصورة'),
                          ),
                        );
                      }
                    },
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
        );
      },
    );
  }
}
