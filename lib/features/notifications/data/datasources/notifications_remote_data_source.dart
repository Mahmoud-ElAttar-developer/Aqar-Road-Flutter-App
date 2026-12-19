import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/notifications/data/models/notification_model.dart';
import 'package:real_estate_app/features/notifications/data/models/notifications_request_model.dart';
import 'package:real_estate_app/features/notifications/data/models/notifications_response_model.dart';

class NotificationsRemoteDataSource {
  final DioClient dioClient;
  NotificationsRemoteDataSource(this.dioClient);

  Future<NotificationsResponseModel> getNotifications(
    NotificationsRequestModel request,
  ) async {
    final response = await dioClient.get(
      ApiConstants.notificationEndpoint,
      queryParameters: request.toJson(),
    );
    return NotificationsResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<int> getUnreadCount() async {
    final response = await dioClient.get(
      ApiConstants.notificationUnreadCountEndpoint,
    );
    return (response.data as num).toInt();
  }

  Future<NotificationModel> getNotificationDetails(
    String notificationId,
  ) async {
    final response = await dioClient.get(
      '${ApiConstants.notificationEndpoint}/$notificationId',
    );
    return NotificationModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> markAsRead(String notificationId) async {
    await dioClient.patch(
      '${ApiConstants.notificationEndpoint}/$notificationId/read',
    );
  }
}
