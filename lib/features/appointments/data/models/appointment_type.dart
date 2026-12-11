enum AppointmentType {
  viewing('viewing'),
  meeting('meeting'),
  handover('handover'),
  other('other'),
  unknown('unknown');

  const AppointmentType(this.value);

  final String value;

  static AppointmentType fromJson(String? value) {
    return AppointmentType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AppointmentType.unknown,
    );
  }

  String toJson() => value;
}
