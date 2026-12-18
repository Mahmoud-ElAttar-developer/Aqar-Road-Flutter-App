import '../../../property/data/models/listing_status.dart';

class AddPropertyResponseModel {
  final String id;
  final ListingStatus status;
  final double price;

  const AddPropertyResponseModel({
    required this.id,
    required this.status,
    this.price = 0,
  });

  factory AddPropertyResponseModel.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'];
    final parsedPrice = rawPrice is num
        ? rawPrice.toDouble()
        : double.tryParse(rawPrice?.toString().trim() ?? '') ?? 0;

    return AddPropertyResponseModel(
      id: json['id'].toString(),
      status: ListingStatus.fromJson(json['status']),
      price: parsedPrice,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'status': status.toJson(),
    'price': price,
  };
}
