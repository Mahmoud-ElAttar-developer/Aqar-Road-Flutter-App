import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_method.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_status.dart';
import 'package:real_estate_app/features/appointments/data/repositories/appointment_repository.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_details_cubit.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_details_state.dart';
import 'package:real_estate_app/features/profile/data/repositories/profile_repository.dart';

class _FakeAppointmentRepository implements AppointmentRepository {
  _FakeAppointmentRepository(this.loadProperty);

  final Future<AppointmentPropertyModel> Function(String propertyId)
  loadProperty;
  String? requestedPropertyId;

  @override
  Future<AppointmentPropertyModel> getAppoProp(String id) {
    requestedPropertyId = id;
    return loadProperty(id);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedProfileRepository implements ProfileRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AppointmentModel _appointment({String propertyId = 'property-1'}) {
  return AppointmentModel(
    id: 'appointment-1',
    propertyInquiryId: 'inquiry-1',
    propertyId: propertyId,
    propertyTitle: 'Appointment property title',
    inquirerId: 'user-1',
    propertyOwnerId: 'owner-1',
    scheduledAtUtc: DateTime.utc(2026, 1, 10, 10),
    endsAtUtc: DateTime.utc(2026, 1, 10, 11),
    method: AppointmentMethod.inPerson,
    status: AppointmentStatus.pending,
  );
}

AppointmentPropertyModel _property() {
  return AppointmentPropertyModel.fromJson({
    'id': 'property-1',
    'title': 'Property from API',
  });
}

AppointmentDetailsCubit _createCubit(
  AppointmentModel appointment,
  AppointmentRepository repository,
) {
  return AppointmentDetailsCubit(
    repository: repository,
    profileRepository: _UnusedProfileRepository(),
    appointment: appointment,
  );
}

void main() {
  test('loads property using the appointment property ID', () async {
    final completer = Completer<AppointmentPropertyModel>();
    final repository = _FakeAppointmentRepository((_) => completer.future);
    final cubit = _createCubit(_appointment(), repository);
    addTearDown(cubit.close);

    final load = cubit.loadProperty();
    expect(cubit.state.propertyStatus, PropertyLoadStatus.loading);
    expect(repository.requestedPropertyId, 'property-1');

    completer.complete(_property());
    await load;

    expect(cubit.state.propertyStatus, PropertyLoadStatus.loaded);
    expect(cubit.state.property?.title, 'Property from API');
  });

  test('exposes API failures for the details view', () async {
    final repository = _FakeAppointmentRepository(
      (_) => Future.error(const AppointmentException('Property unavailable')),
    );
    final cubit = _createCubit(_appointment(), repository);
    addTearDown(cubit.close);

    await cubit.loadProperty();

    expect(cubit.state.propertyStatus, PropertyLoadStatus.failure);
    expect(cubit.state.propertyErrorMessage, 'Property unavailable');
  });

  test(
    'does not request property details when the appointment has no ID',
    () async {
      final repository = _FakeAppointmentRepository(
        (_) => throw StateError('A request should not be made'),
      );
      final cubit = _createCubit(_appointment(propertyId: 'null'), repository);
      addTearDown(cubit.close);

      await cubit.loadProperty();

      expect(cubit.state.propertyStatus, PropertyLoadStatus.failure);
      expect(repository.requestedPropertyId, isNull);
    },
  );
}
