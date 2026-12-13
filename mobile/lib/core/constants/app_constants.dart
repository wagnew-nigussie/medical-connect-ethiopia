class AppConstants {
  static const String appName = 'Medical Connect Ethiopia';
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:5000/api/v1',
  );

  static const String authEndpoint = '/auth';
  static const String facilitiesEndpoint = '/facilities';
  static const String doctorsEndpoint = '/doctors';
  static const String appointmentsEndpoint = '/appointments';
  static const String reviewsEndpoint = '/reviews';
  static const String complaintsEndpoint = '/complaints';
  static const String notificationsEndpoint = '/notifications';
  static const String adminEndpoint = '/admin';
  static const String facilityAdminEndpoint = '/facility-admin';
  static const String doctorEndpoint = '/doctor';

  static const String registerPath = '/register';
  static const String loginPath = '/login';
  static const String logoutPath = '/logout';
  static const String refreshPath = '/refresh';
  static const String mePath = '/me';
  static const String forgotPasswordPath = '/forgot-password';
  static const String resetPasswordPath = '/reset-password';
  static const String changePasswordPath = '/change-password';

  static const String slotsPath = '/slots';
  static const String confirmPath = '/confirm';
  static const String rejectPath = '/reject';
  static const String completePath = '/complete';
  static const String noShowPath = '/no-show';
  static const String cancelPath = '/cancel';
  static const String reschedulePath = '/reschedule';

  static const int defaultTimeout = 30000;
  static const int maxRetries = 3;
}

class StorageKeys {
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userRole = 'user_role';
  static const String userPhone = 'user_phone';
  static const String userId = 'user_id';
  static const String isLoggedIn = 'is_logged_in';
  static const String onboardingComplete = 'onboarding_complete';
  static const String localeCode = 'locale_code';
}
