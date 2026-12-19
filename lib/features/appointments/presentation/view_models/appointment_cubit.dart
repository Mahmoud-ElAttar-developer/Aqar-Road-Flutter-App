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

  Future<void> createInquiry({
    required String propertyId,
    required String contactName,
    required String contactEmail,
    required String contactPhone,
    required String message,
  }) async {
    emit(
      state.copyWith(inquiryStatus: InquiryStatus.loading, errorMessage: null),
    );

    try {
      final inquiry = await repository.createInquiry(
        propertyId: propertyId,
        contactName: contactName,
        contactEmail: contactEmail,
        contactPhone: contactPhone,
        message: message,
      );

      emit(
        state.copyWith(inquiryStatus: InquiryStatus.success, inquiry: inquiry),
      );
    } on AppointmentException catch (e) {
      emit(
        state.copyWith(
          inquiryStatus: InquiryStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          inquiryStatus: InquiryStatus.failure,
          errorMessage: 'حدث خطأ غير متوقع أثناء إنشاء الاستفسار',
        ),
      );
    }
  }

  Future<void> createAppointment({
    required String propertyInquiryId,
    required DateTime scheduledAtUtc,
    required DateTime endsAtUtc,
    required String method,
    required String notes,
  }) async {
    emit(
      state.copyWith(
        appointmentCreateStatus: AppointmentCreateStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final appointment = await repository.createAppointment(
        propertyInquiryId: propertyInquiryId,
        scheduledAtUtc: scheduledAtUtc,
        endsAtUtc: endsAtUtc,
        method: method,
        notes: notes,
      );

      emit(
        state.copyWith(
          appointmentCreateStatus: AppointmentCreateStatus.success,
          createdAppointment: appointment,
        ),
      );
    } on AppointmentException catch (e) {
      emit(
        state.copyWith(
          appointmentCreateStatus: AppointmentCreateStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          appointmentCreateStatus: AppointmentCreateStatus.failure,
          errorMessage: 'حدث خطأ غير متوقع أثناء إنشاء الموعد',
        ),
      );
    }
  }
}
