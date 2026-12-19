class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://afaqrealestate-api.runasp.net';

  // Authentication Endpoints
  static const String loginEndpoint = '/api/Auth/login';
  static const String refreshTokenEndpoint = '/api/Auth/refresh';
  static const String registerEndpoint = '/api/Auth/register';
  static const String confirmEmailEndpoint = '/api/Auth/confirm-email';
  static const String resendConfirmationEndpoint =
      '/api/Auth/resend-confirmation';

  static const String notificationEndpoint = '/api/Notifications';
  static const String notificationUnreadCountEndpoint =
      '/api/Notifications/unread-count';
  // Properties Endpoints
  static const String propertiesEndpoint = '/api/Properties';

  // Appointments Endpoints
  static const String getAppointments = '/api/appointments';
  static String getAppoProp(String propId) => '/api/Properties/$propId';
}
