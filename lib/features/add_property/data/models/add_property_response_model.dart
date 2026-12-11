import '../../../property/data/models/listing_status.dart';

class AddPropertyResponseModel {
  final String id;
  final ListingStatus status;

  const AddPropertyResponseModel({required this.id, required this.status});

  factory AddPropertyResponseModel.fromJson(Map<String, dynamic> json) {
    return AddPropertyResponseModel(
      id: json['id'].toString(),
      status: ListingStatus.fromJson(json['status']),
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'status': status.toJson()};
}
