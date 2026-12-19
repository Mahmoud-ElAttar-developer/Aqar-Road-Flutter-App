import 'package:dio/dio.dart';
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_create_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_inquiry_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_list_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';
import 'package:real_estate_app/features/appointments/data/models/change_appointment_status_request_model.dart';
import 'package:real_estate_app/features/appointments/data/models/reschedule_appointment_request_model.dart';

class AppointmentRemoteDataSource {
  final DioClient dio;

  AppointmentRemoteDataSource({required this.dio});

  Future<List<AppointmentModel>> getAppointments() async {
    final response = await dio.get(ApiConstants.getAppointments);

    final responseData = response.data;

    final List<dynamic> data;

    if (responseData is List) {
      data = responseData;
    } else if (responseData is Map<String, dynamic> &&
        responseData['items'] is List) {
      data = responseData['items'] as List<dynamic>;
    } else {
      throw const FormatException('Invalid appointments response format');
    }

    return data.map((json) {
      return AppointmentModel.fromJson(Map<String, dynamic>.from(json as Map));
    }).toList();
  }

  Future<AppointmentPropertyModel> getAppoProp(String id) async {
    final response = await dio.get(ApiConstants.getAppoProp(id));

    final responseData = response.data;

    if (responseData is Map<String, dynamic>) {
      return AppointmentPropertyModel.fromJson(responseData);
    } else {
      throw const FormatException(
        'Invalid appointment property response format',
      );
    }
  }
  Future<AppointmentModel> getAppointment(String appointmentId) async {
    final response = await dio.get(ApiConstants.getAppointment(appointmentId));

    return AppointmentModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AppointmentModel> rescheduleAppointment({
    required String inquiryId,
    required String appointmentId,
    required RescheduleAppointmentRequestModel request,
  }) async {
    final response = await dio.patch(
      '${ApiConstants.inquiryAppointment(inquiryId, appointmentId)}/reschedule',
      data: request.toJson(),
    );

    return _parseOrReload(response, appointmentId);
  }

  Future<AppointmentModel> cancelAppointment({
    required String inquiryId,
    required String appointmentId,
  }) async {
    final response = await dio.patch(
      '${ApiConstants.inquiryAppointment(inquiryId, appointmentId)}/cancel',
    );

    return _parseOrReload(response, appointmentId);
  }

  Future<AppointmentModel> changeStatus({
    required String inquiryId,
    required String appointmentId,
    required ChangeAppointmentStatusRequestModel request,
  }) async {
    final response = await dio.patch(
      '${ApiConstants.inquiryAppointment(inquiryId, appointmentId)}/status',
      data: request.toJson(),
    );

    return _parseOrReload(response, appointmentId);
  }

  // The spec does not describe the body of every PATCH response. When the
  // server returns the appointment we use it, otherwise we load it again.
  Future<AppointmentModel> _parseOrReload(
      Response response,
      String appointmentId,
      ) async {
    final data = response.data;

    if (data is Map<String, dynamic> && data['id'] != null) {
      return AppointmentModel.fromJson(data);
    }

    return getAppointment(appointmentId);
  }

  Future<List<AppointmentPropertyListModel>> getProperties() async {
    final response = await dio.get(ApiConstants.propertiesEndpoint);

    final responseData = response.data;

    if (responseData is! Map<String, dynamic> ||
        responseData['items'] is! List) {
      throw const FormatException('Invalid properties response format');
    }

    final List<dynamic> data = responseData['items'];

    return data.map((json) {
      return AppointmentPropertyListModel.fromJson(
        Map<String, dynamic>.from(json as Map),
      );
    }).toList();
  }

  Future<AppointmentInquiryModel> createInquiry({
    required String propertyId,
    required String contactName,
    required String contactEmail,
    required String contactPhone,
    required String message,
  }) async {
    final response = await dio.post(
      ApiConstants.createInquiry,
      data: {
        'propertyId': propertyId,
        'contactName': contactName,
        'contactEmail': contactEmail,
        'contactPhone': contactPhone,
        'message': message,
        'source': 'MobileApp',
      },
    );

    return AppointmentInquiryModel.fromJson(
      Map<String, dynamic>.from(response.data),
    );
  }

  Future<AppointmentCreateModel> createAppointment({
    required String propertyInquiryId,
    required DateTime scheduledAtUtc,
    required DateTime endsAtUtc,
    required String method,
    required String notes,
  }) async {
    final response = await dio.post(
      ApiConstants.createAppointment(propertyInquiryId),
      data: {
        'scheduledAtUtc': scheduledAtUtc.toIso8601String(),
        'endsAtUtc': endsAtUtc.toIso8601String(),
        'method': method,
        'notes': notes,
      },
    );

    return AppointmentCreateModel.fromJson(
      Map<String, dynamic>.from(response.data),
    );
  }
}
