import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/profile/presentation/views/notifications/widgets/notification_card.dart';
import 'package:real_estate_app/features/profile/presentation/views/notifications/widgets/notification_section.dart';

import '../../../../../core/theme/app_colors.dart';



class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: CustomAppBar(
        title: 'الإشعارات ',
        showBackButton: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ListView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: EdgeInsets.only(top: 22.h, bottom: 16.h),
              children: [
                NotificationSection(
                  title: 'اليوم',
                  children: [
                    NotificationCard(
                      title: 'عقار جديد يطابق بحثك',
                      description: 'تمت إضافة شقة 3 غرف نوم في المارينا بسعر مناسب لك.',
                      time: 'منذ ساعتين',
                      icon: Icons.apartment,
                    ),
                    SizedBox(height: 8.h),
                    NotificationCard(
                      title: 'انخفاض في السعر',
                      description: 'انخفض سعر الفيلا التي قمت بحفظها في المرابع العربية بنسبة 5%.',
                      time: 'منذ 5 ساعات',
                      icon: Icons.trending_down,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                NotificationSection(
                  title: 'الأمس',
                  children: [
                    NotificationCard(
                      title: 'رسالة جديدة من الوكيل',
                      description:
                          'أحمد أرسل لك رسالة بخصوص موعد المعاينة غداً.',
                      time: 'أمس، 14:30',
                      icon: Icons.chat_outlined,
                    ),
                    SizedBox(height: 8.h),
                    NotificationCard(
                      title: 'تحديث التطبيق',
                      description: 'تم تحديث التطبيق بميزات جديدة لتسهيل البحث عن عقارك.',
                      time: 'أمس، 09:00',
                      icon: Icons.info_outline,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


