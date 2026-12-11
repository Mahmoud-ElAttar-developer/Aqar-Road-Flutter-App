import 'conversation_model.dart';

class ConversationsResponseModel {
  final List<ConversationModel> conversations;
  final int page;
  final int limit;
  final int total;

  const ConversationsResponseModel({
    required this.conversations,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory ConversationsResponseModel.fromJson(Map<String, dynamic> json) {
    return ConversationsResponseModel(
      conversations: (json['conversations'] as List)
          .map((e) => ConversationModel.fromJson(e))
          .toList(),
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'conversations': conversations.map((e) => e.toJson()).toList(),
    'page': page,
    'limit': limit,
    'total': total,
  };
}
