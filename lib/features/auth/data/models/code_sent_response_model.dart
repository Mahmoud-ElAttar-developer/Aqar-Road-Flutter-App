class CodeSentResponseModel {
  final String message;
  final int resendAfterSeconds;

  const CodeSentResponseModel({
    required this.message,
    required this.resendAfterSeconds,
  });

  factory CodeSentResponseModel.fromJson(Map<String, dynamic> json) {
    return CodeSentResponseModel(
      message: json['message'],
      resendAfterSeconds: json['resend_after_seconds'],
    );
  }

  Map<String, dynamic> toJson() => {
    'message': message,
    'resend_after_seconds': resendAfterSeconds,
  };
}
