
class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://afaqrealestate-api.runasp.net';

  // Authentication Endpoints
  static const String loginEndpoint = '/api/Auth/login';
  static const String refreshTokenEndpoint = '/api/Auth/refresh';
  static const String registerEndpoint = '/api/Auth/register';
  static const String confirmEmailEndpoint = '/api/Auth/confirm-email';
  static const String resendConfirmationEndpoint =
      '/api/Auth/resend-confirmation';

  // Properties Endpoints
  static const String propertiesEndpoint = '/api/Properties';
  static const String activePropertyTypesEndpoint =
      '/api/PropertyTypes/active';
}
