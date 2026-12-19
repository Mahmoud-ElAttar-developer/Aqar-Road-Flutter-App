import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/notifications/data/models/notification_model.dart';
import 'package:real_estate_app/features/notifications/data/models/notifications_response_model.dart';
import 'package:real_estate_app/features/notifications/data/repositories/notifications_repository.dart';
part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepository repository;

  NotificationsCubit(this.repository) : super(const NotificationsState());

  static const int _pageSize = 20;

  Future<void> getNotifications({bool refresh = false}) async {
    if (state.status == NotificationsStatus.loading && !refresh) {
      return;
    }
    if (refresh) {
      emit(
        state.copyWith(status: NotificationsStatus.loading, clearError: true),
      );
    } else if (state.status == NotificationsStatus.initial) {
      emit(state.copyWith(status: NotificationsStatus.loading));
    }

    try {
      final results = await Future.wait([
        repository.getNotifications(page: 1, pageSize: _pageSize),
        repository.getUnreadCount(),
      ]);

      if (isClosed) return;

      final response = results[0] as NotificationsResponseModel;
      final unreadCount = results[1] as int;

      emit(
        state.copyWith(
          status: NotificationsStatus.success,
          notifications: response.items,
          unreadCount: unreadCount,
          currentPage: response.page,
          totalPages: response.totalPages,
          isLoadingMore: false,
          clearError: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          status: NotificationsStatus.failure,
          errorMessage: _errorMessage(error),
          isLoadingMore: false,
        ),
      );
    }
  }

  Future<void> refreshUnreadCount() async {
    try {
      final count = await repository.getUnreadCount();

      if (isClosed) return;

      emit(state.copyWith(unreadCount: count));
    } catch (_) {
      // Keep the previous count if the request fails.
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status != NotificationsStatus.success) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true));

    try {
      final response = await repository.getNotifications(
        page: state.currentPage + 1,
        pageSize: _pageSize,
      );

      if (isClosed) return;

      final existingIds = state.notifications.map((e) => e.id).toSet();

      final newItems = response.items
          .where((item) => !existingIds.contains(item.id))
          .toList();

      emit(
        state.copyWith(
          notifications: [...state.notifications, ...newItems],
          currentPage: response.page,
          totalPages: response.totalPages,
          isLoadingMore: false,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          isLoadingMore: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  Future<bool> markAsRead(String notificationId) async {
    final notification = state.notifications
        .where((item) => item.id == notificationId)
        .firstOrNull;

    if (notification == null || notification.isRead) {
      return true;
    }

    if (state.markingAsRead.contains(notificationId)) {
      return false;
    }

    emit(
      state.copyWith(markingAsRead: {...state.markingAsRead, notificationId}),
    );

    try {
      await repository.markAsRead(notificationId);

      if (isClosed) return false;

      final updatedNotifications = state.notifications.map((item) {
        if (item.id == notificationId) {
          return NotificationModel(
            id: item.id,
            title: item.title,
            message: item.message,
            type: item.type,
            channel: item.channel,
            isRead: true,
            readAtUtc: DateTime.now().toUtc(),
            createdAtUtc: item.createdAtUtc,
            expiresAtUtc: item.expiresAtUtc,
            propertyInquiryId: item.propertyInquiryId,
            deliveryStatus: item.deliveryStatus,
          );
        }

        return item;
      }).toList();

      emit(
        state.copyWith(
          notifications: updatedNotifications,
          unreadCount: (state.unreadCount - 1).clamp(0, 999999).toInt(),
          markingAsRead: {...state.markingAsRead}..remove(notificationId),
        ),
      );

      return true;
    } catch (error) {
      if (isClosed) return false;

      emit(
        state.copyWith(
          markingAsRead: {...state.markingAsRead}..remove(notificationId),
          errorMessage: _errorMessage(error),
        ),
      );

      return false;
    }
  }

  String _errorMessage(Object error) {
    if (error is Failure) {
      return error.message;
    }

    return 'unknownError';
  }
}
