class AppointmentInquiryModel {
  final String id;
  final String propertyId;
  final String contactName;
  final String contactEmail;
  final String contactPhone;
  final String message;
  final String status;
  final String source;
  final DateTime createdAtUtc;

  const AppointmentInquiryModel({
    required this.id,
    required this.propertyId,
    required this.contactName,
    required this.contactEmail,
    required this.contactPhone,
    required this.message,
    required this.status,
    required this.source,
    required this.createdAtUtc,
  });

  factory AppointmentInquiryModel.fromJson(Map<String, dynamic> json) {
    return AppointmentInquiryModel(
      id: json['id'],
      propertyId: json['propertyId'],
      contactName: json['contactName'],
      contactEmail: json['contactEmail'],
      contactPhone: json['contactPhone'],
      message: json['message'],
      status: json['status'],
      source: json['source'],
      createdAtUtc: DateTime.parse(json['createdAtUtc']),
    );
  }
}
