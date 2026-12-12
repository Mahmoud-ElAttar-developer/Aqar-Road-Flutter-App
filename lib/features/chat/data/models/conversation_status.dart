enum ConversationStatus {
  accepted('accepted'),
  notAccepted('not_accepted'),
  unknown('unknown');

  const ConversationStatus(this.value);

  final String value;

  static ConversationStatus fromJson(String? value) {
    return ConversationStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ConversationStatus.unknown,
    );
  }

  String toJson() => value;
}
