import 'conversation_status.dart';

class ConversationsRequestModel {
  final String? query;
  final ConversationStatus? status;
  final int page;
  final int limit;

  const ConversationsRequestModel({
    this.query,
    this.status,
    this.page = 1,
    this.limit = 20,
  });

  Map<String, dynamic> toJson() => {
    if (query != null && query!.isNotEmpty) 'query': query,
    if (status != null) 'status': status!.toJson(),
    'page': page,
    'limit': limit,
  };
}
