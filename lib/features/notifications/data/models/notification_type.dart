enum NotificationType {
  newInquiry,
  priceDrop,
  newMessage,
  appUpdate,
  unknown;

  factory NotificationType.fromJson(String? value) {
    switch (value?.toLowerCase()) {
      case 'newinquiry':
        return NotificationType.newInquiry;
      case 'pricedrop':
      case 'pricechanged':
        return NotificationType.priceDrop;
      case 'newmessage':
        return NotificationType.newMessage;
      case 'appupdate':
        return NotificationType.appUpdate;
      default:
        return NotificationType.unknown;
    }
  }
}
