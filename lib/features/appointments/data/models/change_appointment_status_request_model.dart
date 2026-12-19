import 'appointment_status.dart';

class ChangeAppointmentStatusRequestModel {
  final AppointmentStatus status;

  const ChangeAppointmentStatusRequestModel({required this.status});

  Map<String, dynamic> toJson() => {'status': status.toJson()};
}
