import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_font_family.dart';


class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: const CustomAppBar(
        title: 'الشروط والأحكام',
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
                  'مرحبًا بكم في منصتنا العقارية. باستخدامكم لهذا التطبيق، فإنكم '
                      'توافقون على الالتزام بالشروط والأحكام التالية. يرجى قراءتها بعناية '
                      'قبل استخدام خدماتنا.\n\n'
                      '1. استخدام الخدمة\n'
                      'يجب أن يكون عمرك 18 عامًا أو أكثر لاستخدام هذه الخدمة. أنت '
                      'مسؤول عن الحفاظ على سرية معلومات حسابك.\n\n'
                      '2. المحتوى\n'
                      'يجب أن تكون جميع المعلومات المقدمة في القوائم العقارية دقيقة '
                      'ومحدثة. نحتفظ بالحق في إزالة أي محتوى ينتهك سياساتنا.\n\n'
                      '3. تحديد المسؤولية\n'
                      'لا نتحمل المسؤولية عن أي أضرار مباشرة أو غير مباشرة تنشأ عن '
                      'استخدامك للمنصة أو عدم قدرتك على استخدامها.',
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