import 'appointment_property_model.dart';
import 'appointment_status.dart';
import 'appointment_type.dart';

class AppointmentDetailsModel {
  final String id;
  final String title;
  final AppointmentType type;
  final AppointmentStatus status;
  final DateTime scheduledAt;

  final String? notes;
  final AppointmentPropertyModel property;

  const AppointmentDetailsModel({
    required this.id,
    required this.title,
    required this.type,
    required this.status,
    required this.scheduledAt,
    required this.notes,
    required this.property,
  });

  factory AppointmentDetailsModel.fromJson(Map<String, dynamic> json) {
    return AppointmentDetailsModel(
      id: json['id'].toString(),
      title: json['title'],
      type: AppointmentType.fromJson(json['type']),
      status: AppointmentStatus.fromJson(json['status']),
      scheduledAt: DateTime.parse(json['scheduled_at']),
      notes: json['notes'],
      property: AppointmentPropertyModel.fromJson(json['property']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'type': type.toJson(),
    'status': status.toJson(),
    'scheduled_at': scheduledAt.toIso8601String(),
    'notes': notes,
    'property': property.toJson(),
  };
}
