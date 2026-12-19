enum AppointmentStatus {
  confirmed('Confirmed'),
  pending('Pending'),
  completed('Completed'),
  cancelled('Cancelled'),
  rejected('Rejected'),
  noShow('NoShow');

  const AppointmentStatus(this.value);

  final String value;

  bool get isActive =>
      this == AppointmentStatus.pending || this == AppointmentStatus.confirmed;

  static AppointmentStatus fromJson(String? value) {
    return AppointmentStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AppointmentStatus.noShow,
    );
  }

  String toJson() => value;
}
