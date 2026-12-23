import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';

class AuthRequiredDialog {
  AuthRequiredDialog._();

  static Future<bool> show(BuildContext context) async {
    if (getIt<AuthRepository>().isLoggedIn()) {
      return true;
    }

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final shouldLogin = await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.lightGold,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          contentPadding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 12.h),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.r,
                height: 64.r,
                decoration: const BoxDecoration(
                  color: AppColors.lightBlue,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline_rounded,
                  size: 32.sp,
                  color: AppColors.normalBlue,
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                isArabic ? 'تحتاج إلى تسجيل الدخول' : 'Login Required',

                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.normalBlue,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                isArabic
                    ? 'سجّل الدخول للاستفادة من هذه الميزة، أو يمكنك المتابعة كزائر.'
                    : 'Please login to access this feature, or continue browsing as a guest.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  height: 1.6,
                  color: AppColors.colorTextSecondary,
                ),
              ),
            ],
          ),

          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.normalGold,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 13.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  Navigator.of(dialogContext).pop(true);
                },
                child: Text(
                  isArabic ? ' تسجيل الدخول' : 'Login',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.normalBlue,
                  side: const BorderSide(color: AppColors.normalBlue),
                  padding: EdgeInsets.symmetric(vertical: 13.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  Navigator.of(dialogContext).pop(false);
                },
                child: Text(
                  isArabic ? 'المتابعة كزائر' : 'Continue as Guest',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
          ],
        );
      },
    );
    if (shouldLogin == true && context.mounted) {
      await Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const LoginPage()));
      return getIt<AuthRepository>().isLoggedIn();
    }
    return false;
  }
}
