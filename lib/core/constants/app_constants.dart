class AppConstants {
  // App Info
  static const String appName = 'TwitMark';
  static const String appVersion = '1.0.0';

  // Pagination
  static const int defaultPageSize = 50;
  static const int defaultPage = 1;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 128;

  // Cache
  static const Duration cacheExpiration = Duration(minutes: 5);

  // UI
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;

  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);

  // Error Messages
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError = 'Network error. Please check your connection.';
  static const String unauthorizedError = 'Session expired. Please login again.';
}
