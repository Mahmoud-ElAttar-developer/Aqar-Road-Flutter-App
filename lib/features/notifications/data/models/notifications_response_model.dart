import 'notification_model.dart';

class NotificationsResponseModel {
  final List<NotificationModel> notifications;

  final int unreadCount;
  final int page;
  final int limit;
  final int total;

  const NotificationsResponseModel({
    required this.notifications,
    required this.unreadCount,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory NotificationsResponseModel.fromJson(Map<String, dynamic> json) {
    return NotificationsResponseModel(
      notifications: (json['notifications'] as List)
          .map((e) => NotificationModel.fromJson(e))
          .toList(),
      unreadCount: json['unread_count'],
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'notifications': notifications.map((e) => e.toJson()).toList(),
    'unread_count': unreadCount,
    'page': page,
    'limit': limit,
    'total': total,
  };
}
