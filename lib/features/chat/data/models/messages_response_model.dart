import 'message_model.dart';

class MessagesResponseModel {
  final List<MessageModel> messages;
  final int page;
  final int limit;
  final int total;

  const MessagesResponseModel({
    required this.messages,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory MessagesResponseModel.fromJson(Map<String, dynamic> json) {
    return MessagesResponseModel(
      messages: (json['messages'] as List)
          .map((e) => MessageModel.fromJson(e))
          .toList(),
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'messages': messages.map((e) => e.toJson()).toList(),
    'page': page,
    'limit': limit,
    'total': total,
  };
}
