import 'package:real_estate_app/core/errors/failures.dart';

enum VerificationStatus { initial, loading, success, failure }

enum ResendStatus { idle, loading, success, failure }

class VerificationState {
  const VerificationState({
    this.status = VerificationStatus.initial,
    this.resendStatus = ResendStatus.idle,
    this.code = '',
    this.failure,
    this.resendFailure,
  });
  static const int codeLength = 5;
  final VerificationStatus status;
  final ResendStatus resendStatus;
  final String code;
  final Failure? failure;
  final Failure? resendFailure;

  bool get isLoading => status == VerificationStatus.loading;
  bool get isCodeComplete => code.length == codeLength;

  VerificationState copyWith({
    VerificationStatus? status,
    ResendStatus? resendStatus,
    String? code,
    Failure? failure,
    Failure? resendFailure,
    bool clearFailure = false,
    bool clearResendFailure = false,
  }) {
    return VerificationState(
      status: status ?? this.status,
      resendStatus: resendStatus ?? this.resendStatus,
      code: code ?? this.code,
      failure: clearFailure ? null : (failure ?? this.failure),
      resendFailure: clearResendFailure
          ? null
          : (resendFailure ?? this.resendFailure),
    );
  }
}
