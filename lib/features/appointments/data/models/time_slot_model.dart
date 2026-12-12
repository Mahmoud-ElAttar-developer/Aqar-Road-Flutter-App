class TimeSlotModel {
  final DateTime startsAt;
  final bool isAvailable;

  const TimeSlotModel({required this.startsAt, required this.isAvailable});

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    return TimeSlotModel(
      startsAt: DateTime.parse(json['starts_at']),
      isAvailable: json['is_available'],
    );
  }

  Map<String, dynamic> toJson() => {
    'starts_at': startsAt.toIso8601String(),
    'is_available': isAvailable,
  };
}
