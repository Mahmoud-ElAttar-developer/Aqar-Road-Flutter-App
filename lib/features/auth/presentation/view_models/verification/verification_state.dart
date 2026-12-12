enum VerificationStatus { initial, loading, success }

class VerificationState {
  const VerificationState({
    this.status = VerificationStatus.initial,
    this.code = '',
  });

  static const int codeLength = 5;

  final VerificationStatus status;

  final String code;

  bool get isLoading => status == VerificationStatus.loading;

  bool get isCodeComplete => code.length == codeLength;

  VerificationState copyWith({VerificationStatus? status, String? code}) {
    return VerificationState(
      status: status ?? this.status,
      code: code ?? this.code,
    );
  }
}
