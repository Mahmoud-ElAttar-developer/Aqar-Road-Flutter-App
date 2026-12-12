import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/notifications/presentation/view_models/cubit/notifications_cubit.dart';
import 'package:real_estate_app/features/notifications/presentation/widgets/notification_card.dart';
import 'package:real_estate_app/features/notifications/presentation/widgets/notification_section.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationsCubit()..getNotifications(),
      child: Scaffold(
        backgroundColor: AppColors.lightGold,
        appBar: const CustomAppBar(
          title: 'الإشعارات',
          showBackButton: true,
        ),
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, state) {
                  final cubit = context.read<NotificationsCubit>();
                  final isEmpty = cubit.todayNotifications.isEmpty &&
                      cubit.yesterdayNotifications.isEmpty;

                  if (isEmpty) {
                    return const Center(
                      child: CustomEmptyState(
                        icon: Icons.notifications_off_outlined,
                        title: 'لا توجد إشعارات حالياً',
                        description: 'سنقوم بإشعارك فور توفر تحديثات أو عقارات جديدة',
                      ),
                    );
                  }

                  return ListView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: EdgeInsets.only(top: 22.h, bottom: 16.h),
                    children: [
                      if (cubit.todayNotifications.isNotEmpty)
                        NotificationSection(
                          title: 'اليوم',
                          children: cubit.todayNotifications.map((item) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: NotificationCard(
                                title: item['title'] ?? '',
                                description: item['description'] ?? '',
                                time: item['time'] ?? '',
                                icon: item['icon'] ?? Icons.notifications_none,
                              ),
                            );
                          }).toList(),
                        ),
                      if (cubit.yesterdayNotifications.isNotEmpty) ...[
                        SizedBox(height: 16.h),
                        NotificationSection(
                          title: 'الأمس',
                          children: cubit.yesterdayNotifications.map((item) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: NotificationCard(
                                title: item['title'] ?? '',
                                description: item['description'] ?? '',
                                time: item['time'] ?? '',
                                icon: item['icon'] ?? Icons.notifications_none,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
