import 'package:dio/dio.dart';
import 'package:real_estate_app/features/appointments/data/datasources/appointment_remote_data_source.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_create_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_inquiry_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_list_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';

class AppointmentException implements Exception {
  final String message;

  const AppointmentException(this.message);

  @override
  String toString() => message;
}

class AppointmentRepository {
  final AppointmentRemoteDataSource remoteDataSource;

  AppointmentRepository({required this.remoteDataSource});

  Future<List<AppointmentModel>> getAppointments() async {
    try {
      return await remoteDataSource.getAppointments();
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'حدث خطأ أثناء تحميل المواعيد';

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['detail'] ??
            responseData['message'] ??
            responseData['title'] ??
            message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw AppointmentException(message);
    } on FormatException {
      throw const AppointmentException(
        'تنسيق البيانات المستلمة من السيرفر غير صحيح',
      );
    }
  }

  Future<AppointmentPropertyModel> getAppoProp(String id) async {
    try {
      return await remoteDataSource.getAppoProp(id);
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'حدث خطأ أثناء تحميل بيانات العقار';

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['detail'] ??
            responseData['message'] ??
            responseData['title'] ??
            message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw AppointmentException(message);
    } on FormatException {
      throw const AppointmentException(
        'تنسيق بيانات العقار المستلمة من السيرفر غير صحيح',
      );
    }
  }

  Future<List<AppointmentPropertyListModel>> getProperties() async {
    try {
      return await remoteDataSource.getProperties();
    } on DioException catch (e) {
      final responseData = e.response?.data;
      String message = 'حدث خطأ أثناء تحميل العقارات';

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['detail'] ??
            responseData['message'] ??
            responseData['title'] ??
            message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw AppointmentException(message);
    } on FormatException {
      throw const AppointmentException(
        'تنسيق بيانات العقارات المستلمة من السيرفر غير صحيح',
      );
    }
  }

  Future<AppointmentInquiryModel> createInquiry({
    required String propertyId,
    required String contactName,
    required String contactEmail,
    required String contactPhone,
    required String message,
  }) async {
    try {
      return await remoteDataSource.createInquiry(
        propertyId: propertyId,
        contactName: contactName,
        contactEmail: contactEmail,
        contactPhone: contactPhone,
        message: message,
      );
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'حدث خطأ أثناء إنشاء الاستفسار';

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['detail'] ??
            responseData['message'] ??
            responseData['title'] ??
            message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw AppointmentException(message);
    } on FormatException {
      throw const AppointmentException(
        'تنسيق البيانات المستلمة من السيرفر غير صحيح',
      );
    }
  }

  Future<AppointmentCreateModel> createAppointment({
    required String propertyInquiryId,
    required DateTime scheduledAtUtc,
    required DateTime endsAtUtc,
    required String method,
    required String notes,
  }) async {
    try {
      return await remoteDataSource.createAppointment(
        propertyInquiryId: propertyInquiryId,
        scheduledAtUtc: scheduledAtUtc,
        endsAtUtc: endsAtUtc,
        method: method,
        notes: notes,
      );
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'حدث خطأ أثناء إنشاء الموعد';

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['detail'] ??
            responseData['message'] ??
            responseData['title'] ??
            message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw AppointmentException(message);
    } on FormatException {
      throw const AppointmentException(
        'تنسيق البيانات المستلمة من السيرفر غير صحيح',
      );
    }
  }
}
