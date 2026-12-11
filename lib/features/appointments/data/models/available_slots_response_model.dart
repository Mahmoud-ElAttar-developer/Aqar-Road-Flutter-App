import 'time_slot_model.dart';

class AvailableSlotsResponseModel {
  final DateTime date;
  final List<TimeSlotModel> slots;

  const AvailableSlotsResponseModel({required this.date, required this.slots});

  factory AvailableSlotsResponseModel.fromJson(Map<String, dynamic> json) {
    return AvailableSlotsResponseModel(
      date: DateTime.parse(json['date']),
      slots: (json['slots'] as List)
          .map((e) => TimeSlotModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String().split('T').first,
    'slots': slots.map((e) => e.toJson()).toList(),
  };
}
