class RegisterResponseModel {
  final String userId;
  final String email;
  final String message;

  const RegisterResponseModel({
    required this.userId,
    required this.email,
    required this.message,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      userId: json['userId'].toString(),
      email: json['email'] ?? '',
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'email': email,
    'message': message,
  };
}
