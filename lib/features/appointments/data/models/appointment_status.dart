enum AppointmentStatus {
  confirmed('confirmed'),
  pending('pending'),
  finished('finished'),
  unknown('unknown');

  const AppointmentStatus(this.value);

  final String value;

  static AppointmentStatus fromJson(String? value) {
    return AppointmentStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AppointmentStatus.unknown,
    );
  }

  String toJson() => value;
}
