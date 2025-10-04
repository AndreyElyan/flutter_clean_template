/// Constantes globais da aplicação
class AppConstants {
  AppConstants._();

  // API
  static const String apiTimeout = '30000';
  static const String apiVersion = 'v1';

  // Storage Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache
  static const Duration cacheExpiration = Duration(hours: 24);
}

/// Breakpoints para responsividade
class BreakpointConstants {
  BreakpointConstants._();

  static const double mobile = 600;
  static const double tablet = 1024;
  static const double desktop = 1440;
}

/// Constantes de animação
class AnimationConstants {
  AnimationConstants._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}
