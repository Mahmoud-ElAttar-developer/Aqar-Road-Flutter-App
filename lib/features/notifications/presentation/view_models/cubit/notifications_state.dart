part of 'notifications_cubit.dart';

abstract class NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<Map<String, dynamic>> todayNotifications;
  final List<Map<String, dynamic>> yesterdayNotifications;

  NotificationsLoaded({
    required this.todayNotifications,
    required this.yesterdayNotifications,
  });
}

class NotificationsError extends NotificationsState {
  final String message;
  NotificationsError(this.message);
}
