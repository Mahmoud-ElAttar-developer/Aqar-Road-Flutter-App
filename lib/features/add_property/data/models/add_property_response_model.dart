class AddPropertyResponseModel {
  final String id;
  final String title;
  final String purpose;
  final String status;
  final String publicationState;
  final String ownerId;
  final String propertyTypeId;
  final double price;
  final String currency;
  final String city;
  final String state;
  final String country;

  const AddPropertyResponseModel({
    required this.id,
    required this.title,
    required this.purpose,
    required this.status,
    required this.publicationState,
    required this.ownerId,
    required this.propertyTypeId,
    required this.price,
    required this.currency,
    required this.city,
    required this.state,
    required this.country,
  });

  factory AddPropertyResponseModel.fromJson(Map<String, dynamic> json) {
    return AddPropertyResponseModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      purpose: json['purpose']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      publicationState: json['publicationState']?.toString() ?? '',
      ownerId: json['ownerId']?.toString() ?? '',
      propertyTypeId: json['propertyTypeId']?.toString() ?? '',
      price: double.parse(json['price'].toString()),
      currency: json['currency'],
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
    );
  }

  AddPropertyResponseModel copyWith({
    String? status,
    String? publicationState,
  }) {
    return AddPropertyResponseModel(
      id: id,
      title: title,
      purpose: purpose,
      status: status ?? this.status,
      publicationState: publicationState ?? this.publicationState,
      ownerId: ownerId,
      propertyTypeId: propertyTypeId,
      price: price,
      currency: currency,
      city: city,
      state: state,
      country: country,
    );
  }
}
