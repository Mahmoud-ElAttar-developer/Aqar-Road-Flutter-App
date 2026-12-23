import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_status.dart';
import 'package:real_estate_app/features/appointments/data/repositories/appointment_repository.dart';
import 'package:real_estate_app/features/profile/data/repositories/profile_repository.dart';

import 'appointment_details_state.dart';
import 'appointment_permissions.dart';

class AppointmentDetailsCubit extends Cubit<AppointmentDetailsState> {
  AppointmentDetailsCubit({
    required this.repository,
    required this.profileRepository,
    required AppointmentModel appointment,
  }) : super(AppointmentDetailsState(appointment: appointment));

  final AppointmentRepository repository;
  final ProfileRepository profileRepository;

  Future<void> init() async {
    await Future.wait([
      refreshAppointment(),
      loadCurrentUserId(),
      loadProperty(),
    ]);
  }

  Future<void> refreshAppointment() async {
    try {
      final latest = await repository.getAppointment(state.appointment.id);
      if (isClosed) return;

      emit(state.copyWith(appointment: latest));
    } catch (_) {}
  }

  Future<void> loadCurrentUserId() async {
    try {
      final profile = await profileRepository.getProfile();
      if (isClosed || profile.id.isEmpty) return;

      emit(state.copyWith(currentUserId: profile.id));
    } catch (_) {}
  }

  Future<void> loadProperty() async {
    emit(
      state.copyWith(
        propertyStatus: PropertyLoadStatus.loading,
        clearPropertyErrorMessage: true,
      ),
    );

    final propertyId = state.appointment.propertyId.trim();
    if (propertyId.isEmpty || propertyId.toLowerCase() == 'null') {
      emit(state.copyWith(propertyStatus: PropertyLoadStatus.failure));
      return;
    }

    try {
      final property = await repository.getAppoProp(propertyId);
      if (isClosed) return;

      emit(
        state.copyWith(
          property: property,
          propertyStatus: PropertyLoadStatus.loaded,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          propertyStatus: PropertyLoadStatus.failure,
          propertyErrorMessage: error is AppointmentException
              ? error.message
              : null,
        ),
      );
    }
  }

  Future<void> reschedule({
    required DateTime startsAt,
    required DateTime endsAt,
  }) {
    return submitAction(
      AppointmentAction.reschedule,
      (appointment) => repository.rescheduleAppointment(
        appointment,
        startsAt: startsAt,
        endsAt: endsAt,
      ),
    );
  }

  Future<void> perform(AppointmentAction action) {
    switch (action) {
      case AppointmentAction.cancel:
        return submitAction(action, repository.cancelAppointment);
      case AppointmentAction.confirm:
        return changeStatus(action, AppointmentStatus.confirmed);
      case AppointmentAction.reject:
        return changeStatus(action, AppointmentStatus.rejected);
      case AppointmentAction.complete:
        return changeStatus(action, AppointmentStatus.completed);
      case AppointmentAction.noShow:
        return changeStatus(action, AppointmentStatus.noShow);
      case AppointmentAction.reschedule:
        return Future<void>.value();
    }
  }

  Future<void> changeStatus(
    AppointmentAction action,
    AppointmentStatus status,
  ) {
    return submitAction(
      action,
      (appointment) => repository.changeStatus(appointment, status),
    );
  }

  Future<void> submitAction(
    AppointmentAction action,
    Future<AppointmentModel> Function(AppointmentModel appointment) request,
  ) async {
    if (state.isSubmitting) return;

    emit(
      state.copyWith(
        actionStatus: AppointmentActionStatus.submitting,
        currentAction: action,
        clearActionFailure: true,
      ),
    );

    try {
      final updated = await request(state.appointment);
      if (isClosed) return;

      emit(
        state.copyWith(
          appointment: updated,
          actionStatus: AppointmentActionStatus.success,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final Failure failure = error is Failure
          ? error
          : ErrorHandler.handle(error);

      emit(
        state.copyWith(
          actionStatus: AppointmentActionStatus.failure,
          actionFailure: failure,
        ),
      );
    }
  }
}
