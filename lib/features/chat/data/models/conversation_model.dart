import 'conversation_status.dart';

class ConversationModel {
  final String id;
  final String participantId;
  final String participantName;
  final String? participantAvatarUrl;
  final String? propertyTitle;
  final String? propertyId;
  final String lastMessage;
  final DateTime lastMessageAt;
  final int unreadCount;
  final ConversationStatus status;

  const ConversationModel({
    required this.id,
    required this.participantId,
    required this.participantName,
    required this.participantAvatarUrl,
    required this.propertyTitle,
    required this.propertyId,
    required this.lastMessage,
    required this.lastMessageAt,
    required this.unreadCount,
    required this.status,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['id'].toString(),
      participantId: json['participant_id'].toString(),
      participantName: json['participant_name'],
      participantAvatarUrl: json['participant_avatar_url'],
      propertyTitle: json['property_title'],
      propertyId: json['property_id']?.toString(),
      lastMessage: json['last_message'],
      lastMessageAt: DateTime.parse(json['last_message_at']),
      unreadCount: json['unread_count'],
      status: ConversationStatus.fromJson(json['status']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'participant_id': participantId,
    'participant_name': participantName,
    'participant_avatar_url': participantAvatarUrl,
    'property_title': propertyTitle,
    'property_id': propertyId,
    'last_message': lastMessage,
    'last_message_at': lastMessageAt.toIso8601String(),
    'unread_count': unreadCount,
    'status': status.toJson(),
  };
}
