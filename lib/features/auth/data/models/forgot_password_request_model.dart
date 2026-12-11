class ForgotPasswordRequestModel {
  final String method;
  final String value;

  const ForgotPasswordRequestModel({required this.method, required this.value});

  Map<String, dynamic> toJson() {
    return {'method': method, 'value': value};
  }
}
