import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Configuração de variáveis de ambiente
class EnvConfig {
  EnvConfig._();

  static String get apiBaseUrl =>
      dotenv.get('API_BASE_URL', fallback: 'https://api.example.com');

  static int get apiTimeout =>
      int.tryParse(dotenv.get('API_TIMEOUT', fallback: '30000')) ?? 30000;

  static bool get enableAnalytics =>
      dotenv.get('ENABLE_ANALYTICS', fallback: 'false').toLowerCase() == 'true';

  static bool get enableCrashReporting =>
      dotenv.get('ENABLE_CRASH_REPORTING', fallback: 'false').toLowerCase() ==
      'true';

  static String get appName =>
      dotenv.get('APP_NAME', fallback: 'Flutter Clean Template');

  static String get appEnv => dotenv.get('APP_ENV', fallback: 'development');

  static bool get isProduction => appEnv == 'production';
  static bool get isDevelopment => appEnv == 'development';
  static bool get isStaging => appEnv == 'staging';
}
