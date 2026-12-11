import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';
import 'profile_menu_card.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontFamily: AppFontFamily.cairoSemiBold,
            fontSize: 14.sp,
            color: AppColors.colorTextSecondary,
          ),
        ),
        SizedBox(height: 8.h),
        ProfileMenuCard(children: children),
      ],
    );
  }
}
