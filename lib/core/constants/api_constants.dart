class ApiConstants {
  static const String baseUrl = "https://afaqrealestate-api.runasp.net";

  // Auth Endpoints
  static const String registerEndpoint= "$baseUrl/api/Auth/register";
  static const String confirmEmailEndpoint= "$baseUrl/api/Auth/confirm-email";
  static const String resendConfirmationEndpoint= "$baseUrl/api/Auth/resend-confirmation";
}