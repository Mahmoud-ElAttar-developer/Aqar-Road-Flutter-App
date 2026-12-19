import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_list_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_inquiry_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_create_model.dart';

enum AppointmentFetchStatus { initial, loading, success, failure }

enum InquiryStatus { initial, loading, success, failure }

enum AppointmentCreateStatus { initial, loading, success, failure }

class AppointmentState {
  final AppointmentFetchStatus status;
  final InquiryStatus inquiryStatus;
  final AppointmentCreateStatus appointmentCreateStatus;

  final List<AppointmentModel> appointments;
  final AppointmentPropertyModel? property;
  final List<AppointmentPropertyListModel> properties;
  final AppointmentInquiryModel? inquiry;
  final AppointmentCreateModel? createdAppointment;

  final String? errorMessage;

  const AppointmentState({
    this.status = AppointmentFetchStatus.initial,
    this.inquiryStatus = InquiryStatus.initial,
    this.appointmentCreateStatus = AppointmentCreateStatus.initial,
    this.appointments = const [],
    this.property,
    this.properties = const [],
    this.inquiry,
    this.createdAppointment,
    this.errorMessage,
  });

  AppointmentState copyWith({
    AppointmentFetchStatus? status,
    InquiryStatus? inquiryStatus,
    AppointmentCreateStatus? appointmentCreateStatus,
    List<AppointmentModel>? appointments,
    AppointmentPropertyModel? property,
    List<AppointmentPropertyListModel>? properties,
    AppointmentInquiryModel? inquiry,
    AppointmentCreateModel? createdAppointment,
    String? errorMessage,
  }) {
    return AppointmentState(
      status: status ?? this.status,
      inquiryStatus: inquiryStatus ?? this.inquiryStatus,
      appointmentCreateStatus:
          appointmentCreateStatus ?? this.appointmentCreateStatus,
      appointments: appointments ?? this.appointments,
      property: property ?? this.property,
      properties: properties ?? this.properties,
      inquiry: inquiry ?? this.inquiry,
      createdAppointment: createdAppointment ?? this.createdAppointment,
      errorMessage: errorMessage,
    );
  }
}
