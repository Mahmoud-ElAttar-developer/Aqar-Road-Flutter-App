class StartConversationRequestModel {
  final String propertyId;
  final String? message;

  const StartConversationRequestModel({required this.propertyId, this.message});

  Map<String, dynamic> toJson() => {
    'property_id': propertyId,
    if (message != null && message!.isNotEmpty) 'message': message,
  };
}
