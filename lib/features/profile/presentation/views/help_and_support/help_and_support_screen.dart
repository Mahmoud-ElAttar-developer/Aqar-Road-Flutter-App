import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/profile/presentation/views/help_and_support/widgets/faq_item.dart';
import 'package:real_estate_app/features/profile/presentation/views/help_and_support/widgets/support_contact_card.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: const CustomAppBar(
        title: 'المساعدة والدعم',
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
              Text(
                'تواصل معنا',
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 16.sp,
                  color: Color(0xff1a1c1c),
                ),
              ),
              SizedBox(height: 16.h),
              SupportContactCard(
                title: 'واتساب',
                icon: Icons.chat_outlined,
              ),
              SizedBox(height: 16.h),
              SupportContactCard(
                title: 'اتصال هاتفي',
                subtitle: '1001234567',
                icon: Icons.phone_outlined,
              ),
              SizedBox(height: 16.h),
              SupportContactCard(
                title: 'البريد الإلكتروني',
                subtitle: 'support@brand.com',
                icon: Icons.mail_outline,
              ),
              SizedBox(height: 50.h),
              Text(
                'الأسئلة الشائعة',
                style: TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 16.sp,
                  color: AppColors.colorTextPrimary,
                ),
              ),
              SizedBox(height: 16.h),
              FaqItem(question: 'كيف يمكنني إضافة عقار جديد؟'),
              SizedBox(height: 16.h),
              FaqItem(question: 'كيف أقوم بتعديل بيانات حسابي؟'),
              SizedBox(height: 16.h),
              FaqItem(question: 'ما هي رسوم نشر إعلان عقاري؟'),
            ],
          ),
        ),
      ),
    );
  }
}
