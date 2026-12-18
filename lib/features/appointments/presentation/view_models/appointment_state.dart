import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';

enum AppointmentFetchStatus { initial, loading, success, failure }

class AppointmentState {
  final AppointmentFetchStatus status;
  final List<AppointmentModel> appointments;
  final AppointmentPropertyModel? property;
  final String? errorMessage;

  const AppointmentState({
    this.status = AppointmentFetchStatus.initial,
    this.appointments = const [],
    this.property,
    this.errorMessage,
  });

  AppointmentState copyWith({
    AppointmentFetchStatus? status,
    List<AppointmentModel>? appointments,
    AppointmentPropertyModel? property,
    String? errorMessage,
  }) {
    return AppointmentState(
      status: status ?? this.status,
      appointments: appointments ?? this.appointments,
      property: property ?? this.property,
      errorMessage: errorMessage,
    );
  }
}
