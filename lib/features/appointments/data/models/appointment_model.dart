// import 'appointment_status.dart';
// import 'appointment_type.dart';

// class AppointmentModel {
//   final String id;
//   final String title;
//   final String propertyId;
//   final AppointmentType type;
//   final AppointmentStatus status;
//   final DateTime scheduledAt;

//   const AppointmentModel({
//     required this.id,
//     required this.title,
//     required this.propertyId,
//     required this.type,
//     required this.status,
//     required this.scheduledAt,
//   });

//   factory AppointmentModel.fromJson(Map<String, dynamic> json) {
//     return AppointmentModel(
//       id: json['id'].toString(),
//       title: json['title'],
//       propertyId: json['property_id'].toString(),
//       type: AppointmentType.fromJson(json['type']),
//       status: AppointmentStatus.fromJson(json['status']),
//       scheduledAt: DateTime.parse(json['scheduled_at']),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'title': title,
//     'property_id': propertyId,
//     'type': type.toJson(),
//     'status': status.toJson(),
//     'scheduled_at': scheduledAt.toIso8601String(),
//   };
// }

import 'package:real_estate_app/features/appointments/data/models/appointment_method.dart';

import 'appointment_status.dart';

class AppointmentModel {
  final String id;
  final String propertyInquiryId;
  final String propertyId;
  final String propertyTitle;
  final String inquirerId;
  final String? assignedToUserId;
  final String propertyOwnerId;
  final DateTime scheduledAtUtc;
  final DateTime endsAtUtc;
  final AppointmentMethod method;
  final AppointmentStatus status;
  final String? notes;
  final DateTime? confirmedAtUtc;
  final DateTime? completedAtUtc;
  final DateTime? cancelledAtUtc;

  const AppointmentModel({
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
  DateTime get scheduledAt => scheduledAtUtc.toLocal();
  DateTime get endsAt => endsAtUtc.toLocal();

  Duration get duration => endsAtUtc.difference(scheduledAtUtc);

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'].toString(),
      propertyInquiryId: json['propertyInquiryId'].toString(),
      propertyId: json['propertyId'].toString(),
      propertyTitle: json['propertyTitle'] ?? '',
      inquirerId: json['inquirerId'].toString(),
      assignedToUserId: json['assignedToUserId'],
      propertyOwnerId: json['propertyOwnerId'].toString(),
      scheduledAtUtc: DateTime.parse(json['scheduledAtUtc']),
      endsAtUtc: DateTime.parse(json['endsAtUtc']),
      method: AppointmentMethod.fromJson(json['method']),
      status: AppointmentStatus.fromJson(json['status']),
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

  Map<String, dynamic> toJson() => {
    'id': id,
    'propertyInquiryId': propertyInquiryId,
    'propertyId': propertyId,
    'propertyTitle': propertyTitle,
    'inquirerId': inquirerId,
    'assignedToUserId': assignedToUserId,
    'propertyOwnerId': propertyOwnerId,
    'scheduledAtUtc': scheduledAtUtc.toIso8601String(),
    'endsAtUtc': endsAtUtc.toIso8601String(),
    'method': method.toJson(),
    'status': status.toJson(),
    'notes': notes,
    'confirmedAtUtc': confirmedAtUtc?.toIso8601String(),
    'completedAtUtc': completedAtUtc?.toIso8601String(),
    'cancelledAtUtc': cancelledAtUtc?.toIso8601String(),
  };
}
