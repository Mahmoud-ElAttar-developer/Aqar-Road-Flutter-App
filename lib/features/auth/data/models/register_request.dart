import 'user_role.dart';

class RegisterRequest {
  final String userName;
  final String email;
  final String password;
  final String confirmPassword;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String nationalId;
  final UserRole role;

  const RegisterRequest({
    required this.userName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.nationalId,
    required this.role,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'email': email,
    'password': password,
    'confirmPassword': confirmPassword,
    'firstName': firstName,
    'lastName': lastName,
    'phoneNumber': phoneNumber,
    'nationalId': nationalId,
    'role': role.toJson(),
  };
}
