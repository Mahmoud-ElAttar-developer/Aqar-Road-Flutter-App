enum NotificationType {
  newPropertyMatch('new_property_match'),
  priceDrop('price_drop'),
  newMessage('new_message'),
  appUpdate('app_update'),
  unknown('unknown');

  const NotificationType(this.value);

  final String value;

  static NotificationType fromJson(String? value) {
    return NotificationType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => NotificationType.unknown,
    );
  }

  String toJson() => value;
}
