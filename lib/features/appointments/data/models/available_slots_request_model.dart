class AvailableSlotsRequestModel {
  final String propertyId;
  final DateTime date;

  const AvailableSlotsRequestModel({
    required this.propertyId,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'property_id': propertyId,
    'date': date.toIso8601String().split('T').first,
  };
}
