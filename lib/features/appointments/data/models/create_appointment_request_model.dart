import 'appointment_type.dart';

class CreateAppointmentRequestModel {
  final String propertyId;
  final AppointmentType type;
  final DateTime scheduledAt;
  final String? notes;

  const CreateAppointmentRequestModel({
    required this.propertyId,
    required this.type,
    required this.scheduledAt,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
    'property_id': propertyId,
    'type': type.toJson(),
    'scheduled_at': scheduledAt.toIso8601String(),
    if (notes != null && notes!.isNotEmpty) 'notes': notes,
  };
}
