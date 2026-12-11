
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,

      appBar: const CustomAppBar(
        title: 'سياسة الخصوصية',
        showBackButton: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.v24,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s24,
              vertical: AppSpacing.v24,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: AppColors.darkGrey,
                width: 1.w,
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildParagraph(
                  'نحن نقدر خصوصيتك ونلتزم بحماية بياناتك الشخصية. '
                  'توضح هذه السياسة كيفية جمع معلوماتك واستخدامها ومشاركتها.',
                ),

                SizedBox(height: AppSpacing.v32),

                _buildSection(
                  title: '1. جمع المعلومات',
                  description:
                      'نقوم بجمع المعلومات التي تقدمها لنا مباشرة عند إنشاء حساب، '
                      'مثل الاسم، وعنوان البريد الإلكتروني، ورقم الهاتف.',
                ),

                SizedBox(height: AppSpacing.v32),

                _buildSection(
                  title: '2. استخدام المعلومات',
                  description:
                      'نستخدم معلوماتك لتقديم خدماتنا وتحسينها، والتواصل معك بشأن '
                      'تحديثات الحساب أو العروض الترويجية.',
                ),

                SizedBox(height: AppSpacing.v32),

                _buildSection(
                  title: '3. مشاركة المعلومات',
                  description:
                      'لا نقوم ببيع معلوماتك الشخصية لأطراف ثالثة. قد نشارك '
                      'معلوماتك مع مزودي الخدمات الذين يساعدوننا في تشغيل '
                      'المنصة، وذلك بموجب اتفاقيات سرية صارمة.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(
      text,
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      style: AppTextStyles.cairoFont14SecondaryMediumW500(
        fontSize: 16,
        height: 1.8,
        color: AppColors.colorTextPrimary,
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          style: AppTextStyles.cairoFont16BlueBoldW700(
            fontSize: 16,
          ),
        ),

        SizedBox(height: AppSpacing.v8),

        _buildParagraph(description),
      ],
    );
  }
}
