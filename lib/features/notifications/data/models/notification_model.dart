import 'notification_type.dart';

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final String channel;
  final bool isRead;
  final DateTime? readAtUtc;
  final DateTime createdAtUtc;
  final DateTime? expiresAtUtc;
  final String? propertyInquiryId;
  final String? deliveryStatus;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.channel,
    required this.isRead,
    this.readAtUtc,
    required this.createdAtUtc,
    this.expiresAtUtc,
    this.propertyInquiryId,
    this.deliveryStatus,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'].toString(),
      title: json['title']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      type: NotificationType.fromJson(json['type']?.toString()),
      channel: json['channel']?.toString() ?? '',
      isRead: json['isRead'] as bool? ?? false,
      readAtUtc: json['readAtUtc'] != null
          ? DateTime.tryParse(json['readAtUtc'].toString())
          : null,
      createdAtUtc: DateTime.parse(json['createdAtUtc'].toString()),
      expiresAtUtc: json['expiresAtUtc'] != null
          ? DateTime.tryParse(json['expiresAtUtc'].toString())
          : null,
      propertyInquiryId: json['propertyInquiryId']?.toString(),
      deliveryStatus: json['deliveryStatus']?.toString(),
    );
  }
}
