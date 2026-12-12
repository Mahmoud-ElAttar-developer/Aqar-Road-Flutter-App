import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/help_and_legal/presentation/view_models/cubit/help_and_legal_cubit.dart';
import 'package:real_estate_app/features/help_and_legal/presentation/widgets/faq_item.dart';
import 'package:real_estate_app/features/help_and_legal/presentation/widgets/support_contact_card.dart';

class HelpAndSupportView extends StatelessWidget {
  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpAndLegalCubit()..loadSupportData(),
      child: Scaffold(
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
                    color: const Color(0xff1a1c1c),
                  ),
                ),
                SizedBox(height: 16.h),
                const SupportContactCard(
                  title: 'واتساب',
                  icon: Icons.chat_outlined,
                ),
                SizedBox(height: 16.h),
                const SupportContactCard(
                  title: 'اتصال هاتفي',
                  subtitle: '1001234567',
                  icon: Icons.phone_outlined,
                ),
                SizedBox(height: 16.h),
                const SupportContactCard(
                  title: 'البريد الإلكتروني',
                  subtitle: 'support@brand.com',
                  icon: Icons.mail_outline,
                ),
                SizedBox(height: 30.h),
                Text(
                  'الأسئلة الشائعة',
                  style: TextStyle(
                    fontFamily: AppFontFamily.cairoBold,
                    fontSize: 16.sp,
                    color: AppColors.colorTextPrimary,
                  ),
                ),
                SizedBox(height: 16.h),
                BlocBuilder<HelpAndLegalCubit, HelpAndLegalState>(
                  builder: (context, state) {
                    final faqs = context.read<HelpAndLegalCubit>().faqs;

                    if (faqs.isEmpty) {
                      return const CustomEmptyState(
                        icon: Icons.help_outline_rounded,
                        title: 'لا توجد أسئلة شائعة حالياً',
                        description: 'سيتم إضافة الأسئلة وإجاباتها قريباً',
                      );
                    }

                    return Column(
                      children: faqs.map((faq) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: FaqItem(
                            question: faq['question'] ?? '',
                            answer: faq['answer'] ?? '',
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
