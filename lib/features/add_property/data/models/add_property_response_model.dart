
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
      price: (json['price'] as num?)?.toDouble() ?? 0,
      currency: json['currency']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
    );
  }
}
