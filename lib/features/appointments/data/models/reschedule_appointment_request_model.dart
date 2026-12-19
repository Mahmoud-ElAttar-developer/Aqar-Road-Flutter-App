class RescheduleAppointmentRequestModel {
  final DateTime scheduledAtUtc;
  final DateTime endsAtUtc;

  const RescheduleAppointmentRequestModel({
    required this.scheduledAtUtc,
    required this.endsAtUtc,
  });

  Map<String, dynamic> toJson() => {
    'scheduledAtUtc': scheduledAtUtc.toUtc().toIso8601String(),
    'endsAtUtc': endsAtUtc.toUtc().toIso8601String(),
  };
}
