class AppointmentStatsModel {
  final int thisMonth;
  final int confirmed;
  final int pending;

  const AppointmentStatsModel({
    required this.thisMonth,
    required this.confirmed,
    required this.pending,
  });

  factory AppointmentStatsModel.fromJson(Map<String, dynamic> json) {
    return AppointmentStatsModel(
      thisMonth: json['this_month'],
      confirmed: json['confirmed'],
      pending: json['pending'],
    );
  }

  Map<String, dynamic> toJson() => {
    'this_month': thisMonth,
    'confirmed': confirmed,
    'pending': pending,
  };
}
