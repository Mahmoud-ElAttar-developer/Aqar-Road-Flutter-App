import 'notification_type.dart';

class NotificationModel {
  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String? propertyId;
  final String? conversationId;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.isRead,
    required this.propertyId,
    required this.conversationId,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'].toString(),
      type: NotificationType.fromJson(json['type']),
      title: json['title'],
      body: json['body'],
      createdAt: DateTime.parse(json['created_at']),
      isRead: json['is_read'],
      propertyId: json['property_id']?.toString(),
      conversationId: json['conversation_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.toJson(),
    'title': title,
    'body': body,
    'created_at': createdAt.toIso8601String(),
    'is_read': isRead,
    'property_id': propertyId,
    'conversation_id': conversationId,
  };
}
