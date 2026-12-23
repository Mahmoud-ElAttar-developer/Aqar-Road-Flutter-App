import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../view_models/cubit/notifications_cubit.dart';
import '../../data/models/notification_model.dart';
import '../../data/models/notification_type.dart';
import '../widgets/notification_card.dart';
import '../widgets/notification_section.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()..addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<NotificationsCubit>().getNotifications(refresh: true);
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<NotificationsCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: CustomAppBar(
        title: localization.notifications,
        showBackButton: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              if (state.status == NotificationsStatus.loading &&
                  state.notifications.isEmpty) {
                return const CustomLoadingIndicator();
              }

              if (state.status == NotificationsStatus.failure &&
                  state.notifications.isEmpty) {
                return CustomErrorState(
                  title: localization.unknownError,
                  message: state.errorMessage == 'unknownError'
                      ? localization.unknownError
                      : state.errorMessage,
                  retryLabel: localization.retry,
                  onRetry: () {
                    context.read<NotificationsCubit>().getNotifications(
                      refresh: true,
                    );
                  },
                );
              }

              if (state.status == NotificationsStatus.success &&
                  state.notifications.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () => context
                      .read<NotificationsCubit>()
                      .getNotifications(refresh: true),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 150),
                      CustomEmptyState(
                        icon: Icons.notifications_off_outlined,
                        title: localization.noNotifications,
                        description: localization.noNotificationsDescription,
                      ),
                    ],
                  ),
                );
              }

              final groups = _groupNotifications(
                state.notifications,
                localization,
              );

              return RefreshIndicator(
                onRefresh: () => context
                    .read<NotificationsCubit>()
                    .getNotifications(refresh: true),
                child: ListView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: EdgeInsets.only(top: 22.h, bottom: 16.h),
                  children: [
                    ...groups.entries.map((entry) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: NotificationSection(
                          title: entry.key,
                          children: entry.value.map((notification) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: NotificationCard(
                                title: notification.title,
                                description: notification.message,
                                time: DateFormat(
                                  'HH:mm',
                                ).format(notification.createdAtUtc.toLocal()),
                                icon: _getNotificationIcon(notification.type),
                                isRead: notification.isRead,
                                onTap: () {
                                  context.read<NotificationsCubit>().markAsRead(
                                    notification.id,
                                  );
                                },
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }),
                    if (state.isLoadingMore)
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: CustomLoadingIndicator(),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Map<String, List<NotificationModel>> _groupNotifications(
    List<NotificationModel> notifications,
    AppLocalizations localization,
  ) {
    final now = DateTime.now();

    final today = <NotificationModel>[];
    final yesterday = <NotificationModel>[];
    final older = <NotificationModel>[];

    for (final notification in notifications) {
      final date = notification.createdAtUtc.toLocal();

      if (DateUtils.isSameDay(date, now)) {
        today.add(notification);
      } else if (DateUtils.isSameDay(
        date,
        now.subtract(const Duration(days: 1)),
      )) {
        yesterday.add(notification);
      } else {
        older.add(notification);
      }
    }

    final groups = <String, List<NotificationModel>>{};

    if (today.isNotEmpty) {
      groups[localization.today] = today;
    }

    if (yesterday.isNotEmpty) {
      groups[localization.yesterday] = yesterday;
    }

    if (older.isNotEmpty) {
      groups[localization.older] = older;
    }

    return groups;
  }

  IconData _getNotificationIcon(NotificationType type) {
    switch (type) {
      case NotificationType.newInquiry:
        return Icons.apartment_outlined;

      case NotificationType.priceDrop:
        return Icons.trending_down_rounded;

      case NotificationType.newMessage:
        return Icons.message_outlined;

      case NotificationType.appUpdate:
        return Icons.info_outline_rounded;

      case NotificationType.unknown:
        return Icons.notifications_none_rounded;
    }
  }
}
