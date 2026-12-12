import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_font_family.dart';
import '../../../../core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';

class LegalContent extends StatelessWidget {
  const LegalContent({
    super.key,
    required this.title,
    required this.content,
  });

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: CustomAppBar(
        title: title,
        showBackButton: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: EdgeInsets.all(16.r),
            children: [
              Container(
                width: double.infinity,
                constraints: BoxConstraints(minHeight: 329.h),
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xffc4c7c7),
                  ),
                ),
                child: Text(
                  content,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: AppFontFamily.cairoRegular,
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}