import 'package:flutter_bloc/flutter_bloc.dart';
part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(NotificationsInitial());

  List<Map<String, dynamic>> todayNotifications = [];
  List<Map<String, dynamic>> yesterdayNotifications = [];

  void getNotifications() {
    emit(NotificationsLoaded(
      todayNotifications: todayNotifications,
      yesterdayNotifications: yesterdayNotifications,
    ));
  }

  void markAllAsRead() {
    emit(NotificationsLoaded(
      todayNotifications: todayNotifications,
      yesterdayNotifications: yesterdayNotifications,
    ));
  }
}
