class SendMessageRequestModel {
  final String text;

  const SendMessageRequestModel({required this.text});

  Map<String, dynamic> toJson() => {'text': text};
}
