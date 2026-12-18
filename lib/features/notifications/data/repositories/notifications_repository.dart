import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:real_estate_app/features/notifications/data/models/notification_model.dart';
import 'package:real_estate_app/features/notifications/data/models/notifications_request_model.dart';
import 'package:real_estate_app/features/notifications/data/models/notifications_response_model.dart';

class NotificationsRepository {
  final NotificationsRemoteDataSource notificationsRemoteDataSource;
  NotificationsRepository(this.notificationsRemoteDataSource);

  Future<NotificationsResponseModel> getNotifications({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      return await notificationsRemoteDataSource.getNotifications(
        NotificationsRequestModel(page: page, pageSize: pageSize),
      );
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<int> getUnreadCount() async {
    try {
      return await notificationsRemoteDataSource.getUnreadCount();
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<NotificationModel> getNotificationDetails(
    String notificationId,
  ) async {
    try {
      return await notificationsRemoteDataSource.getNotificationDetails(
        notificationId,
      );
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      await notificationsRemoteDataSource.markAsRead(notificationId);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }
}
