enum PropertyPurpose {
  sale('sale'),
  rent('rent'),
  dailyRent('daily_rent'),
  shared('shared'),
  unknown('unknown');

  const PropertyPurpose(this.value);

  final String value;

  static PropertyPurpose fromJson(String? value) {
    return PropertyPurpose.values.firstWhere(
      (e) => e.value == value,
      orElse: () => PropertyPurpose.unknown,
    );
  }

  String toJson() => value;
}
