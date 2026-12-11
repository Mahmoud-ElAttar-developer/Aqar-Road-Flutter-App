import 'appointment_model.dart';
import 'appointment_stats_model.dart';

class AppointmentsResponseModel {
  final AppointmentStatsModel stats;
  final List<DateTime> markedDates;
  final List<AppointmentModel> appointments;
  final int page;
  final int limit;
  final int total;

  const AppointmentsResponseModel({
    required this.stats,
    required this.markedDates,
    required this.appointments,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory AppointmentsResponseModel.fromJson(Map<String, dynamic> json) {
    return AppointmentsResponseModel(
      stats: AppointmentStatsModel.fromJson(json['stats']),
      markedDates: (json['marked_dates'] as List)
          .map((e) => DateTime.parse(e))
          .toList(),
      appointments: (json['appointments'] as List)
          .map((e) => AppointmentModel.fromJson(e))
          .toList(),
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'stats': stats.toJson(),
    'marked_dates': markedDates
        .map((e) => e.toIso8601String().split('T').first)
        .toList(),
    'appointments': appointments.map((e) => e.toJson()).toList(),
    'page': page,
    'limit': limit,
    'total': total,
  };
}
