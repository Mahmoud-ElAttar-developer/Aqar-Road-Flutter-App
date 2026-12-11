enum ListingStatus {
  pending('pending'),
  published('published'),
  rejected('rejected'),
  unknown('unknown');

  const ListingStatus(this.value);

  final String value;

  static ListingStatus fromJson(String? value) {
    return ListingStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ListingStatus.unknown,
    );
  }

  String toJson() => value;
}
