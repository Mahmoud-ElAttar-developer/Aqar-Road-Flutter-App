import 'package:dio/dio.dart';

class Failure {
  final String message;
  final DioException? dioException;

  const Failure({required this.message, this.dioException});
}
