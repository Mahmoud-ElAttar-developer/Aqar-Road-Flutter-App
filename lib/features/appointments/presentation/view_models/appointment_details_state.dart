import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_permissions.dart';

enum PropertyLoadStatus { loading, loaded, failure }

enum AppointmentActionStatus { idle, submitting, success, failure }

class AppointmentDetailsState {
  const AppointmentDetailsState({
    required this.appointment,
    this.currentUserId,
    this.property,
    this.propertyStatus = PropertyLoadStatus.loading,
    this.propertyErrorMessage,
    this.actionStatus = AppointmentActionStatus.idle,
    this.currentAction,
    this.actionFailure,
  });

  final AppointmentModel appointment;
  final String? currentUserId;
  final AppointmentPropertyModel? property;
  final PropertyLoadStatus propertyStatus;
  final String? propertyErrorMessage;
  final AppointmentActionStatus actionStatus;
  final AppointmentAction? currentAction;
  final Failure? actionFailure;

  bool get isSubmitting => actionStatus == AppointmentActionStatus.submitting;

  List<AppointmentAction> get availableActions {
    return AppointmentPermissions.actionsFor(appointment, currentUserId);
  }

  AppointmentDetailsState copyWith({
    AppointmentModel? appointment,
    String? currentUserId,
    AppointmentPropertyModel? property,
    PropertyLoadStatus? propertyStatus,
    String? propertyErrorMessage,
    bool clearPropertyErrorMessage = false,
    AppointmentActionStatus? actionStatus,
    AppointmentAction? currentAction,
    Failure? actionFailure,
    bool clearActionFailure = false,
  }) {
    return AppointmentDetailsState(
      appointment: appointment ?? this.appointment,
      currentUserId: currentUserId ?? this.currentUserId,
      property: property ?? this.property,
      propertyStatus: propertyStatus ?? this.propertyStatus,
      propertyErrorMessage: clearPropertyErrorMessage
          ? null
          : propertyErrorMessage ?? this.propertyErrorMessage,
      actionStatus: actionStatus ?? this.actionStatus,
      currentAction: currentAction ?? this.currentAction,
      actionFailure: clearActionFailure
          ? null
          : (actionFailure ?? this.actionFailure),
    );
  }
}
