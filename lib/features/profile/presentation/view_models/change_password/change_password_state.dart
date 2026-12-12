enum ChangePasswordStatus { initial, verifying, success }

class ChangePasswordState {
  const ChangePasswordState({
    this.status = ChangePasswordStatus.initial,
  });

  final ChangePasswordStatus status;

  bool get isVerifying => status == ChangePasswordStatus.verifying;

  ChangePasswordState copyWith({
    ChangePasswordStatus? status,
  }) {
    return ChangePasswordState(
      status: status ?? this.status,
    );
  }
}
