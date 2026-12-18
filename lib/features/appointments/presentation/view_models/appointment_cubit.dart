import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/appointments/data/repositories/appointment_repository.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  final AppointmentRepository repository;

  AppointmentCubit({required this.repository})
    : super(const AppointmentState());

  Future<void> getAppointments() async {
    emit(
      state.copyWith(
        status: AppointmentFetchStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final appointments = await repository.getAppointments();

      emit(
        state.copyWith(
          status: AppointmentFetchStatus.success,
          appointments: appointments,
          errorMessage: null,
        ),
      );
    } on AppointmentException catch (e) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: 'حدث خطأ غير متوقع، حاول مرة أخرى',
        ),
      );
    }
  }

  Future<void> getAppoProp(String id) async {
    emit(
      state.copyWith(
        status: AppointmentFetchStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final property = await repository.getAppoProp(id);

      emit(
        state.copyWith(
          status: AppointmentFetchStatus.success,
          property: property,
          errorMessage: null,
        ),
      );
    } on AppointmentException catch (e) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: 'حدث خطأ غير متوقع، حاول مرة أخرى',
        ),
      );
    }
  }

  Future<void> getProperties() async {
    emit(
      state.copyWith(
        status: AppointmentFetchStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final properties = await repository.getProperties();

      emit(
        state.copyWith(
          status: AppointmentFetchStatus.success,
          properties: properties,
          errorMessage: null,
        ),
      );
    } on AppointmentException catch (e) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: AppointmentFetchStatus.failure,
          errorMessage: 'حدث خطأ غير متوقع، حاول مرة أخرى',
        ),
      );
    }
  }
}
