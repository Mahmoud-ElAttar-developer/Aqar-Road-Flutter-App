class AppointmentCreateModel {
  final String id;
  final String propertyInquiryId;
  final String propertyId;
  final String propertyTitle;
  final String inquirerId;
  final String? assignedToUserId;
  final String propertyOwnerId;
  final DateTime scheduledAtUtc;
  final DateTime endsAtUtc;
  final String method;
  final String status;
  final String? notes;
  final DateTime? confirmedAtUtc;
  final DateTime? completedAtUtc;
  final DateTime? cancelledAtUtc;

  const AppointmentCreateModel({
    required this.id,
    required this.propertyInquiryId,
    required this.propertyId,
    required this.propertyTitle,
    required this.inquirerId,
    this.assignedToUserId,
    required this.propertyOwnerId,
    required this.scheduledAtUtc,
    required this.endsAtUtc,
    required this.method,
    required this.status,
    this.notes,
    this.confirmedAtUtc,
    this.completedAtUtc,
    this.cancelledAtUtc,
  });

  factory AppointmentCreateModel.fromJson(Map<String, dynamic> json) {
    return AppointmentCreateModel(
      id: json['id'],
      propertyInquiryId: json['propertyInquiryId'],
      propertyId: json['propertyId'],
      propertyTitle: json['propertyTitle'],
      inquirerId: json['inquirerId'],
      assignedToUserId: json['assignedToUserId'],
      propertyOwnerId: json['propertyOwnerId'],
      scheduledAtUtc: DateTime.parse(json['scheduledAtUtc']),
      endsAtUtc: DateTime.parse(json['endsAtUtc']),
      method: json['method'],
      status: json['status'],
      notes: json['notes'],
      confirmedAtUtc: json['confirmedAtUtc'] != null
          ? DateTime.parse(json['confirmedAtUtc'])
          : null,
      completedAtUtc: json['completedAtUtc'] != null
          ? DateTime.parse(json['completedAtUtc'])
          : null,
      cancelledAtUtc: json['cancelledAtUtc'] != null
          ? DateTime.parse(json['cancelledAtUtc'])
          : null,
    );
  }
}
