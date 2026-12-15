class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://afaqrealestate-api.runasp.net';

  static const String loginEndpoint = '/api/Auth/login';
  static const String refreshTokenEndpoint = '/api/Auth/refresh';
}
  static const String baseUrl = "https://afaqrealestate-api.runasp.net";

  // Auth Endpoints
  static const String registerEndpoint= "$baseUrl/api/Auth/register";
  static const String confirmEmailEndpoint= "$baseUrl/api/Auth/confirm-email";
  static const String resendConfirmationEndpoint= "$baseUrl/api/Auth/resend-confirmation";
}
