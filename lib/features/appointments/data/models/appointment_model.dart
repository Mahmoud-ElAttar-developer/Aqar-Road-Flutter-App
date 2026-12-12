import 'appointment_status.dart';
import 'appointment_type.dart';

class AppointmentModel {
  final String id;
  final String title;
  final String propertyId;
  final AppointmentType type;
  final AppointmentStatus status;
  final DateTime scheduledAt;

  const AppointmentModel({
    required this.id,
    required this.title,
    required this.propertyId,
    required this.type,
    required this.status,
    required this.scheduledAt,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'].toString(),
      title: json['title'],
      propertyId: json['property_id'].toString(),
      type: AppointmentType.fromJson(json['type']),
      status: AppointmentStatus.fromJson(json['status']),
      scheduledAt: DateTime.parse(json['scheduled_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'property_id': propertyId,
    'type': type.toJson(),
    'status': status.toJson(),
    'scheduled_at': scheduledAt.toIso8601String(),
  };
}
