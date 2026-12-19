enum AppointmentMethod {
  inPerson('InPerson'),
  phoneCall('PhoneCall'),
  videoCall('VideoCall'),
  unknown('Unknown');

  const AppointmentMethod(this.value);

  final String value;

  static AppointmentMethod fromJson(String? value) {
    return AppointmentMethod.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AppointmentMethod.unknown,
    );
  }

  String toJson() => value;
}
